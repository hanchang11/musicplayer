import QtQuick 2.15
import QtQuick.Controls 2.15

ComboBox{
    id:fontBox
    model: ["默认","仿宋","华文仿宋","华文中宋","华文宋体","华文楷体","华文隶书","宋体","黑体","微软雅黑","楷体","方正姚体","方正舒体"]
    property int indicatorRotate:fontPop.visible ? 180: 0
    popup: Popup{
        id:fontPop
        y:parent.height+5
        width: parent.width
        height: fontList.count*40>200 ? 200:(fontList.count*40+(fontList.count-1)*10)
        background:Rectangle{
            anchors.fill: parent
            radius: 10
            color: "#2d2d37"
        }
        contentItem: ListView{
            id:fontList
            clip: true
            model: fontBox.model
            anchors.fill: parent
            delegate:Rectangle{
                id:delegateRect
                width: fontBox.width-12
                height: listItemText.contentHeight+20
                radius: 10
                color: "transparent"
                Text{
                    id:listItemText
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.leftMargin: 10
                    font.family: "microsoft yahei"
                    font.pointSize: 10
                    color: "white"
                    text: modelData
                    width: delegateRect.width
                    wrapMode: Text.WordWrap
                }
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        delegateRect.color="#393943"
                    }
                    onExited: {
                        delegateRect.color="transparent"
                    }
                    onClicked: {
                        fontBox.currentIndex=index
                        fontPop.close()
                    }
                }
            }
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
        }
    }
    background: Rectangle{
        anchors.fill: parent
        radius: width/2
        border.width: 1
        border.color: "#28282e"
        color: "#1a1a20"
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
                if(fontBox.popup.visible){
                    fontBox.popup.close()
                }else{
                    fontBox.popup.open()
                }
            }
        }
    }
    contentItem:Text{
        text: fontBox.currentText
        font.family: "微软雅黑"
        font.pointSize: 10
        verticalAlignment: Text.AlignVCenter
        color: "white"
        anchors.fill: parent
        leftPadding: 20
    }
    indicator: Image{
        id:downBtn
        source: "../../imgs/loaddown.png"
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        height: width
        width: 18
        anchors.rightMargin: 10
        rotation: fontBox.indicatorRotate
    }
}
