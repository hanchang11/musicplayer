import QtQuick 2.15
import QtGraphicalEffects 1.15

Item{

    Row{
        id:miniRow
        anchors.verticalCenter: parent.verticalCenter
        anchors.right: parent.right
        anchors.rightMargin: 0.01*playerWindow.width
        spacing: 15

        property int btnSize: 20

        Image{
            id:miniImg
            source: "../imgs/window_mini.png"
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
                onEntered: miniImg.layer.enabled=true
                onExited: miniImg.layer.enabled=false
                onClicked: {
                    playerWindow.showNormal()
                }
            }
        }
        Image{
            id:minImg
            source: "../imgs/window_min.png"
            anchors.verticalCenter: parent.verticalCenter
            width: miniRow.btnSize
            height: width
            layer.enabled: false
            layer.effect: ColorOverlay{
                color: "white"
                source: minImg
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: minImg.layer.enabled=true
                onExited: minImg.layer.enabled=false
                onClicked: {
                    playerWindow.showMinimized()
                }
            }
        }
        Image{
            id:maxImg
            source: "../imgs/window_max.png"
            anchors.verticalCenter: parent.verticalCenter
            width: miniRow.btnSize
            height: width
            layer.enabled: false
            layer.effect: ColorOverlay{
                color: "white"
                source: maxImg
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: maxImg.layer.enabled=true
                onExited: maxImg.layer.enabled=false
                onClicked: {
                    playerWindow.showMaximized()
                }
            }
        }
        Image{
            id:closeImg
            source: "../imgs/window_close.png"
            anchors.verticalCenter: parent.verticalCenter
            width: miniRow.btnSize
            height: width
            layer.enabled: false
            layer.effect: ColorOverlay{
                color: "white"
                source: closeImg
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: closeImg.layer.enabled=true
                onExited: closeImg.layer.enabled=false
                onClicked: {
                    Qt.quit()
                }
            }
        }
    }
}
