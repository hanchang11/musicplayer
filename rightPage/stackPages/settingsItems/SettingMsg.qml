import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import "../../../commonUI"

Item {
    Rectangle{
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.rightMargin: 50
        color: "#2a2a2a"
        height: 1
    }
    Text{
        id:generalText
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.topMargin: 30
        text: "消息与隐私"
        font.pointSize: 12
        font.family: "microsoft yahei"
        font.bold: true
        color: "white"
    }
    ColumnLayout{
        anchors.left: parent.left
        anchors.leftMargin: 150
        anchors.top: parent.top
        anchors.topMargin: 30
        spacing: 30
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 40
            Text{
                font.family: "微软雅黑"
                font.bold: true
                font.pointSize: 12
                text:"私信"
                width: contentWidth
                height: contentHeight
                anchors.verticalCenter: parent.verticalCenter
                color:"white"
            }
            MyRadioButton{
                height: 24
                width: 120
                text: "所有人"
                checked: true
                textSize: 18
            }
            MyRadioButton{
                height: 24
                width: 160
                text: "我关注的人"
                textSize: 18
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 40
            Text{
                font.family: "微软雅黑"
                font.bold: true
                font.pointSize: 12
                text:"我的听歌排行"
                width: contentWidth
                height: contentHeight
                anchors.verticalCenter: parent.verticalCenter
                color:"white"
            }
            MyRadioButton{
                height: 24
                width: 160
                text: "所有人可见"
                textSize: 18
                checked: true
            }
            MyRadioButton{
                height: 24
                width: 200
                text: "我关注的人可见"
                textSize: 18
            }
            MyRadioButton{
                height: 24
                width: 160
                text: "仅自己可见"
                textSize: 18
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 40
            Text{
                font.family: "微软雅黑"
                font.bold: true
                font.pointSize: 12
                text:"个性化服务"
                width: contentWidth
                height: contentHeight
                anchors.verticalCenter: parent.verticalCenter
                color:"white"
            }
            MyRadioButton{
                height: 24
                width: 100
                text: "开启"
                checked: true
                textSize: 18
            }
            MyRadioButton{
                height: 24
                width: 200
                text: "关闭 (关闭后，即不会使用你的个性信息提供个性化服务)"
                textSize: 18
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 40
            Text{
                font.family: "微软雅黑"
                font.bold: true
                font.pointSize: 12
                text:"消息通知"
                width: contentWidth
                height: contentHeight
                anchors.verticalCenter: parent.verticalCenter
                color:"white"
            }
            MyCheckBox{
                height: 30
                width: 120
                name: "歌单被收藏"
                select: true
                textSize: 18
            }
            MyCheckBox{
                height: 30
                width: 90
                name: "收到赞"
                select: true
                textSize: 18
            }
            MyCheckBox{
                height: 30
                width: 90
                name: "新粉丝"
                select: true
                textSize: 18
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 40
            Text{
                font.family: "微软雅黑"
                font.bold: true
                font.pointSize: 12
                text:"桌面通知"
                width: contentWidth
                height: contentHeight
                anchors.verticalCenter: parent.verticalCenter
                color:"white"
            }
            MyCheckBox{
                height: 30
                width: 120
                name: "每日推荐"
                textSize: 18
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 40
            Text{
                font.family: "微软雅黑"
                font.bold: true
                font.pointSize: 12
                text:"黑名单设置"
                width: contentWidth
                height: contentHeight
                anchors.verticalCenter: parent.verticalCenter
                color:"white"
            }
            Text{
                text: "我的黑名单"
                font.pointSize: 10
                font.family: "微软雅黑"
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
            }
            MyButton{
                height: 35
                width: 80
                anchors.verticalCenter: parent.verticalCenter
                name: "查看"
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 40
            Text{
                font.family: "微软雅黑"
                font.bold: true
                font.pointSize: 12
                text:"自动唤起客户端"
                width: contentWidth
                height: contentHeight
                anchors.verticalCenter: parent.verticalCenter
                color:"white"
            }
            Text{
                text: "网页端打开歌曲专辑等页面自动唤起客户端"
                font.pointSize: 10
                font.family: "微软雅黑"
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
            }
            MyButton{
                height: 35
                width: 100
                anchors.verticalCenter: parent.verticalCenter
                name: "去设置"
            }
        }
    }
}
