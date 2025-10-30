import QtQuick 2.15
import QtGraphicalEffects 1.15
import QtQuick.Window 2.15

Item{

    Row{
        id:miniRow
        anchors.verticalCenter: parent.verticalCenter
        anchors.right: parent.right
        anchors.rightMargin: 0.02*playerWindow.width
        spacing: 15

        property int btnSize: 18
        //mini窗口
        Image{
            id:miniImg
            source: "../../imgs/window_mini.png"
            anchors.verticalCenter: parent.verticalCenter
            width: miniRow.btnSize
            height: width
            layer.enabled: false
            layer.effect: ColorOverlay{
                color: "white"
                source: miniImg
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    miniImg.layer.enabled=true
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    miniImg.layer.enabled=false
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {
                    // playerWindow.showNormal()
                    console.log(playerWindow.visibility)
                }
            }
        }
        //最小化
        Image{
            id:minImg
            source: "../../imgs/window_min.png"
            anchors.verticalCenter: parent.verticalCenter
            width: miniRow.btnSize-2
            height: width
            layer.enabled: false
            layer.effect: ColorOverlay{
                color: "white"
                source: minImg
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    minImg.layer.enabled=true
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    minImg.layer.enabled=false
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {
                    playerWindow.showMinimized()
                }
            }
        }
        //最大化
        Image{
            id:maxImg
            source: playerWindow.visibility == Window.Maximized ? "../../imgs/window_restore.png" : "../../imgs/window_max.png"
            anchors.verticalCenter: parent.verticalCenter
            width: miniRow.btnSize-2
            height: width
            layer.enabled: false
            layer.effect: ColorOverlay{
                color: "white"
                source: maxImg
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    maxImg.layer.enabled=true
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    maxImg.layer.enabled=false
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {
                    if(playerWindow.visibility==Window.Maximized){
                        playerWindow.showNormal()
                    }else{
                        playerWindow.showMaximized()
                    }
                }
            }
        }
        //关闭
        Image{
            id:closeImg
            source: "../../imgs/window_close.png"
            anchors.verticalCenter: parent.verticalCenter
            width: miniRow.btnSize-2
            height: width
            layer.enabled: false
            layer.effect: ColorOverlay{
                color: "white"
                source: closeImg
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    closeImg.layer.enabled=true
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    closeImg.layer.enabled=false
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {
                    Qt.quit()
                }
            }
        }
    }
}
