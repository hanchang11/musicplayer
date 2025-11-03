import QtQuick 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15
import QtQuick.Dialogs 1.3
import "./basic"
import "./commonUI"

Popup{
    id:colorPop
    width: 560
    height: 330
    clip:true
    closePolicy: Popup.NoAutoClose
    property int type: 0
    property color upColor: "white"
    property color downColor: "white"
    property color borderColor: "white"

    property int action: 0 //修改动作 0-渐变上 1-渐变下 2-描边

    onAboutToShow:{
        if(type==0){
            upColor=Basic.finishedLyricsUpColor
            downColor=Basic.finishedLyricsDownColor
            borderColor=Basic.finishedLyricsBorderColor
        }else{
            upColor=Basic.unFinishedLyricsUpColor
            downColor=Basic.unFinishedLyricsDownColor
            borderColor=Basic.unFinishedLyricsBorderColor
        }
    }

    ColorDialog{
        id:colorDialog
        onAccepted: {
            switch(colorPop.action){
            case 0:upColor=currentColor
                break;
            case 1:downColor=currentColor
                break;
            case 2:borderColor=currentColor
                break;
            default:break;
            }
        }
    }

    background:Rectangle{
        anchors.fill: parent
        radius: 10
        color: "#2d2d37"
        border.width: 0
        Image {
            id:closePopImg
            source: "./imgs/window_close.png"
            width: 20
            height: width
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.topMargin: 20
            anchors.rightMargin: 20
            layer.effect: ColorOverlay{
                source: closePopImg
                color: "white"
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    closePopImg.layer.enabled=true
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    closePopImg.layer.enabled=false
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {
                    colorPop.close()
                }
            }
        }
        Text{
            id:titleText
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 50
            width: contentWidth
            height: contentHeight
            text: "更改「"+(colorPop.type==0 ? "已播放":"未播放")+"」配色方案"
            font.bold: true
            font.family: "microsoft yahei"
            font.pointSize: 15
            color: "white"
        }
        Row{
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: titleText.bottom
            anchors.topMargin: 50
            width: parent.width*0.85
            height: 45
            spacing: 25
            Rectangle{
                height: parent.height
                width: height
                radius: 5
                color: colorPop.borderColor
                Rectangle{
                    anchors.fill: parent
                    anchors.margins: 1
                    radius: parent.radius
                    gradient: Gradient{
                        GradientStop{position: 0;color: colorPop.upColor}
                        GradientStop{position: 1;color: colorPop.downColor}
                    }
                }
            }
            Rectangle{
                width: (parent.width-height-parent.spacing*3)/3
                height: parent.height
                radius: width/2
                border.width: 1
                border.color: "#28282e"
                color: "#34343d"
                Rectangle{
                    id:upRec
                    radius: 3
                    height: parent.height/2
                    width: height
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 15
                    color: colorPop.upColor
                }
                Text{
                    anchors.left: upRec.right
                    anchors.leftMargin: 5
                    anchors.verticalCenter: parent.verticalCenter
                    text: "渐变上"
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
                        colorPop.action=0
                        colorDialog.open()
                    }
                }
            }
            Rectangle{
                width: (parent.width-height-90)/3
                height: parent.height
                radius: width/2
                border.width: 1
                border.color: "#28282e"
                color: "#34343d"
                Rectangle{
                    id:downRec
                    radius: 3
                    height: parent.height/2
                    width: height
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 15
                    color: colorPop.downColor
                }
                Text{
                    anchors.left: downRec.right
                    anchors.leftMargin: 5
                    anchors.verticalCenter: parent.verticalCenter
                    text: "渐变下"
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
                        colorPop.action=1
                        colorDialog.open()
                    }
                }
            }
            Rectangle{
                width: (parent.width-height-90)/3
                height: parent.height
                radius: width/2
                border.width: 1
                border.color: "#28282e"
                color: "#34343d"
                Rectangle{
                    id:borderRec
                    radius: 3
                    height: parent.height/2
                    width: height
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 15
                    color: colorPop.borderColor
                }
                Text{
                    anchors.left: borderRec.right
                    anchors.leftMargin: 5
                    anchors.verticalCenter: parent.verticalCenter
                    text: "描边"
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
                        colorPop.action=2
                        colorDialog.open()
                    }
                }
            }
        }
        MyColorButton{
            height: 50
            width: 220
            name: "确认"
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 50
            anchors.horizontalCenter: parent.horizontalCenter
            onClicked: {
                if(type==0){
                    Basic.finishedLyricsUpColor=upRec.color
                    Basic.finishedLyricsDownColor=downRec.color
                    Basic.finishedLyricsBorderColor=borderRec.color
                }else{
                    Basic.unFinishedLyricsUpColor=upRec.color
                    Basic.unFinishedLyricsDownColor=downRec.color
                    Basic.unFinishedLyricsBorderColor=borderRec.color
                }
                colorPop.close()
            }
        }
    }
}
