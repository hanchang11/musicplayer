import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15
import "../../../commonUI"
import "../../../basic"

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
        text: "音乐桌面"
        font.pointSize: 12
        font.family: "microsoft yahei"
        font.bold: true
        color: "white"
    }
    Column{
        anchors.left: parent.left
        anchors.leftMargin: 150
        anchors.top: parent.top
        anchors.topMargin: 30
        spacing: 15
        Text{
            height: contentHeight
            font.pointSize: 11
            font.family: "微软雅黑"
            text: "切换音乐桌面样式，请点击APP右上角的换肤-音乐桌面"
            color: "white"
            width: contentWidth
        }
        MyButton{
            height: 35
            width: 160
            name:"开启音乐桌面>"
            bgColor: Basic.red
            textColor: Basic.red
            border.color: Basic.red
        }
    }
    Text{
        id:songWordText
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.topMargin: 180
        text: "桌面歌词"
        font.pointSize: 12
        font.family: "microsoft yahei"
        font.bold: true
        color: "white"
    }
    ColumnLayout{
        anchors.left: parent.left
        anchors.leftMargin: 150
        anchors.top: songWordText.top
        spacing: 30
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 40
            MyCheckBox{
                anchors.verticalCenter: parent.verticalCenter
                height: 30
                width: 130
                name:"启用桌面歌词"
                select: false
                textSize: 18
            }
            MyCheckBox{
                anchors.verticalCenter: parent.verticalCenter
                height: 30
                width: 170
                name:"启用歌词总在最前"
                select: true
                textSize: 18
            }
            MyCheckBox{
                id:transCheck
                anchors.verticalCenter: parent.verticalCenter
                height: 30
                width: 170
                name:"外文歌词显示翻译"
                select: false
                textSize: 18
                onSelectChanged: {
                    if(select){
                        luomaCheck.select=false
                    }
                }
            }
            MyCheckBox{
                id:luomaCheck
                anchors.verticalCenter: parent.verticalCenter
                height: 30
                width: 170
                name:"外文歌词显示音译"
                select: true
                textSize: 18
                onSelectChanged: {
                    if(select){
                        transCheck.select=false
                    }
                }
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 70
            spacing: 30
            Repeater{
                model:[
                    ["默认","仿宋","华文仿宋","华文中宋","华文宋体","华文楷体","华文隶书","宋体","黑体","微软雅黑","楷体","方正姚体","方正舒体"],
                    100,
                    ["标准","加粗"],
                    ["有描边","无描边"]
                ]
                Column{
                    width: 170
                    height: parent.height
                    spacing: 10
                    Text{
                        font.pointSize: 11
                        font.bold: true
                        font.family: "微软雅黑"
                        color: "white"
                        text: {
                            switch(index){
                            case 0:return "字体"
                            case 1:return "字号"
                            case 2:return "字粗"
                            case 3:return "描边"
                            }
                        }
                        height: contentHeight
                        width: contentWidth
                    }
                    MyComboBox{
                        width: 170
                        height: 35
                        model: modelData
                        currentIndex: index==1 ? 36:0
                    }
                }
            }
        }
        Column{
            Layout.fillWidth: true
            Layout.preferredHeight: 70
            spacing: 10
            Text{
                font.pointSize: 11
                font.bold: true
                font.family: "微软雅黑"
                color: "white"
                text: "调整排版样式"
                height: contentHeight
                width: contentWidth
            }
            Row{
                height: 30
                width: parent.width
                spacing: 20
                Repeater{
                    model:[["单行显示","双行显示"],["有描边","无描边"],["有描边","无描边"]]
                    MyComboBox{
                        width: 170
                        height: 35
                        model: modelData
                    }
                }
            }
        }
        Column{
            Layout.fillWidth: true
            Layout.preferredHeight: 70
            spacing: 10
            Text{
                font.pointSize: 11
                font.bold: true
                font.family: "微软雅黑"
                color: "white"
                text: "更改配色方案"
                height: contentHeight
                width: contentWidth
            }
            Row{
                height: 30
                width: parent.width
                spacing: 20
                MyComboBox{
                    width: 170
                    height: 35
                    model: ["自定义","默认","落日晖","可爱粉","天际蓝","清新绿","活力紫","温柔黄","低调灰"]
                }
                Repeater{
                    model:["已播放","未播放"]
                    Rectangle{
                        width: 170
                        height: 35
                        radius: width/2
                        border.width: 1
                        border.color: "#28282e"
                        color: "#1a1a20"
                        Rectangle{
                            id:colorRec
                            radius: 3
                            height: parent.height/2
                            width: height
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.left: parent.left
                            anchors.leftMargin: 20
                            gradient: Gradient{
                                GradientStop{position: 0;color:index==0 ? Basic.finishedLyricsUpColor:Basic.unFinishedLyricsUpColor}
                                GradientStop{position: 1;color:index==0 ? Basic.finishedLyricsDownColor:Basic.unFinishedLyricsDownColor}
                            }
                        }
                        Text{
                            anchors.left: colorRec.right
                            anchors.leftMargin: 10
                            anchors.verticalCenter: parent.verticalCenter
                            text: modelData
                            font.family: "微软雅黑"
                            font.pointSize: 11
                            color: "white"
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
                                Basic.openColorSelectPop(index)
                            }
                        }
                    }
                }
            }
        }
        Column{
            Layout.fillWidth: true
            Layout.preferredHeight: 300
            spacing: 20
            Text{
                font.pointSize: 11
                font.bold: true
                font.family: "微软雅黑"
                color: "white"
                text: "预览"
                height: contentHeight
                width: contentWidth
            }
            Rectangle{
                height: 250
                anchors.left: parent.left
                width: 770
                radius: 20
                color: "#1a1a20"
                border.width: 1
                border.color: "#28282e"
                Item{
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.left: parent.left
                    width: parent.width/2
                    clip: true
                    Text{
                        id:finishedTextBorder
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.right: parent.right
                        anchors.rightMargin: -width/2
                        height: contentHeight
                        width: contentWidth
                        font.pointSize: 41
                        font.family: "幼圆"
                        font.bold: true
                        text: "某易云音乐"
                        color: Basic.finishedLyricsBorderColor
                    }
                    Text{
                        id:finishedText
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.right: parent.right
                        anchors.rightMargin: -width/2
                        height: contentHeight
                        width: contentWidth
                        font.pointSize: 40
                        font.family: "幼圆"
                        font.bold: true
                        text: "某易云音乐"
                        color: "red"
                    }
                    LinearGradient {
                        anchors.fill: finishedText
                        start: Qt.point(0, 0)
                        end: Qt.point(0, finishedText.height)
                        source:finishedText
                        gradient: Gradient {
                            GradientStop { position: 0.0; color: Basic.finishedLyricsUpColor }
                            GradientStop { position: 1.0; color: Basic.finishedLyricsDownColor }
                        }
                    }
                }
                Item{
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.right: parent.right
                    width: parent.width/2
                    clip: true
                    Text{
                        id:unFinishedTextBorder
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: -width/2
                        height: contentHeight
                        width: contentWidth
                        font.pointSize: 41
                        font.family: "幼圆"
                        font.bold: true
                        text: "某易云音乐"
                        color: Basic.unFinishedLyricsBorderColor
                    }
                    Text{
                        id:unFinishedText
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: -width/2
                        height: contentHeight
                        width: contentWidth
                        font.pointSize: 40
                        font.family: "幼圆"
                        font.bold: true
                        text: "某易云音乐"
                        color: "white"
                    }
                    LinearGradient {
                        anchors.fill: unFinishedText
                        start: Qt.point(0, 0)
                        end: Qt.point(0, unFinishedText.height)
                        source:unFinishedText
                        gradient: Gradient {
                            GradientStop { position: 0.0; color: Basic.unFinishedLyricsUpColor }
                            GradientStop { position: 1.0; color: Basic.unFinishedLyricsDownColor }
                        }
                    }
                }
            }
        }
    }
}
