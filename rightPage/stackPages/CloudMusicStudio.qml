import QtQuick 2.15

Item {
    onVisibleChanged: {
        console.log(visible,"studio")
    }
    Text{
        anchors.centerIn: parent
        font.family: "微软雅黑"
        font.pointSize: 30
        text: "播客"
        color: "gray"
        height: contentHeight
        width: contentWidth
    }
}
