import QtQuick 2.15
import QtQuick.Window 2.15
import Basic 1.0
import "../basic"

Window {
    id:window
    width: 1200
    height: 800
    visible: true
    flags: Qt.FramelessWindowHint|Qt.Window|Qt.WindowSystemMenuHint
           |Qt.WindowMaximizeButtonHint|Qt.WindowMinimizeButtonHint
    MouseArea{
        anchors.fill: parent
        property point clickPos: '0,0'
        onPressed: {
            clickPos=Qt.point(mouse.x,mouse.y)
        }
        onPositionChanged: {
            var delta=Qt.point(mouse.x-clickPos.x,mouse.y-clickPos.y)
            window.x += delta.x
            window.y += delta.y
        }
        onClicked: {
            Basic.bgClicked()
        }
    }
}
