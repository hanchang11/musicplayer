import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15
import "./commonUI"
import "./leftPage"
import "./playBar"
import "./rightPage"
import "./basic"

PlayerWindow {
    id:playerWindow
    width: 1200
    height: 800
    Connections{
        target:Basic
        function onOpenLoginPop(){
            loginPop.open()
        }
    }

    LeftPage{
        id:leftPage
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: playBar.top
        width: 255
    }
    RightPage{
        id:rightPage
        anchors.right: parent.right
        anchors.bottom: playBar.top
        anchors.left: leftPage.right
        anchors.top: parent.top
    }
    PlayBar{
        id:playBar
        height: 100
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.right: parent.right
    }
    LoginPop{
        id:loginPop
        width: 440
        height: 540
        anchors.centerIn: parent
    }
}
