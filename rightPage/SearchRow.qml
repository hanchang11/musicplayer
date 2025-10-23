import QtQuick 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15

Item {
    Row{
        spacing: 8
        anchors.verticalCenter: parent.verticalCenter
        Rectangle{
            height: 40
            width: 30
            radius: 8
            anchors.verticalCenter: parent.verticalCenter
            gradient: Gradient{
                orientation: Gradient.Horizontal
                GradientStop{color:"#21283d";position:0}
                GradientStop{color:"#382635";position:1}
            }
            Rectangle{
                anchors.fill: parent
                anchors.margins: 2
                gradient: Gradient{
                    orientation: Gradient.Horizontal
                    GradientStop{color:"#1a1d29";position:0}
                    GradientStop{color:"#241c26";position:1}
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
                source: "../imgs/back.png"
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: backHoverRect.visible=true
                    onExited: backHoverRect.visible=false
                    onClicked: {

                    }
                }
            }
        }
        TextField{
            height: 40
            width: 300
            anchors.verticalCenter: parent.verticalCenter
            selectByMouse:true
            color: "white"
            font.family: "microsoft yahei"
            selectionColor: "deepskyblue"
            selectedTextColor: "white"
            leftPadding: 50
            placeholderText:"春日影 - CRYCHIC"
            font.pointSize: 11
            onFocusChanged: {
                if(focus){
                    searchInnerRect.gradientStopPos=0
                }else{
                    searchInnerRect.gradientStopPos=1
                }
            }
            background: Rectangle{
                radius: 8
                anchors.fill: parent
                gradient: Gradient{
                    orientation: Gradient.Horizontal
                    GradientStop{color:"#21283d";position:0}
                    GradientStop{color:"#382635";position:1}
                }
                Rectangle{
                    id:searchInnerRect
                    anchors.fill: parent
                    anchors.margins: 2
                    property real gradientStopPos: 1
                    gradient: Gradient{
                        orientation: Gradient.Horizontal
                        GradientStop{color:"#1a1d29";position:0}
                        GradientStop{color:"#241c26";position:searchInnerRect.gradientStopPos}
                    }
                }
            }
            Image{
                id:searchImg
                anchors.left: parent.left
                anchors.leftMargin: width/2
                anchors.verticalCenter: parent.verticalCenter
                source: "../imgs/search.png"
                height: 26
                width: height
                layer.enabled: false
                layer.effect: ColorOverlay{
                    color: "white"
                    source: searchImg
                }
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: searchImg.layer.enabled=true
                    onExited: searchImg.layer.enabled=false
                    onClicked: {

                    }
                }
            }
        }
        Rectangle{
            height: 40
            width: height
            radius: 8
            anchors.verticalCenter: parent.verticalCenter
            gradient: Gradient{
                orientation: Gradient.Horizontal
                GradientStop{color:"#21283d";position:0}
                GradientStop{color:"#382635";position:1}
            }
            Rectangle{
                anchors.fill: parent
                anchors.margins: 2
                gradient: Gradient{
                    orientation: Gradient.Horizontal
                    GradientStop{color:"#1a1d29";position:0}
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
                source: "../imgs/mkf.png"
                layer.enabled: false
                layer.effect: ColorOverlay{
                    color: "white"
                    source: mkfImg
                }
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: mkfHoverRect.visible=true
                    onExited: mkfHoverRect.visible=false
                    onClicked: {

                    }
                }
            }
        }
    }
}
