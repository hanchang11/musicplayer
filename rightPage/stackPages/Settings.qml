import QtQuick 2.15
import QtGraphicalEffects 1.15
import QtQuick.Controls 2.15
import "./settingsItems"
import "../../commonUI"
import "../../basic"

Item {
    Item{
        anchors.fill: parent
        anchors.leftMargin: 50
        anchors.topMargin: 30
        Text{
            id:titleText
            text: "设置"
            font.family: "microsoft yahei"
            color: "white"
            font.pointSize: 18
            font.bold: true
            height: contentHeight
            width: contentWidth
            anchors.left: parent.left
            anchors.top: parent.top
        }
        //菜单
        Flow{
            id:menuFlow
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: titleText.bottom
            anchors.topMargin: 25
            height: 25
            spacing: 25
            property int currentIndex: 0
            property var menuItemPos: [0,150,580,860,1750,2210,2970,3750,4630,4820]
            Repeater{
                anchors.fill: parent
                model:["账号","常规","系统","播放","消息与隐私","快捷键","音质与下载","桌面歌词","工具","关于某易云音乐"]
                delegate:Text{
                    id:menuItemText
                    font.pointSize: 12
                    font.family: "microsoft yahei"
                    font.bold: true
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
                            flickableBar.position=menuFlow.menuItemPos[index]/flickable.contentHeight
                        }
                    }
                }
            }
        }
        //分割线
        Rectangle{
            id:line
            anchors.left: parent.left
            anchors.top: menuFlow.bottom
            anchors.topMargin: 25
            height: 1
            anchors.right: parent.right
            anchors.rightMargin: 50
            color: "#2a2a2a"
        }
        Flickable{
            id:flickable
            anchors.left: parent.left
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            anchors.top: line.bottom
            contentHeight: 5120
            clip: true
            ScrollBar.vertical: ScrollBar{
                id:flickableBar
                anchors.right: parent.right
                width: 12
                contentItem: Rectangle{
                    visible: parent.active
                    implicitWidth: 12
                    radius: width/2
                    color: "#42424b"
                }
                onPositionChanged: {
                    // console.log(position)
                    if(position>=0 && position<150/flickable.contentHeight){
                        menuFlow.currentIndex=0
                    }else if(position>=150/flickable.contentHeight && position<580/flickable.contentHeight){
                        menuFlow.currentIndex=1
                    }else if(position>=580/flickable.contentHeight && position<860/flickable.contentHeight){
                        menuFlow.currentIndex=2
                    }else if(position>=860/flickable.contentHeight && position<1750/flickable.contentHeight){
                        menuFlow.currentIndex=3
                    }else if(position>=1750/flickable.contentHeight && position<2210/flickable.contentHeight){
                        menuFlow.currentIndex=4
                    }else if(position>=2210/flickable.contentHeight && position<2970/flickable.contentHeight){
                        menuFlow.currentIndex=5
                    }else if(position>=2970/flickable.contentHeight && position<3750/flickable.contentHeight){
                        menuFlow.currentIndex=6
                    }else if(position>=3750/flickable.contentHeight && position<4630/flickable.contentHeight){
                        menuFlow.currentIndex=7
                    }else if(position>=4630/flickable.contentHeight && position<4820/flickable.contentHeight){
                        menuFlow.currentIndex=8
                    }else if(position>=4820/flickable.contentHeight){
                        menuFlow.currentIndex=9
                    }
                }
            }
            Column{
                anchors.fill: parent
                spacing: 30
                SettingUser{ //0-150
                    id:settingUser
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 120
                }
                SettingGeneral{ //150-580
                    id:settingGeneral
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 400
                }
                SettingSystem{ //580-860
                    id:settingSystem
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 250
                }
                SettingPlay{ //860-1750
                    id:settingPlay
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 860
                }
                SettingMsg{ //1750-2210
                    id:settingMsg
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 430
                }
                SettingHotKey{ //2210-2970
                    id:settingHotKey
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 730
                }
                SettingDownload{ //2970-3750
                    id:settingDownload
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 750
                }
                SettingSongWord{ //3750-4630
                    id:settingSongWord
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 850
                }
                SettingTool{ //4630-4820
                    id:settingTool
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 160
                }
                SettingAbout{ //4820-5120
                    id:settingAbout
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 300
                }
            }
        }
    }
}
