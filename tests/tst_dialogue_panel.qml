import QtQuick
import QtTest
import "../app" as Game
TestCase {
    name: "DialogueInteraction"
    visible: true
    width: 800; height: 600
    when: windowShown
    property int battlefieldClicks: 0
    MouseArea { anchors.fill: parent; acceptedButtons: Qt.AllButtons; onClicked: battlefieldClicks++ }
    Rectangle {
        id: opener
        x: 650; y: 12; width: 110; height: 36
        MouseArea { anchors.fill: parent; onClicked: { if (panel.visible) panel.dismiss(); else panel.openHistory() } }
    }
    Game.DialoguePanel {
        id: panel
        x: 100; y: 300; width: 640
        visible: hasLines
        toggleButton: opener
    }
    SignalSpy { id: finished; target: panel; signalName: "lineFinished" }
    function init() { panel.clear();battlefieldClicks=0;finished.clear() }
    function test_outside_click_dismisses_and_reaches_the_battlefield() {
        panel.enqueue({speaker:"test",text:"one"})
        verify(panel.visible);wait(50)
        mouseClick(this,40,150)
        verify(!panel.visible);compare(battlefieldClicks,1);compare(finished.count,1)
    }
    function test_right_click_outside_also_dismisses_and_passes_through() {
        panel.enqueue({speaker:"test",text:"one"});wait(50)
        mouseClick(this,40,150,Qt.RightButton)
        verify(!panel.visible);compare(battlefieldClicks,1);compare(finished.count,1)
    }
    function test_inside_click_does_not_dismiss_or_reach_battlefield() {
        panel.enqueue({speaker:"test",text:"one"})
        wait(50)
        mouseClick(panel,15,20)
        verify(panel.visible);compare(battlefieldClicks,0);compare(finished.count,0)
    }
    function test_reopening_single_message_hides_back_and_toggle_closes_once() {
        panel.enqueue({speaker:"test",text:"one"});panel.dismiss()
        mouseClick(opener,50,18)
        verify(panel.visible);wait(50);verify(!panel.canGoBack)
        wait(50)
        const back=findChild(panel,"dialogue-back")
        verify(back!==null);verify(!back.visible)
        mouseClick(opener,50,18)
        verify(!panel.visible);compare(finished.count,1,"replay closure must not finish the live line again")
        mouseClick(opener,50,18)
        verify(panel.visible);verify(!back.visible)
    }
    function test_back_hides_when_the_first_history_entry_is_reached() {
        panel.enqueue({speaker:"test",text:"one"});panel.enqueue({speaker:"test",text:"two"});panel.dismiss()
        mouseClick(opener,50,18)
        wait(50)
        const back=findChild(panel,"dialogue-back")
        verify(back.visible)
        mouseClick(back,back.width/2,back.height/2)
        verify(panel.line!==null)
        compare(panel.line.text,"one");verify(!back.visible)
    }
}
