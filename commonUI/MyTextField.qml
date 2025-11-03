import QtQuick 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15
import "../basic"

TextField{
    id:passwordField
    width: 340
    height: 40
    font.pixelSize: height/2
    font.family: "microsoft yahei"
    color: Basic.fieldTextColor
    placeholderText: "请输入"
    placeholderTextColor: Basic.placeholderTextColor
    verticalAlignment: Text.AlignVCenter
    selectByMouse:true
    selectionColor: "deepskyblue"
    selectedTextColor: "white"
    background: Rectangle{
        anchors.fill: parent
        radius: height/2
        color: Basic.fieldBgColor
        border.width: 1
        border.color: passwordField.focus ? Basic.fieldBgColor:Basic.fieldBgBoardColor
    }
}
