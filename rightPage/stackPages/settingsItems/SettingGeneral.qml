import QtQuick 2.15
import QtQuick.Layouts 1.15
import "../../../commonUI"

Item{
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
        text: "常规"
        font.pointSize: 12
        font.family: "microsoft yahei"
        font.bold: true
        color: "white"
    }
    Text{
        id:fontSelectText
        anchors.left: parent.left
        anchors.leftMargin: 150
        anchors.verticalCenter: generalText.verticalCenter
        textFormat: Text.RichText
        text: "<b>字体选择</b><font color='gray'>(如果字体显示不清晰，请在控制面板-字体设置中启动系统Clear Type设置)</font>"
        font.pointSize: 12
        font.family: "微软雅黑"
        color: "white"
    }
    MyComboBox{
        id:fontBox
        anchors.left: fontSelectText.left
        anchors.top: fontSelectText.bottom
        anchors.topMargin: 10
        height: 35
        width: 160
    }
    ColumnLayout{
        anchors.left: fontBox.left
        anchors.top: fontBox.bottom
        height: 270
        anchors.topMargin:20
        spacing: 30
        Repeater{
            model:[
                "开机自动运行",
                "将某易云音乐设为默认播放器",
                "开启GPU加速<font color='gray'>(若软件黑屏，请关闭GPU加速尝试解决)</font>",
                "禁用动画效果<font color='gray'>(减少部分资源占用)</font>",
                "禁用系统缩放比例<font color='gray'>(减少部分资源占用)</font>"
            ]
            delegate:MyCheckBox{
                Layout.fillWidth: true
                Layout.preferredHeight: 30
                name:modelData
                textFormat: 3
                textSize: 18
                select: index==1 || index==2
            }
        }
    }
}
