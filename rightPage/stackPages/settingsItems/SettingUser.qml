import QtQuick 2.15

Item{
    anchors.left: parent.left
    anchors.right: parent.right
    height: 100
    Text{
        id:userText
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.topMargin: 30
        text: "账号"
        font.pointSize: 12
        font.family: "microsoft yahei"
        font.bold: true
        color: "white"
    }
    Text{
        id:userLoginText
        anchors.left: parent.left
        anchors.leftMargin: 150
        anchors.verticalCenter: userText.verticalCenter
        text: "登录某易云音乐，手机电脑多端同步，320k高音质无限下载"
        font.pointSize: 11
        font.family: "微软雅黑"
        color: "white"
    }
    Rectangle{
        anchors.left: userLoginText.left
        anchors.top: userLoginText.bottom
        anchors.topMargin: 20
        height: 35
        width: 100
        radius: height/2
        color: "#e84d5f"
        Text{
            id:loginText
            anchors.centerIn: parent
            text: "立即登录"
            font.pointSize: 11
            font.family: "微软雅黑"
            color: "white"
            width: contentWidth
            height: contentHeight
        }
        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: {
                parent.opacity=0.9
                cursorShape=Qt.PointingHandCursor
            }
            onExited: {
                parent.opacity=1
                cursorShape=Qt.ArrowCursor
            }
        }
    }
}
