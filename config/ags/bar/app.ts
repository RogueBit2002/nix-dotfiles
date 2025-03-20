import { App } from "astal/gtk3"
import style from "./style.scss"
import Bar from "./widget/Bar"

App.start({
    instanceName: "bar", //This allows you to separate windows and stuff
    css: style,
    main() {
        App.get_monitors().map(Bar)
    },
});