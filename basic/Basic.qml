pragma Singleton
import QtQuick 2.15

QtObject {
    signal bgClicked()
    signal openLoginPop()

    readonly property color fieldTextColor: "#d9d9da"
    readonly property color placeholderTextColor: "#a1a1a3"
    readonly property color fieldBgColor: "#222"
    readonly property color fieldBgBoardColor: "#303037"
}
