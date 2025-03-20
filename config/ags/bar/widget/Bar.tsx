import { App, Astal, Gtk, Gdk } from "astal/gtk3"
import { Variable, bind, Binding } from "astal"

import Hyprland from "gi://AstalHyprland"
import Battery from "gi://AstalBattery"

const time = Variable("").poll(1000, "date");

interface WorkspacesProps
{
    ids: number[]
}

interface WorkspaceState
{
    focused: boolean
    clients: boolean
}

function Workspaces(props : WorkspacesProps) {
    const hypr = Hyprland.get_default();
    
    const focusBind = bind(hypr, "focusedWorkspace");
    const workspacesBind = bind(hypr, "workspaces");
    const clientBind = bind(hypr, "clients");
    const clientMovedSignal = new Variable(0);

    //I'm stupid, but this is the only way I figured out how to cause updates from a Connectable
    hypr.connect("client-moved", () => clientMovedSignal.set(clientMovedSignal.get() + 1));

    const generateWorkspaceStateBind = (id : number) => {
        const v = Variable.derive([workspacesBind, focusBind, clientBind, clientMovedSignal], 
            (workspaces, focusedWorkspace) => {
                const state : WorkspaceState = {
                    clients: false,
                    focused: false
                };

                const workspace = workspaces.find(ws => ws.id === id);

                if(workspace !== undefined)
                    state.clients = workspace.get_clients().length > 0;

                state.focused = focusedWorkspace.id === id;

                return state;
            }
        );

        return v();
    };
    
    return <box>
        {props.ids.map((id, index) => 
            <button hexpand={false} vexpand={false} 
            className={generateWorkspaceStateBind(id).as(state => `workspace-handle ${state.clients ? "clients" : ""} ${state.focused ? "focused" : ""}`)} 
            onClicked={() => { hypr.dispatch("workspace", id.toString()); }}>
                <box></box>
            </button>
            )}
    </box>
}

export default function Bar(gdkmonitor: Gdk.Monitor) {

    for(let i = 0; i < Object.keys(Astal.Layer).length; i ++)
    {
        console.log(Object.keys(Astal.Layer)[i]);
    }

    return <window
        className="topbar"
        gdkmonitor={gdkmonitor}
        exclusivity={Astal.Exclusivity.EXCLUSIVE}
        anchor={Astal.WindowAnchor.TOP
            | Astal.WindowAnchor.LEFT
            | Astal.WindowAnchor.RIGHT}
        application={App} 
        layer={Astal.Layer.TOP}>
        <centerbox >
            <box halign={Gtk.Align.START}>
                <label label={time()}/>
            </box>
            <box className="workspace-overview">
                <box>
                </box>
                <box>
                    <Workspaces ids={[1,2,3,4,5,6,7,8,9,10]} />
                </box>
                <box>

                </box>
            </box>
            <box halign={Gtk.Align.END}>
            </box>
        </centerbox>
    </window>
}
