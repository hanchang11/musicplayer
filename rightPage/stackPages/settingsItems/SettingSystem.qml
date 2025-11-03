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
        text: "系统"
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
        MyCheckBox{
            id:timeToClose
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            height: 30
            name:"开启定时关闭软件"
            textSize: 18
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 8
            Text{
                anchors.verticalCenter: parent.verticalCenter
                text: "剩余关闭时间"
                font.family: "microsoft yahei"
                font.pointSize: 12
                height: contentHeight
                width: contentWidth
                color: "white"
            }
            MyComboBox{
                anchors.verticalCenter: parent.verticalCenter
                height: parent.height
                width: 160
                model: 24
            }
            Text{
                anchors.verticalCenter: parent.verticalCenter
                text: "小时"
                font.family: "microsoft yahei"
                font.pointSize: 12
                height: contentHeight
                width: contentWidth
                color: "white"
            }
            MyComboBox{
                anchors.verticalCenter: parent.verticalCenter
                height: parent.height
                width: 160
                model: 60
            }
            Text{
                anchors.verticalCenter: parent.verticalCenter
                text: "分钟"
                font.family: "microsoft yahei"
                font.pointSize: 12
                height: contentHeight
                width: contentWidth
                color: "white"
            }
        }
        MyCheckBox{
            id:timeToPowerOff
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            height: 30
            name:"关闭软件同时关机"
            textSize: 18
            enable: timeToClose.select
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 30
            Text{
                anchors.verticalCenter: parent.verticalCenter
                text: "关闭主面板"
                font.bold: true
                font.family: "microsoft yahei"
                font.pointSize: 11
                height: contentHeight
                width: contentWidth
                color: "white"
            }
            MyRadioButton{
                anchors.verticalCenter: parent.verticalCenter
                height: 20
                width: 170
                text: "最小化到系统托盘"
                spacing: 10
                checked: true
            }
            MyRadioButton{
                anchors.verticalCenter: parent.verticalCenter
                height: 20
                width: 170
                text: "退出某易云音乐"
                spacing: 10
            }
        }
    }
}
