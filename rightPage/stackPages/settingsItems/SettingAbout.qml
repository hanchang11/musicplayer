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
        text: "关于某易云音乐"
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
            spacing: 10
            Text{
                anchors.verticalCenter: parent.verticalCenter
                height: contentHeight
                width: contentWidth
                font.pointSize: 10
                font.family: "微软雅黑"
                text: "当前版本1.0.0(64位)(Build:20251030)Path:4901d8"
                color: "white"
            }
            MyButton{
                anchors.verticalCenter: parent.verticalCenter
                height: 35
                width: 100
                name: "检查更新"
            }
            MyButton{
                anchors.verticalCenter: parent.verticalCenter
                height: 35
                width: 100
                name: "意见反馈"
            }
            MyButton{
                anchors.verticalCenter: parent.verticalCenter
                height: 35
                width: 100
                name: "版本记录"
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 40
            MyRadioButton{
                height: 20
                width: 120
                text: "自动更新"
                checked: true
                textSize: 15
            }
            MyRadioButton{
                height: 20
                width: 240
                text: "有新版本时提醒我"
                textSize: 15
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 20
            Text{
                anchors.verticalCenter: parent.verticalCenter
                height: contentHeight
                width: contentWidth
                font.pointSize: 12
                font.bold: true
                font.family: "微软雅黑"
                text: "下载移动客户端"
                color: "white"
            }
            MyColorButton{
                anchors.verticalCenter: parent.verticalCenter
                height: 35
                width: 140
                name: "iPhone版"
                textBold: true
                imgUrl: "qrc:/imgs/ios.png"
                textSize: 18
            }
            MyColorButton{
                anchors.verticalCenter: parent.verticalCenter
                height: 35
                width: 120
                name: "iPad版"
                textBold: true
                imgUrl: "qrc:/imgs/ios.png"
                textSize: 18
            }
            MyColorButton{
                anchors.verticalCenter: parent.verticalCenter
                height: 35
                width: 150
                name: "Android版"
                textBold: true
                imgUrl: "qrc:/imgs/android.png"
                textSize: 18
            }
            MyColorButton{
                anchors.verticalCenter: parent.verticalCenter
                height: 35
                width: 120
                name: "UWP版"
                textBold: true
                imgUrl: "qrc:/imgs/windows.png"
                textSize: 18
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 30
            Text{
                anchors.verticalCenter: parent.verticalCenter
                height: contentHeight
                width: contentWidth
                font.pointSize: 9
                font.underline: true
                font.family: "微软雅黑"
                text: "《某易云音乐官网》"
                color: "gray"
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        cursorShape=Qt.PointingHandCursor
                    }
                    onExited: {
                        cursorShape=Qt.ArrowCursor
                    }
                }
            }
            Text{
                anchors.verticalCenter: parent.verticalCenter
                height: contentHeight
                width: contentWidth
                font.pointSize: 9
                font.underline: true
                font.family: "微软雅黑"
                text: "《某易云音乐社区管理细则》"
                color: "gray"
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        cursorShape=Qt.PointingHandCursor
                    }
                    onExited: {
                        cursorShape=Qt.ArrowCursor
                    }
                }
            }
            Text{
                anchors.verticalCenter: parent.verticalCenter
                height: contentHeight
                width: contentWidth
                font.pointSize: 9
                font.underline: true
                font.family: "微软雅黑"
                text: "《服务条款》"
                color: "gray"
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        cursorShape=Qt.PointingHandCursor
                    }
                    onExited: {
                        cursorShape=Qt.ArrowCursor
                    }
                }
            }
            Text{
                anchors.verticalCenter: parent.verticalCenter
                height: contentHeight
                width: contentWidth
                font.pointSize: 9
                font.underline: true
                font.family: "微软雅黑"
                text: "《隐私政策》"
                color: "gray"
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        cursorShape=Qt.PointingHandCursor
                    }
                    onExited: {
                        cursorShape=Qt.ArrowCursor
                    }
                }
            }
            Text{
                anchors.verticalCenter: parent.verticalCenter
                height: contentHeight
                width: contentWidth
                font.pointSize: 9
                font.underline: true
                font.family: "微软雅黑"
                text: "《儿童隐私政策》"
                color: "gray"
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        cursorShape=Qt.PointingHandCursor
                    }
                    onExited: {
                        cursorShape=Qt.ArrowCursor
                    }
                }
            }
        }
    }
}
