import QtQuick 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15
import "../../../commonUI"

Item {

    Flickable{
        id:flickable
        anchors.fill: parent
        contentHeight: 2200
        clip: true
        ScrollBar.vertical: ScrollBar{
            anchors.right: parent.right
            width: 12
            contentItem: Rectangle{
                visible: parent.active
                implicitWidth: 12
                radius: width/2
                color: "#42424b"
            }
        }
        Column{
            anchors.fill: parent
            clip:true
            spacing: 30
            Item{
                anchors.left: parent.left
                anchors.right: parent.right
                height: 200
                MouseArea{
                    id:mouseAreaPic
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        cursorShape=Qt.PointingHandCursor
                    }
                    onExited: {
                        cursorShape=Qt.ArrowCursor
                    }
                    Image{
                        id:leftImgPic
                        anchors.left: parent.left
                        anchors.leftMargin: 10
                        width: 30
                        height: width*1.5
                        visible: mouseAreaPic.containsMouse
                        anchors.verticalCenter: parent.verticalCenter
                        source: "../../../imgs/left.png"
                        layer.effect:ColorOverlay{
                            source: leftImgPic
                            color: "white"
                        }
                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: {
                                leftImgPic.layer.enabled=true
                                cursorShape=Qt.PointingHandCursor
                            }
                            onExited: {
                                leftImgPic.layer.enabled=false
                                cursorShape=Qt.ArrowCursor
                            }
                            onClicked: {
                                carousel.leftCarousel()
                            }
                        }
                    }
                    Image{
                        id:rightImgPic
                        anchors.right: parent.right
                        anchors.rightMargin: 10
                        width: 30
                        height: width*1.5
                        visible: mouseAreaPic.containsMouse
                        anchors.verticalCenter: parent.verticalCenter
                        source: "../../../imgs/right.png"
                        layer.effect:ColorOverlay{
                            source: rightImgPic
                            color: "white"
                        }
                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: {
                                rightImgPic.layer.enabled=true
                                cursorShape=Qt.PointingHandCursor
                            }
                            onExited: {
                                rightImgPic.layer.enabled=false
                                cursorShape=Qt.ArrowCursor
                            }
                            onClicked: {
                                carousel.rightCarousel()
                            }
                        }
                    }
                }

                Item{
                    anchors.centerIn: parent
                    height: parent.height
                    width: parent.width*0.9
                    CarouselItem{
                        id:carousel
                        anchors.fill: parent
                        clip: true
                        model: ["red","orange","yellow","green","cyan","blue"]
                        indicatorY:-5
                        delegate: Row{
                            width: carousel.width-20
                            height: carousel.height-20
                            spacing: 20
                            // color: modelData
                            Rectangle{
                                height: parent.height
                                width: (parent.width-parent.spacing)/2
                                anchors.verticalCenter: parent.verticalCenter
                                color: modelData
                            }
                            Rectangle{
                                height: parent.height
                                width: (parent.width-parent.spacing)/2
                                anchors.verticalCenter: parent.verticalCenter
                                color: modelData
                            }
                        }
                    }
                }
            }
        }
    }
}
