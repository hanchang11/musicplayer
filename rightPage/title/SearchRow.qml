import QtQuick 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15
import "../../commonUI"
import "../../basic"

Item {
    id:root

    Connections{
        target: Basic
        function onBgClicked(){
            searchBox.focus=false
        }
    }

    Row{
        spacing: 8
        anchors.verticalCenter: parent.verticalCenter
        //上一层
        Rectangle{
            height: 40
            width: 30
            radius: 8
            anchors.verticalCenter: parent.verticalCenter
            gradient: Gradient{
                orientation: Gradient.Horizontal
                GradientStop{color:"#21283d";position:0}
                GradientStop{color:"#21283d";position:1}
            }
            Rectangle{
                anchors.fill: parent
                anchors.margins: 2
                gradient: Gradient{
                    orientation: Gradient.Horizontal
                    GradientStop{color:"#1a1d29";position:0}
                    GradientStop{color:"#1a1d29";position:1}
                }
            }
            Rectangle{
                id:backHoverRect
                anchors.fill: parent
                anchors.margins: 2
                opacity: 0.2
                color: "white"
                visible: false
                radius: 8
            }
            Image{
                anchors.fill: parent
                anchors.margins: 7
                source: "../../imgs/back.png"
                // enabled: Basic.backStack.length>0
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        backHoverRect.visible=true
                        cursorShape=Qt.PointingHandCursor
                    }
                    onExited: {
                        backHoverRect.visible=false
                        cursorShape=Qt.ArrowCursor
                    }
                    onClicked: {
                        console.log("depth:",Basic.backStack.length)
                        Basic.backStack.pop()()
                    }
                }
            }
        }
        //搜索框
        MpSearchBox{
            id:searchBox
            height: 40
            width: 340
            anchors.verticalCenter: parent.verticalCenter
        }
        //搜索弹出
        SearchBoxPopup{
            id:searchPop
            width: parent.width
            height: 600
            y: searchBox.height+10
        }
        //录音按钮
        Rectangle{
            height: 40
            width: height
            radius: 8
            anchors.verticalCenter: parent.verticalCenter
            gradient: Gradient{
                orientation: Gradient.Horizontal
                GradientStop{color:"#382635";position:0}
                GradientStop{color:"#382635";position:1}
            }
            Rectangle{
                anchors.fill: parent
                anchors.margins: 2
                gradient: Gradient{
                    orientation: Gradient.Horizontal
                    GradientStop{color:"#241c26";position:0}
                    GradientStop{color:"#241c26";position:1}
                }
            }
            Rectangle{
                id:mkfHoverRect
                anchors.fill: parent
                anchors.margins: 2
                opacity: 0.2
                color: "white"
                visible: false
                radius: 8
            }
            Image{
                id:mkfImg
                anchors.fill: parent
                anchors.margins: 7
                source: "../../imgs/mkf.png"
                layer.enabled: false
                layer.effect: ColorOverlay{
                    color: "white"
                    source: mkfImg
                }
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        mkfHoverRect.visible=true
                        cursorShape=Qt.PointingHandCursor
                    }
                    onExited: {
                        mkfHoverRect.visible=false
                        cursorShape=Qt.ArrowCursor
                    }
                    onClicked: {

                    }
                }
            }
        }
    }
}
