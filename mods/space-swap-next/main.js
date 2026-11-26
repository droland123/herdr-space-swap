// Moves the focused space one place later (within its machine's block).
// Opened by a key as an overlay; it does the move and closes itself at once.
import { View, div } from "gpui-kit";
import { checking, closeOverlay, props, run, spaces } from "herdr";

const BY = 1;

export default class extends View {
  init() {
    if (checking()) return;
    const list = spaces();
    const from = list.findIndex((s) => s.active);
    const to = from + BY;
    if (from < 0 || to >= list.length || list[to].machine !== list[from].machine) return;
    run("space.move", { id: list[from].id, index: to + 1 });
  }
  shut() {
    const id = props().overlay;
    if (id) closeOverlay(id);
  }
  render() {
    this.shut();
    return div();
  }
}
