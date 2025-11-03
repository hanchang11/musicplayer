import QtQuick 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15
import "../../basic"

Popup{
    id:root
    background: Rectangle{
        color: "#2d2d37"
        radius: 10
        anchors.fill: parent
        Item{
            id:historyTitleItem
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.topMargin: 20
            anchors.leftMargin: 30
            anchors.rightMargin: 30
            height: 30
            Text{
                id:searchHistoryText
                color:"#7f7f85"
                text: "搜索历史"
                font.family: "microsoft yahei"
                font.pointSize: 12
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
            }
            Image{
                id:deleteHistoryImg
                source: "../../imgs/delete.png"
                anchors.verticalCenter: searchHistoryText.verticalCenter
                anchors.right: parent.right
                height: 30
                width: height
                layer.effect: ColorOverlay{
                    color: "white"
                    source: deleteHistoryImg
                }
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        deleteHistoryImg.layer.enabled=true
                        cursorShape=Qt.PointingHandCursor
                    }
                    onExited: {
                        deleteHistoryImg.layer.enabled=false
                        cursorShape=Qt.ArrowCursor
                    }
                    onClicked: {
                        historyFlowModel.clear()
                    }
                }
            }
        }
        ListModel{
            id:historyFlowModel
            ListElement{songName:"Style"}
            ListElement{songName:"Love Story"}
            ListElement{songName:"Blank Space"}
            ListElement{songName:"Shake It Off"}
            ListElement{songName:"Lemon"}
            ListElement{songName:"Ref:rain"}
            ListElement{songName:"星屑ビーナス"}
            ListElement{songName:"カタオモイ"}
            ListElement{songName:"富士山下"}
            ListElement{songName:"最佳损友"}
            ListElement{songName:""}
        }
        //搜索历史
        Flow{
            id:historyFlow
            anchors.top: historyTitleItem.bottom
            anchors.left: historyTitleItem.left
            anchors.right: historyTitleItem.right
            anchors.topMargin: 20
            spacing: 20

            property bool showAll: false

            Repeater{
                model: historyFlowModel
                delegate:Rectangle{
                    border.width: 1
                    border.color: "gray"
                    radius: 10
                    width: historyName.width+20
                    height: historyName.height+20
                    color: "#00000000"
                    visible: (index < 8 || index ==historyFlowModel.count-1) || historyFlow.showAll
                    Rectangle{
                        id:nameBgRect
                        anchors.fill: parent
                        color: "white"
                        opacity: 0.2
                        visible: false
                        radius: parent.radius
                    }
                    Text{
                        id:historyName
                        anchors.centerIn: parent
                        text: index == historyFlowModel.count-1 ? (historyFlow.showAll ? "-":"+"):songName
                        color: "#ddd"
                        font.family: "microsoft yahei"
                        font.pointSize: 10
                        width: contentWidth
                        height: contentHeight
                    }
                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: {
                            nameBgRect.visible=true
                            cursorShape=Qt.PointingHandCursor
                        }
                        onExited: {
                            nameBgRect.visible=false
                            cursorShape=Qt.ArrowCursor
                        }
                        onClicked: {
                            if(index == historyFlowModel.count-1){
                                historyFlow.showAll=!historyFlow.showAll
                            }else{
                                searchBox.text=songName
                                root.close()
                            }
                        }
                    }
                }
            }
        }
        //热搜榜单
        Item{
            anchors.left: historyTitleItem.left
            anchors.right: historyTitleItem.right
            anchors.top: historyFlow.bottom
            anchors.topMargin: 20
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 20
            Text{
                id:hotSearchText
                anchors.left: parent.left
                anchors.top: parent.top
                height: contentHeight
                width: contentWidth
                text: "热搜榜"
                font.family: "microsoft yahei"
                font.pointSize: 12
                color: "#7f7f85"
            }
            ListModel{
                id:hotSongModel
                ListElement{songName:"K歌之王"}
                ListElement{songName:"恋人"}
                ListElement{songName:"闹天宫"}
                ListElement{songName:"林俊杰"}
                ListElement{songName:"我怀念的"}
                ListElement{songName:"爱错"}
                ListElement{songName:"到时说爱我"}
                ListElement{songName:"牵丝戏"}
                ListElement{songName:"杨和苏"}
            }
            ListView{
                id:hotSongList
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: hotSearchText.bottom
                anchors.bottom: parent.bottom
                anchors.topMargin: 20
                model: hotSongModel
                spacing: 10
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
                delegate: Item{
                    width: hotSongList.width
                    height: 40
                    Rectangle{
                        id:hotSongBgRect
                        anchors.fill: parent
                        radius: 10
                        color: "white"
                        opacity: 0.2
                        visible: false
                    }
                    Text {
                        id: hotSongIndexText
                        text: index+1
                        font.bold: true
                        font.family: "microsoft yahei"
                        font.pointSize: 10
                        color: index < 3 ? Basic.red : "#ddd"
                        anchors.verticalCenter: parent.verticalCenter
                        horizontalAlignment: Text.AlignHCenter
                        height: contentHeight
                        width: height*2
                    }
                    Text{
                        anchors.verticalCenter: parent.verticalCenter
                        text: songName
                        font.family: "microsoft yahei"
                        font.pointSize: 10
                        color: "#ddd"
                        anchors.left: hotSongIndexText.right
                        anchors.leftMargin: 20
                    }
                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: {
                            hotSongBgRect.visible=true
                            cursorShape=Qt.PointingHandCursor
                        }
                        onExited: {
                            hotSongBgRect.visible=false
                            cursorShape=Qt.ArrowCursor
                        }
                        onClicked: {
                            searchBox.text=songName
                            root.close()
                        }
                    }
                }
            }
        }
    }
}
