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
        text: "工具"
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
            spacing: 30
            Text{
                font.family: "微软雅黑"
                font.bold: true
                font.pointSize: 12
                text:"http代理"
                width: contentWidth
                height: contentHeight
                anchors.verticalCenter: parent.verticalCenter
                color:"white"
            }
            MyRadioButton{
                height: 20
                width: 120
                text: "不使用代理"
                checked: true
                textSize: 18
            }
            MyRadioButton{
                height: 20
                width: 160
                text: "使用IE代理设置"
                textSize: 18
            }
            MyRadioButton{
                height: 20
                width: 120
                text: "自定义代理"
                textSize: 18
            }
            MyButton{
                height: 35
                width: 70
                anchors.verticalCenter: parent.verticalCenter
                name: "测试"
            }
            MyButton{
                height: 35
                width: 70
                anchors.verticalCenter: parent.verticalCenter
                name: "确定"
            }
        }
        Column{
            Layout.fillWidth: true
            Layout.preferredHeight: 70
            spacing: 10
            Text{
                text: "音乐网盘设置"
                font.pointSize: 11
                font.family: "微软雅黑"
                font.bold: true
                height: contentHeight
                width: contentWidth
                color: "white"
            }
            MyCheckBox{
                height: 24
                width: 400
                name: "本地音乐添加到歌单后，将文件上传至网盘，可多端同步歌单，播放下载"
                select: true
                textSize: 18
            }
        }
    }
}
