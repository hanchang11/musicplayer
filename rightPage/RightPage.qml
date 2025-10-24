import QtQuick 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15

Rectangle{
    id:rightRect
    color: "#13131a"

    function clearSearchFocus(){
        searchRow.clearSearchBoxFocus()
    }

    SearchRow{
        id:searchRow
        anchors.left: parent.left
        anchors.leftMargin: 50
        anchors.top: parent.top
        height: 60
        width: 300
    }
    UserConfigRow{
        id:userConfigRow
        anchors.right: windowScaleRow.left
        anchors.top: parent.top
        height: 60
        width: 190
    }
    WindowScaleRow{
        id:windowScaleRow
        width: 290
        anchors.right: parent.right
        anchors.top: parent.top
        height: 60
    }
}
