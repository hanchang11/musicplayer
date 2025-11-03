import QtQuick 2.15
import QtQuick.Controls 2.15
import "../basic"
Item{
    id:checkBox
    property bool select: false
    property string name: "记住密码"
    property bool enable: true
    property bool isRadius: false
    property int textFormat: 0
    property int textSize: 15
    Row{
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        spacing: 10
        Rectangle{
            id:rect
            width: 20
            height: width
            radius: checkBox.isRadius ? rect.width/2 : 5
            border.color: "#2f2f34"
            border.width: 1
            color: checkBox.select ?Basic.red: "#00000000"
            anchors.verticalCenter: parent.verticalCenter
            Text{
                id:selectText
                color: "white"
                text: "√"
                visible: checkBox.select
                font.bold: true
                font.pixelSize: rect.width-2
                font.family: "黑体"
                anchors.centerIn: parent
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                enabled: checkBox.enable
                onEntered: {
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {
                    checkBox.select=!checkBox.select
                }
            }
        }
        Text{
            id:label
            font.family: "microsoft yahei"
            text: checkBox.name
            font.pixelSize: checkBox.textSize
            anchors.verticalCenter: rect.verticalCenter
            color: checkBox.enable ? "white":"gray"
            textFormat: checkBox.textFormat
        }
    }
}
