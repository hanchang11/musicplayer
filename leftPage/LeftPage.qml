import QtQuick 2.15
import QtGraphicalEffects 1.15
import "../commonUI"
import "../basic"

RadiusRectangle{
    id:leftRect
    color:"#1a1a21"
    cornersRadius: [10,0,0,0]
    Item{
        anchors.fill: parent
        anchors.margins: 20
        Row{
            id:titleRow
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            height: 36
            spacing: 18
            Rectangle{
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
                width: 30
                height: width
                radius: width/2
                Image{
                    id:logoImg
                    anchors.centerIn: parent
                    width: 36
                    height: width
                    source: "../imgs/wangyiyun-copy.png"
                }
            }
            Text{
                anchors.verticalCenter: parent.verticalCenter
                height: contentHeight
                width: contentWidth
                font.family: "微软雅黑"
                font.bold: true
                font.pointSize: 15
                color: "white"
                text: "某易云音乐"
            }
        }
        Column{
            id:leftColumn
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: titleRow.bottom
            anchors.topMargin: 30
            height: 100
            spacing: 5
            property int currentIndex: -1
            Component.onCompleted: currentIndex=0
            ListModel{
                id:columnModel
                ListElement{
                    name:"精选"
                    icon:"qrc:/imgs/jingxuan.png"
                }
                ListElement{
                    name:"播客"
                    icon:"qrc:/imgs/boke.png"
                }
                ListElement{
                    name:"关注"
                    icon:"qrc:/imgs/guanzhu.png"
                }
                ListElement{
                    name:""
                    icon:""
                }
                ListElement{
                    name:"我喜欢的音乐"
                    icon:"qrc:/imgs/xihuan.png"
                }
                ListElement{
                    name:"最近播放"
                    icon:"qrc:/imgs/zuijin.png"
                }
                ListElement{
                    name:"下载管理"
                    icon:"qrc:/imgs/xiazaiguanli.png"
                }
                ListElement{
                    name:"本地音乐"
                    icon:"qrc:/imgs/jingxuan.png"
                }
                ListElement{
                    name:""
                    icon:""
                }
            }
            Repeater{
                model:columnModel
                Item{
                    height: 40
                    width: parent.width
                    Rectangle{
                        anchors.verticalCenter: parent.verticalCenter
                        height: 1
                        anchors.left: parent.left
                        anchors.leftMargin: 10
                        anchors.right: parent.right
                        anchors.rightMargin: 10
                        color: "#2a2a2a"
                        visible: name==""
                    }
                    Rectangle{
                        id:bgRect1
                        anchors.fill: parent
                        radius: 10
                        visible: leftColumn.currentIndex==index
                        color: "#e93b63"
                        onVisibleChanged: {
                            img.layer.enabled=visible
                        }
                    }
                    Rectangle{
                        id:bgRect2
                        anchors.fill: parent
                        radius: 10
                        visible: leftColumn.currentIndex!=index && mouseArea.containsMouse
                        opacity: 0.1
                    }
                    Row{
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 10
                        spacing: 16
                        Image{
                            id:img
                            anchors.verticalCenter: parent.verticalCenter
                            height: 20
                            width: height
                            source: icon
                            layer.effect: ColorOverlay{
                                source: img
                                color: "white"
                            }
                        }
                        Text{
                            anchors.verticalCenter: parent.verticalCenter
                            height: contentHeight
                            width: contentWidth
                            font.family: "微软雅黑"
                            font.pointSize: 11
                            color: leftColumn.currentIndex==index ? "white":"lightgray"
                            text: name
                        }
                    }
                    MouseArea{
                        id:mouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        enabled: name!=""
                        onEntered: {
                            cursorShape=Qt.PointingHandCursor
                        }
                        onExited: {
                            cursorShape=Qt.ArrowCursor
                        }
                        onClicked: {
                            leftColumn.currentIndex=index
                            switch(index){
                            case 0:Basic.pushItemToStack("qrc:/rightPage/stackPages/CloudMusicCherryPick.qml")
                                break;
                            case 1:Basic.pushItemToStack("qrc:/rightPage/stackPages/CloudMusicStudio.qml")
                                break;
                            case 2:Basic.pushItemToStack("qrc:/rightPage/stackPages/CloudMusicFavorite.qml")
                                break;
                            default:break;
                            }
                        }
                    }
                }
            }
        }
    }
}
