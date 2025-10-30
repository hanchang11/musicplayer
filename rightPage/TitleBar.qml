import QtQuick 2.15
import "./title"
Item {
    SearchRow{
        id:searchRow
        anchors.left: parent.left
        anchors.leftMargin: 50
        anchors.top: parent.top
        height: parent.height
        width: 300
    }
    UserConfigRow{
        id:userConfigRow
        anchors.right: windowScaleRow.left
        anchors.top: parent.top
        height: parent.height
        width: 220
    }
    WindowScaleRow{
        id:windowScaleRow
        width: 285
        anchors.right: parent.right
        anchors.top: parent.top
        height: parent.height
    }
}
