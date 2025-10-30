import QtQuick 2.15

Rectangle{
    id:btn
    height: 30
    width: 80
    radius: height/2
    border.width: 1
    border.color: "white"
    color: "transparent"
    property int textSize: 18
    property string name: "name"
    signal clicked()
    Rectangle{
        anchors.fill: parent
        radius: parent.radius
        anchors.margins: parent.border.width
        color: "white"
        opacity: 0.1
        visible: mouseArea.containsMouse
    }
    Text{
        anchors.centerIn: parent
        font.pixelSize: btn.textSize
        font.family: "微软雅黑"
        height: contentHeight
        width: contentWidth
        text: btn.name
        color: "white"
    }
    MouseArea{
        id:mouseArea
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            cursorShape=Qt.PointingHandCursor
        }
        onExited: {
            cursorShape=Qt.ArrowCursor
        }
        onClicked: {
            btn.clicked()
        }
    }
}
