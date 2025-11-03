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
        text: "快捷键"
        font.pointSize: 12
        font.family: "microsoft yahei"
        font.bold: true
        color: "white"
    }
    ColumnLayout{
        anchors.left: parent.left
        anchors.leftMargin: 150
        anchors.top: parent.top
        anchors.topMargin: 30
        spacing: 30
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 50
            Text{
                anchors.verticalCenter: parent.verticalCenter
                font.pointSize: 11
                font.bold: true
                font.family: "microsoft yahei"
                height: contentHeight
                width: 120
                color: "white"
                text: "功能说明"
            }
            Text{
                anchors.verticalCenter: parent.verticalCenter
                font.pointSize: 11
                font.bold: true
                font.family: "microsoft yahei"
                height: contentHeight
                width: 225
                color: "white"
                text: "快捷键"
            }
            Text{
                anchors.verticalCenter: parent.verticalCenter
                font.pointSize: 11
                font.bold: true
                font.family: "microsoft yahei"
                height: contentHeight
                width: 225
                color: "white"
                text: "全局快捷键"
            }
        }
        ListModel{
            id:hotkeyModel
            ListElement{name:"播放/暂停";hotkey:"Ctrl + P";global_hotkey:"Ctrl + Alt + P"}
            ListElement{name:"上一首";hotkey:"Ctrl + Left";global_hotkey:"Ctrl + Alt + Left"}
            ListElement{name:"下一首";hotkey:"Ctrl + Right";global_hotkey:"Ctrl + Alt + Right"}
            ListElement{name:"音量加";hotkey:"Ctrl + Up";global_hotkey:"Ctrl + Alt + Up"}
            ListElement{name:"音量减";hotkey:"Ctrl + Down";global_hotkey:"Ctrl + Alt + Down"}
            ListElement{name:"mini/完整模式";hotkey:"Ctrl + M";global_hotkey:"Ctrl + Alt + M"}
            ListElement{name:"喜欢歌曲";hotkey:"Ctrl + L";global_hotkey:"Ctrl + Alt + L"}
            ListElement{name:"打开/关闭歌词";hotkey:"Ctrl + D";global_hotkey:"Ctrl + Alt + D"}
            ListElement{name:"翻译当前歌词";hotkey:"Ctrl + T";global_hotkey:""}
        }
        Repeater{
            model:hotkeyModel
            Row{
                Layout.fillWidth: true
                Layout.preferredHeight: 30
                spacing: 50
                Text{
                    anchors.verticalCenter: parent.verticalCenter
                    font.pointSize: 11
                    font.family: "microsoft yahei"
                    height: contentHeight
                    width: 120
                    color: "white"
                    text: name
                }
                MyTextField{
                    anchors.verticalCenter: parent.verticalCenter
                    height: 40
                    width: 225
                    text: hotkey
                    placeholderText: ""
                    Keys.onPressed: {
                        if(!focus){
                            return
                        }
                        var str = ""
                        if(event.modifiers & Qt.ControlModifier){
                            str+="Ctrl + "
                        }else if(event.modifiers & Qt.ShiftModifier){
                            str+="Shift + "
                        }else if(event.modifiers & Qt.AltModifier){
                            str+="Alt + "
                        }
                        str+=String.fromCharCode(event.key).toUpperCase()
                        hotkey=str
                    }
                }
                MyTextField{
                    anchors.verticalCenter: parent.verticalCenter
                    height: 40
                    width: 225
                    placeholderText: ""
                    text: global_hotkey
                    visible: index!=hotkeyModel.count-1
                    Keys.onPressed: {
                        if(!focus){
                            return
                        }
                        var str = ""
                        if(event.modifiers & Qt.ControlModifier){
                            str+="Ctrl + "
                        }else if(event.modifiers & Qt.ShiftModifier){
                            str+="Shift + "
                        }else if(event.modifiers & Qt.AltModifier){
                            str+="Alt + "
                        }
                        str+=String.fromCharCode(event.key).toUpperCase()
                        hotkey=str
                    }
                }
            }
        }
        MyCheckBox{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            name:"启用全局快捷键<font color='gray'>(某易云音乐在后台时也能影响)</font>"
            textSize: 16
            textFormat: 3
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 50
            MyCheckBox{
                width: 440
                height: 30
                name:"使用系统媒体快捷键<font color='gray'>(播放/暂停、上一首、下一首、停止)</font>"
                textSize: 16
                textFormat: 3
            }
            MyButton{
                height: 35
                width: 100
                name: "恢复默认"
            }
        }
    }
}
