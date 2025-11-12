pragma Singleton
import QtQuick 2.15

QtObject {
    id:root
    signal bgClicked()
    signal openLoginPop()
    signal openColorSelectPop(int type)
    signal pushItemToStack(string path)
    // signal popStack()
    // signal pushStack()

    readonly property color fieldTextColor: "#d9d9da"
    readonly property color placeholderTextColor: "#a1a1a3"
    readonly property color fieldBgColor: "#222"
    readonly property color fieldBgBoardColor: "#303037"
    readonly property color red: "#e93b63"

    property color finishedLyricsUpColor: "#ee8784"
    property color finishedLyricsDownColor: "#f3b3b1"
    property color finishedLyricsBorderColor: "#ffff91"
    property color unFinishedLyricsUpColor: "#ffffff"
    property color unFinishedLyricsDownColor: "#ddd"
    property color unFinishedLyricsBorderColor: "#ffffff"

    property int pageIndex: 0

    property var backStack: []

    // onPushItemToStack: {
    //     console.log(path,"****")
    //     var index=backStack.indexOf(path)
    //     if(index==-1)
    //         backStack.push(path)
    //     else
    //         console.log("已在")
    //     console.log(index,backStack,"-*-*-*-")
    //     pushStack()
    // }
}
