import QtQuick 2.15
import QtQuick.Controls 2.15
import "../basic"

RadioButton{
    id:radioButton
    height: 24
    width: 24
    text: "最小化到系统托盘"
    spacing: 10
    property int textSize: 15
    indicator: Rectangle{
        height: radioButton.height
        width: height
        anchors.left: radioButton.left
        anchors.verticalCenter: radioButton.verticalCenter
        radius: width/2
        border.width: 2
        border.color: radioButton.checked ? Basic.red:"gray"
        color: "#00000000"
        Rectangle{
            anchors.centerIn: parent
            width: parent.width/2
            height: width
            radius: width/2
            color: Basic.red
            visible: radioButton.checked
        }
        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: {
                cursorShape=Qt.PointingHandCursor
            }
            onExited: {
                cursorShape=Qt.ArrowCursor
            }
            onClicked: {
                radioButton.checked=!radioButton.checked
            }
        }
    }
    contentItem: Text{
        text: radioButton.text
        font.family: "微软雅黑"
        font.pixelSize: radioButton.textSize
        color: radioButton.enabled ? "white":"gray"
        verticalAlignment: Text.AlignVCenter
        height: radioButton.height
        width: contentWidth
        leftPadding: radioButton.indicator.width+radioButton.spacing
    }
}
