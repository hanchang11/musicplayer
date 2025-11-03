import QtQuick 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15
import "../commonUI"
import "../basic"

RadiusRectangle{
    id:bottomRect
    color:"#2d2d37"
    cornersRadius: [0,0,10,10]
    property int currentTime: 100
    property int allTime: 200
    property bool playing: false
    Item{
        id:middleItem
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        height: parent.height
        width: 480
        Column{
            anchors.fill: parent
            anchors.topMargin: 15
            spacing: 5
            Row{
                anchors.horizontalCenter: parent.horizontalCenter
                height: 50
                spacing: 30
                Image{
                    anchors.verticalCenter: parent.verticalCenter
                    height: 28
                    width: height
                    source: "../imgs/xihuan-line.png"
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
                Image{
                    anchors.verticalCenter: parent.verticalCenter
                    height: 30
                    width: height
                    source: "../imgs/shangyishou.png"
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
                MyColorButton{
                    anchors.verticalCenter: parent.verticalCenter
                    height: 50
                    width: height
                    name:""
                    imgUrl: bottomRect.playing ? "qrc:/imgs/24gf-pause2.png":"qrc:/imgs/24gf-play.png"
                    onClicked: {
                        bottomRect.playing=!bottomRect.playing
                    }
                }
                Image{
                    anchors.verticalCenter: parent.verticalCenter
                    height: 30
                    width: height
                    source: "../imgs/xiayishou.png"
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
                Image{
                    anchors.verticalCenter: parent.verticalCenter
                    height: 24
                    width: height
                    source: "../imgs/suiji.png"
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
            Row{
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 10
                Text{
                    anchors.verticalCenter: parent.verticalCenter
                    font.pointSize: 8
                    font.family: "微软雅黑"
                    color: "gray"
                    text: "00:52"
                }
                Slider{
                    id:slider
                    anchors.verticalCenter: parent.verticalCenter
                    width: 400
                    height: 10
                    from:0
                    to:bottomRect.allTime
                    stepSize: 1
                    value:52
                    background: Rectangle {
                        x: slider.leftPadding
                        y: slider.topPadding + slider.availableHeight / 2 - height / 2
                        width: slider.availableWidth
                        height: slider.height/2
                        radius: height/2
                        color: "gray"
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
                    anchors.verticalCenter: parent.verticalCenter
                    font.pointSize: 8
                    font.family: "微软雅黑"
                    color: "gray"
                    text: "03:20"
                }
            }
        }
    }
    Item{
        id:rightItem
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.rightMargin: 35
        height: parent.height
        Row{
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: parent.right
            spacing: 30
            Repeater{
                model:[
                    "qrc:/imgs/yinzhi.png",
                    "qrc:/imgs/geci.png",
                    "qrc:/imgs/yinxiao.png",
                    "qrc:/imgs/yiqi.png",
                    "qrc:/imgs/yinliang.png",
                    "qrc:/imgs/list.png"
                ]
                Image{
                    id:rightImg
                    height: (index == 2 || index == 4 || index== 5) ? 24:28
                    width: height
                    source: modelData
                    anchors.verticalCenter: parent.verticalCenter
                    layer.effect: ColorOverlay{
                        source: rightImg
                        color: "white"
                    }
                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: {
                            rightImg.layer.enabled=true
                            cursorShape=Qt.PointingHandCursor
                        }
                        onExited: {
                            rightImg.layer.enabled=false
                            cursorShape=Qt.ArrowCursor
                        }
                    }
                }
            }
        }
    }
    Item{
        id:leftItem
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.leftMargin: 35
        height: parent.height
        Row{
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            spacing: 20
            Item {
                width: 72
                height: 72
                // 原始图片
                Image {
                    id: originalImage
                    source: "../imgs/cry.jpg"
                    width: parent.width
                    height: parent.height
                    smooth: true
                }
                // 圆形遮罩
                Rectangle {
                    id: mask
                    width: parent.width
                    height: parent.height
                    radius: width / 2
                    visible: false
                }
                // 应用遮罩效果
                OpacityMask {
                    anchors.fill: parent
                    source: originalImage
                    maskSource: mask
                }
            }
            Column{
                height: 72
                spacing: 15
                Text{
                    font.family: "微软雅黑"
                    font.pointSize: 12
                    color: "white"
                    height: contentHeight
                    width: contentWidth
                    text: "春日影"+"<font color='gray' size='2'> - CRYCHIC</font>"
                }
                Row{
                    spacing: 20
                    Repeater{
                        model:[
                            "qrc:/imgs/add.png",
                            "qrc:/imgs/pinlun.png",
                            "qrc:/imgs/share.png",
                            "qrc:/imgs/download.png"
                        ]
                        Image{
                            id:leftImg
                            height: index != 2 ? 22 : 24
                            width: height
                            anchors.verticalCenter: parent.verticalCenter
                            source: modelData
                            layer.effect: ColorOverlay{
                                source: leftImg
                                color: "white"
                            }
                            MouseArea{
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: {
                                    leftImg.layer.enabled=true
                                    cursorShape=Qt.PointingHandCursor
                                }
                                onExited: {
                                    leftImg.layer.enabled=false
                                    cursorShape=Qt.ArrowCursor
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
