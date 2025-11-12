import QtQuick 2.15
import QtGraphicalEffects 1.15
import QtQuick.Controls 2.15
import "../../basic"

Item {
    id:root
    Item{
        anchors.fill: parent
        // anchors.leftMargin: 50
        anchors.topMargin: 20
        Flow{
            id:menuFlow
            anchors.left: parent.left
            anchors.leftMargin: 50
            anchors.top: parent.top
            height: 25
            spacing: 20
            property int currentIndex: 0
            Repeater{
                model:["精选","歌单广场","排行榜","歌手"]
                delegate:Text{
                    id:menuItemText
                    font.pointSize: 12
                    font.family: "microsoft yahei"
                    font.bold: menuFlow.currentIndex == index
                    text: modelData
                    color: menuFlow.currentIndex == index ? "white":"gray"
                    width: contentWidth
                    height: contentHeight
                    layer.effect: ColorOverlay{
                        source: menuItemText
                        color: "lightgray"
                    }
                    Rectangle{
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.bottom
                        anchors.topMargin: 3
                        height: 3
                        width: parent.width*0.9
                        color: Basic.red
                        visible: menuFlow.currentIndex==index
                    }
                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: {
                            if(menuFlow.currentIndex!=index){
                                menuItemText.layer.enabled=true
                            }
                            cursorShape=Qt.PointingHandCursor
                        }
                        onExited: {
                            menuItemText.layer.enabled=false
                            cursorShape=Qt.ArrowCursor
                        }
                        onClicked: {
                            menuItemText.layer.enabled=false
                            menuFlow.currentIndex=index
                        }
                    }
                }
            }
        }
        StackView{
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: menuFlow.bottom
            anchors.topMargin: 30
            anchors.bottom: parent.bottom
            clip: true
            initialItem: "qrc:/rightPage/stackPages/cloudMusicCherryPick/CherryPick.qml"
        }
    }
}
