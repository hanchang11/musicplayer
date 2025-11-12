import QtQuick 2.15

Item {
    onVisibleChanged: {
        console.log(visible,"like")
    }

    Text{
        anchors.centerIn: parent
        font.family: "微软雅黑"
        font.pointSize: 30
        text: "关注"
        color: "gray"
        height: contentHeight
        width: contentWidth
    }
}
