import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import Qt.labs.platform 1.1
import "../../../commonUI"
import "../../../basic"

Item {
    FolderDialog{
        id:downloadDialog
        title: "选择下载目录"
        folder: StandardPaths.writableLocation(StandardPaths.DocumentsLocation)
        onAccepted: {
            console.log(folder)
            var s=String(currentFolder).slice(8)
            downloadPathText.text=s
        }
    }
    FolderDialog{
        id:cacheDialog
        title: "选择缓存目录"
        folder: StandardPaths.writableLocation(StandardPaths.DocumentsLocation)
        onAccepted: {
            console.log(folder)
            var s=String(currentFolder).slice(8)
            cachePathText.text=s
        }
    }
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
        text: "音乐与下载"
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
            Layout.preferredHeight: 130
            spacing: 20
            Text{
                text: "音乐播放设置"
                font.pointSize: 11
                font.family: "微软雅黑"
                font.bold: true
                height: contentHeight
                width: contentWidth
                color: "white"
            }
            Grid{
                height: parent.height
                width: 580
                columns: 3
                columnSpacing: 50
                rowSpacing: 30
                Repeater{
                    model:[
                        "沉浸环绕声","超清母带","高清臻音","高解析度无损","无损","极高","标准"
                    ]
                    MyRadioButton{
                        height: 20
                        width: 160
                        text: modelData
                        checked: index==4
                    }
                }
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 130
            spacing: 20
            Text{
                text: "音乐下载设置"
                font.pointSize: 11
                font.family: "微软雅黑"
                font.bold: true
                height: contentHeight
                width: contentWidth
                color: "white"
            }
            Grid{
                height: parent.height
                width: 580
                columns: 3
                columnSpacing: 50
                rowSpacing: 30
                Repeater{
                    model:[
                        "沉浸环绕声","超清母带","高清臻音","高解析度无损","无损","极高","标准"
                    ]
                    MyRadioButton{
                        height: 20
                        width: 160
                        text: modelData
                        checked: index==4
                    }
                }
            }
        }
        Text{
            text: "了解音质>"
            font.pointSize: 10
            font.family: "微软雅黑"
            Layout.preferredHeight: 30
            Layout.fillWidth: true
            verticalAlignment: Text.AlignVCenter
            color: "#3978DD"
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
        Column{
            Layout.preferredHeight: 60
            Layout.fillWidth: true
            spacing: 10
            Text{
                font.family: "微软雅黑"
                font.pointSize: 11
                height: contentHeight
                width: contentWidth
                color: "white"
                text: "<b>下载目录</b><font color='gray'>(默认将音乐文件下载在该文件夹中)</font>"
            }
            Row{
                height: 30
                spacing: 40
                Text{
                    id:downloadPathText
                    font.family: "微软雅黑"
                    font.pointSize: 11
                    height: contentHeight
                    width: contentWidth
                    color: "white"
                    text: "C:\\CloudMusic"
                }
                MyButton{
                    height: 35
                    width: 100
                    name: "更改目录"
                    anchors.verticalCenter: parent.verticalCenter
                    onClicked: {
                        downloadDialog.open()
                    }
                }
            }
        }
        Column{
            Layout.preferredHeight: 60
            Layout.fillWidth: true
            spacing: 10
            Text{
                font.family: "微软雅黑"
                font.pointSize: 11
                height: contentHeight
                width: contentWidth
                color: "white"
                text: "<b>缓存目录</b>"
            }
            Row{
                height: 30
                spacing: 40
                Text{
                    id:cachePathText
                    font.family: "微软雅黑"
                    font.pointSize: 11
                    height: contentHeight
                    width: contentWidth
                    color: "white"
                    text: "C:\\CloudMusic"
                }
                MyButton{
                    height: 35
                    width: 100
                    name: "更改目录"
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }
        Row{
            Layout.preferredHeight: 30
            Layout.fillWidth: true
            spacing: 20
            Text{
                font.family: "微软雅黑"
                font.pointSize: 11
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
                text: "缓存最大占用"
            }
            Slider{
                id:slider
                anchors.verticalCenter: parent.verticalCenter
                width: 400
                height: 18
                from:0
                to:50
                stepSize: 0.5
                background: Rectangle {
                    x: slider.leftPadding
                    y: slider.topPadding + slider.availableHeight / 2 - height / 2
                    width: slider.availableWidth
                    height: slider.height/2
                    radius: height/2
                    color: "#2a2a2a"
                    Rectangle {
                        width: slider.visualPosition * parent.width
                        height: parent.height
                        color: Basic.red
                        radius: height/2
                    }
                }
                handle: Rectangle {
                    x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
                    y: slider.topPadding + slider.availableHeight / 2 - height / 2
                    implicitWidth: height
                    implicitHeight: slider.height
                    radius: height/2
                    color: slider.pressed ? "#f0f0f0" : "#ffffff"
                }
            }
            Text{
                font.family: "微软雅黑"
                font.pointSize: 11
                height: contentHeight
                width: 50
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
                text: slider.value+"G"
            }
            MyButton{
                height: 35
                width: 100
                name: "清除缓存"
                anchors.verticalCenter: parent.verticalCenter
            }
        }
        Row{
            Layout.preferredHeight: 30
            Layout.fillWidth: true
            spacing: 20
            Text{
                font.family: "微软雅黑"
                font.pointSize: 11
                text:"音乐命名格式"
                width: contentWidth
                height: contentHeight
                anchors.verticalCenter: parent.verticalCenter
                color:"white"
            }
            MyRadioButton{
                height: 20
                width: 100
                text: "歌曲名"
                checked: true
                textSize: 15
                anchors.verticalCenter: parent.verticalCenter
            }
            MyRadioButton{
                height: 20
                width: 150
                text: "歌手-歌曲名"
                textSize: 15
                anchors.verticalCenter: parent.verticalCenter
            }
            MyRadioButton{
                height: 20
                width: 150
                text: "歌曲名-歌手"
                textSize: 15
                anchors.verticalCenter: parent.verticalCenter
            }
        }
        Row{
            Layout.preferredHeight: 30
            Layout.fillWidth: true
            spacing: 20
            Text{
                font.family: "微软雅黑"
                font.pointSize: 11
                text:"文件智能分类"
                width: contentWidth
                height: contentHeight
                anchors.verticalCenter: parent.verticalCenter
                color:"white"
            }
            MyRadioButton{
                height: 20
                width: 150
                text: "不分文件夹"
                checked: true
                textSize: 15
                anchors.verticalCenter: parent.verticalCenter
            }
            MyRadioButton{
                height: 20
                width: 180
                text: "按歌手分文件夹"
                textSize: 15
                anchors.verticalCenter: parent.verticalCenter
            }
            MyRadioButton{
                height: 20
                width: 220
                text: "按歌手/专辑分文件夹"
                textSize: 15
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }
}
