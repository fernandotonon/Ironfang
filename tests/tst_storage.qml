import QtQuick
import QtTest
import "../app" as Game
TestCase {
    name: "StorageFailures"
    Game.Storage { id: storage }
    function test_adapter_rejection_is_not_reported_as_a_successful_save() {
        storage.adapter = {write: () => false, read: () => null}
        verify(!storage.write("progress", "{}"))
        verify(storage.lastError.length > 0)
        storage.adapter = {write: () => {throw new Error("disk full")}, read: () => null}
        verify(!storage.write("progress", "{}"))
        verify(storage.lastError.indexOf("disk full") >= 0)
        storage.adapter = {write: () => {}, read: () => "{}"}
        verify(storage.write("progress", "{}"))
        compare(storage.read("progress"), "{}")
    }
}
