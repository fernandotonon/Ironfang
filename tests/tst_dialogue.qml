import QtQuick
import QtTest
import "../app/scripts/Dialogue.js" as Dialogue
TestCase {
    name: "Dialogue"
    function test_queue_history_and_replay() {
        const s = Dialogue.create()
        Dialogue.enqueue(s, {speaker: "captain", text: "one"})
        Dialogue.enqueue(s, {speaker: "foreman", text: "two"})
        compare(Dialogue.current(s).text, "one")
        Dialogue.advance(s)
        compare(Dialogue.current(s).text, "two")
        Dialogue.previous(s)
        compare(Dialogue.current(s).text, "one")
        Dialogue.advance(s)
        compare(Dialogue.current(s).text, "two")
        Dialogue.advance(s)
        compare(Dialogue.current(s), null)
        compare(s.history.length, 2)
    }
    function test_dismiss_keeps_history_and_does_not_mutate_actions() {
        const s = Dialogue.create(), action = {text: "warning", speaker: "captain", type: "showDialogue"}
        Dialogue.enqueue(s, action)
        Dialogue.dismiss(s)
        compare(Dialogue.current(s), null)
        compare(action.type, "showDialogue")
        Dialogue.previous(s)
        compare(Dialogue.current(s).text, "warning")
        Dialogue.enqueue(s, {text: "new"})
        Dialogue.advance(s)
        compare(Dialogue.current(s).text, "new")
    }
    function test_back_is_only_available_before_the_current_line() {
        const s=Dialogue.create()
        Dialogue.enqueue(s,{text:"one"})
        verify(!Dialogue.canGoBack(s))
        Dialogue.dismiss(s)
        verify(!Dialogue.canGoBack(s),"closed dialogue has no Back action")
        Dialogue.openHistory(s)
        compare(Dialogue.current(s).text,"one")
        verify(!Dialogue.canGoBack(s),"the only historical line has no predecessor")
        Dialogue.enqueue(s,{text:"two"});Dialogue.advance(s)
        compare(Dialogue.current(s).text,"two");verify(Dialogue.canGoBack(s))
        Dialogue.dismiss(s);Dialogue.openHistory(s)
        verify(Dialogue.canGoBack(s))
        Dialogue.previous(s);verify(!Dialogue.canGoBack(s))
        Dialogue.advance(s);verify(Dialogue.canGoBack(s))
    }
    function test_empty_history_does_not_open_a_phantom_line() {
        const s=Dialogue.create();Dialogue.openHistory(s)
        compare(Dialogue.current(s),null);verify(!Dialogue.canGoBack(s))
    }
}
