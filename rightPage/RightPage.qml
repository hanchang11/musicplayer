import QtQuick 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15
import "../commonUI"
import "../basic"

RadiusRectangle{
    id:rightRect
    color: "#13131a"
    cornersRadius: [0,10,0,0]
    function clearSearchFocus(){
        searchRow.clearSearchBoxFocus()
    }
    Connections{
        target: Basic
        function onPushItemToStack(path){
            pageStackView.push(path)
            Basic.backStack.push(()=>{pageStackView.pop()})
        }

        // function onPushStack(){
        //     pageStackView.push(Basic.backStack[Basic.backStack.length-1])
        // }
        // function onPopStack(){
        //     pageStackView.pop()
        // }
    }

    TitleBar{
        id:titleBar
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: 80
    }
    StackView{
        id:pageStackView
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.top: titleBar.bottom
        clip: true
        initialItem: "qrc:/rightPage/stackPages/CloudMusicCherryPick.qml"
    }
}
