import QtQuick 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15

TextField{
    id:textFiled
    signal searchClicked()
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
            searchPop.open()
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
    // MouseArea{
    //     anchors.fill: parent
    //     anchors.leftMargin: searchImg.width
    //     anchors.rightMargin: clearSearchBoxImg.width
    //     hoverEnabled: true
    //     onEntered: {
    //         if(textFiled.text!=""){
    //             clearSearchBoxImg.visible=true
    //         }
    //         console.log("enter")
    //     }
    //     onExited: {
    //         clearSearchBoxImg.visible=false
    //         console.log("exit")
    //     }
    //     onClicked: {
    //         textFiled.focus=true
    //     }
    // }
    // Image{
    //     id:clearSearchBoxImg
    //     anchors.right: parent.right
    //     anchors.verticalCenter: parent.verticalCenter
    //     anchors.rightMargin: width/2
    //     height: 20
    //     width: visible ? height:0
    //     visible: false
    //     source: "../imgs/clearBox.png"
    //     layer.enabled: false
    //     layer.effect: ColorOverlay{
    //         color: "white"
    //         source: clearSearchBoxImg
    //     }
    //     MouseArea{
    //         anchors.fill: parent
    //         hoverEnabled: true
    //         onEntered: clearSearchBoxImg.layer.enabled=true
    //         onExited: clearSearchBoxImg.layer.enabled=false
    //         onClicked: {
    //             textFiled.text=""
    //         }
    //     }
    // }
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
                textFiled.searchClicked()
            }
        }
    }
}
