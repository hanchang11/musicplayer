import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import "../../../commonUI"

Item {
    Rectangle{
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.rightMargin: 50
        color: "#2a2a2a"
        height: 1
    }
    Text{
        id:generalText
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.topMargin: 30
        text: "音乐与下载"
        font.pointSize: 12
        font.family: "microsoft yahei"
        font.bold: true
        color: "white"
    }
}
