import QtQuick 2.15
import QtGraphicalEffects 1.15
import "../../basic"
Item{
    Row{
        spacing: 15
        anchors.verticalCenter: parent.verticalCenter
        //用户头像
        Rectangle{
            id:userRect
            height: 30
            width: height
            radius: height/2
            anchors.verticalCenter: parent.verticalCenter
            color: "#2d2d37"
            Image{
                scale: 0.8
                mipmap: true
                anchors.fill: parent
                source: "../../imgs/user.png"
            }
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
        //用户名
        Text{
            id:userNameText
            text: "未登录"
            font.family: "microsoft yahei"
            font.pointSize: 11
            anchors.verticalCenter: userRect.verticalCenter
            width: 60
            height: contentHeight
            color: "#777777"
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    userNameText.color="white"
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    userNameText.color="#777777"
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {
                    Basic.openLoginPop()
                }
            }
        }
        //vip标识
        Item{
            id:vipLogoItem
            anchors.verticalCenter: userNameText.verticalCenter
            height: userNameText.height
            width: 70
            Rectangle{
                width: parent.width
                height: 14
                color: "#808080"
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                radius: height/2
                Rectangle{
                    id:vipRect
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    color: "white"
                    border.width: 1
                    border.color: "gray"
                    height: parent.height*1.5
                    width: height
                    radius: height/2
                }
                Text{
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.leftMargin: vipRect.width
                    text: "VIP开通"
                    color: "white"
                    font.family: "microsoft yahei"
                    font.pointSize: 6
                }
            }
        }
        //用户下拉菜单
        Image{
            id:userMenuImg
            source: "../../imgs/loaddown.png"
            anchors.verticalCenter: parent.verticalCenter
            width: 18
            height: width
            layer.enabled: false
            layer.effect: ColorOverlay{
                color: "white"
                source: userMenuImg
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    userMenuImg.layer.enabled=true
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    userMenuImg.layer.enabled=false
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {

                }
            }
        }
        //邮件
        Image{
            id:emailImg
            source: "../../imgs/email.png"
            anchors.verticalCenter: parent.verticalCenter
            width: 24
            height: width
            layer.enabled: false
            layer.effect: ColorOverlay{
                color: "white"
                source: emailImg
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    emailImg.layer.enabled=true
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    emailImg.layer.enabled=false
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {

                }
            }
        }
        //设置
        Image{
            id:configImg
            source: "../../imgs/icon_config.png"
            anchors.verticalCenter: parent.verticalCenter
            width: 26
            height: width
            layer.enabled: false
            layer.effect: ColorOverlay{
                color: "white"
                source: configImg
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    configImg.layer.enabled=true
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    configImg.layer.enabled=false
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {
                    pageStackView.push("qrc:/rightPage/stackPages/Settings.qml")
                    Basic.backStack.push(()=>{pageStackView.pop()})
                }
            }
        }
        Image{
            id:themeImg
            source: "../../imgs/theme.png"
            anchors.verticalCenter: parent.verticalCenter
            width: 18
            height: width
            layer.enabled: false
            layer.effect: ColorOverlay{
                color: "white"
                source: themeImg
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    themeImg.layer.enabled=true
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    themeImg.layer.enabled=false
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {

                }
            }
        }
        Rectangle{
            anchors.verticalCenter: parent.verticalCenter
            width: 1
            height: parent.height*0.7
            color: "#4a4a4a"
        }
    }
}
