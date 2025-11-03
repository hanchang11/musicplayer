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
        text: "播放"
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
        Repeater{
            model:[
                "程序启动时自动播放",
                "首次进入播客页时自动播放<font color='gray'>(不播歌时)</font>",
                "程序启动时记住上一次播放进度",
                "开启音乐淡入淡出",
                "平衡不同音频内容之间的音量大小"
            ]
            MyCheckBox{
                Layout.fillWidth: true
                Layout.preferredHeight: 30
                height: 30
                name:modelData
                textSize: 18
                textFormat: index==1 ? 3:0
            }
        }
        Column{
            Layout.fillWidth: true
            Layout.preferredHeight: 70
            spacing: 10
            Text{
                text: "输出设备"
                font.pointSize: 11
                font.family: "微软雅黑"
                font.bold: true
                height: contentHeight
                width: contentWidth
                color: "white"
            }
            MyComboBox{
                height: 35
                width: 400
                model:[
                    "DirectSound:主声音驱动程序",
                    "DirectSound:耳机(ROSE Ceramics X)",
                    "DireSound:扬声器(2-Realtek(R) Audio)",
                    "DireSound:Q2790(NVIDIA High Definition Audio)",
                    "WaveOut:Microsoft 声音映射器",
                    "WaveOut:耳机(ROSE Ceramics X)",
                    "WaveOut:扬声器(2-Realtek(R) Audio)",
                    "WaveOut:Q2790(NVIDIA High Definition Audio)",
                    "Wasapi:默认输出设备",
                    "Wasapi:耳机(ROSE Ceramics X)",
                    "Wasapi:扬声器(2-Realtek(R) Audio)",
                    "Wasapi:Q2790(NVIDIA High Definition Audio)"
                ]
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 30
            Text{
                text: "系统音量"
                font.pointSize: 11
                font.family: "微软雅黑"
                font.bold: true
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
            }
            Text{
                text: "<b>35%</b> <font size='2'>(低于30%可能影响收听体验)</font>"
                font.pointSize: 11
                font.family: "微软雅黑"
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 30
            Text{
                text: "系统空间音效"
                font.pointSize: 11
                font.family: "微软雅黑"
                font.bold: true
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
            }
            Text{
                text: "已关闭 (推荐保持关闭)"
                font.pointSize: 10
                font.family: "微软雅黑"
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
            }
            Text{
                text: "了解系统空间音效>"
                font.pointSize: 10
                font.family: "微软雅黑"
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "#3978DD"
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        cursorShape=Qt.PointingHandCursor
                    }
                    onExited: {
                        cursorShape=Qt.ArrowCursor
                    }
                }
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 30
            Text{
                text: "系统音频增强"
                font.pointSize: 11
                font.family: "微软雅黑"
                font.bold: true
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
            }
            MyRadioButton{
                anchors.verticalCenter: parent.verticalCenter
                height: 20
                width: 210
                text: "开启 (可能影响声音效果)"
                checked: true
            }
            MyRadioButton{
                anchors.verticalCenter: parent.verticalCenter
                height: 20
                width: 70
                text: "关闭"
            }
            Text{
                text: "了解系统音频增强>"
                font.pointSize: 10
                font.family: "微软雅黑"
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "#3978DD"
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        cursorShape=Qt.PointingHandCursor
                    }
                    onExited: {
                        cursorShape=Qt.ArrowCursor
                    }
                }
            }
        }
        Row{
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 30
            Text{
                text: "音乐黑名单"
                font.pointSize: 11
                font.family: "微软雅黑"
                font.bold: true
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
            }
            Text{
                text: "音乐人/单曲/风格黑名单"
                font.pointSize: 10
                font.family: "微软雅黑"
                height: contentHeight
                width: contentWidth
                anchors.verticalCenter: parent.verticalCenter
                color: "white"
            }
            MyButton{
                id:lookBtn
                height: 35
                width: 80
                anchors.verticalCenter: parent.verticalCenter
                name:"查看"
            }
        }
        Column{
            Layout.fillWidth: true
            Layout.preferredHeight: 90
            spacing: 10
            Text{
                text: "播放列表"
                font.pointSize: 11
                font.family: "微软雅黑"
                font.bold: true
                height: contentHeight
                width: contentWidth
                color: "white"
            }
            MyRadioButton{
                height: 20
                width: 400
                text: "双击播放单曲时，用当前单曲所在的播放列表替换播放列表"
                checked: true
                textSize: 14
            }
            MyRadioButton{
                height: 20
                width: 400
                text: "双击播放单曲时，仅把当前单曲加入到播放列表"
                textSize: 14
            }
        }
        Column{
            Layout.fillWidth: true
            Layout.preferredHeight: 70
            spacing: 10
            Text{
                text: "最后播放记录"
                font.pointSize: 11
                font.family: "微软雅黑"
                font.bold: true
                height: contentHeight
                width: contentWidth
                color: "white"
            }
            MyCheckBox{
                height: 24
                width: 400
                name: "开启后，同步当前账号在各设备的最近播放记录"
                select: true
                textSize: 18
            }
        }
    }
}
