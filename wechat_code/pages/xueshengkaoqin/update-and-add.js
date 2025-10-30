// pages/edit/edit.js
const {
detail,
option,
update,
add,
list,
follow,
faceMatch,
session,
rubbish,
baiduIdentify
} = require("../../api/index.js")

const des = require('../../utils/des.js')
const utils = require("../../utils/index.js")

Page({

/**
* 页面的初始数据
*/
data: {
    imgIcon: "../../static/upload.png",
editStatus: false,
baseURL:'',
sessionReadArr:[],

detailList: null,
id: "",
cross:"",
ruleForm:{},
userid:getApp().globalData.userInfo.id,
userInfo:getApp().globalData.userInfo,
ro:{
},

    xuehaoIndex: null,
    xuehaoList: [],
xueshengxingming:"",
xingbie:"",
banji:"",
    jiazhangzhanghaoIndex: null,
    jiazhangzhanghaoList: [],
jiazhangxingming:"",
riqi:"请选择日期",
kaoqinzhuangtai: '正常',
},


/**
* 生命周期函数--监听页面加载
*/
async onLoad(options) {
let userid
if (options.id) {
this.setData({
editStatus: true
})


}
if(!this.data.userid){
let nowTable = wx.getStorageSync("nowTable");
const res = await session(nowTable)
getApp().globalData.userInfo=res?.data
userid = res?.data.id
}
let baseURL =wx.getStorageSync('baseURL') + '/'
const id = getApp().globalData.detailId
this.setData({
userid,
refid:id,
baseURL
})
//人脸识别
const xuehaores = await option('xuesheng/xuehao')
    xuehaores.data.unshift('请选择学号')
this.setData({
    xuehaoList: xuehaores.data
})
const jiazhangzhanghaores = await option('jiazhang/jiazhangzhanghao')
    jiazhangzhanghaores.data.unshift('请选择家长账号')
this.setData({
    jiazhangzhanghaoList: jiazhangzhanghaores.data
})
this.setData({
    kaoqinzhuangtaiList:  "正常,缺勤".split(',')
})



let  ro=this.data.ro
if(options?.cross){
var obj = wx.getStorageSync('crossObj');

for (var o in obj){

if(o=='xuehao'){
            this.setData({
                            xuehao: obj[o],
        })
        ro.xuehao = true;
    continue;
}else{
    }


if(o=='xueshengxingming'){
            this.setData({
                            xueshengxingming: obj[o],
        })
        ro.xueshengxingming = true;
    continue;
}else{
    }


if(o=='xingbie'){
            this.setData({
                            xingbie: obj[o],
        })
        ro.xingbie = true;
    continue;
}else{
    }


if(o=='banji'){
            this.setData({
                            banji: obj[o],
        })
        ro.banji = true;
    continue;
}else{
    }


if(o=='jiazhangzhanghao'){
            this.setData({
                            jiazhangzhanghao: obj[o],
        })
        ro.jiazhangzhanghao = true;
    continue;
}else{
    }


if(o=='jiazhangxingming'){
            this.setData({
                            jiazhangxingming: obj[o],
        })
        ro.jiazhangxingming = true;
    continue;
}else{
    }


if(o=='riqi'){
            this.setData({
                            riqi: obj[o],
        })
        ro.riqi = true;
    continue;
}else{
    }


if(o=='kaoqinzhuangtai'){
            this.setData({
                            kaoqinzhuangtai: obj[o],
        })
        ro.kaoqinzhuangtai = true;
    continue;
}else{
    }

}
let  statusColumnName=wx.getStorageSync('statusColumnName');
statusColumnName=statusColumnName.replace('[',"").replace(']',"");
this.setData({
ro,
cross:options?.cross,
statusColumnName
})
}

if(id){
// 如果上一级页面传递了id，获取改id数据信息
const   data=getApp().globalData.detailList
    xuehaores.data.map((item, index) => {
    if (item == data.xuehao) {
        this.setData({
                xuehaoIndex: index,
                xuehao: item
        })
                                                        this.getfollow("xuesheng","xuehao",item,"xueshengxingming")
                                                this.getfollow("xuesheng","xuehao",item,"xingbie")
                                                this.getfollow("xuesheng","xuehao",item,"banji")
                                                                    this.getfollow("xuesheng","xuehao",item,"jiazhangxingming")
                                                                }else if (this.data.xuehaoList.length == 1) {
        this.setData({
                xuehaoIndex: 0,
                xuehao: v
        })
    }
})


    jiazhangzhanghaores.data.map((item, index) => {
    if (item == data.jiazhangzhanghao) {
        this.setData({
                jiazhangzhanghaoIndex: index,
                jiazhangzhanghao: item
        })
                                                        this.getfollow("jiazhang","jiazhangzhanghao",item,"xueshengxingming")
                                                this.getfollow("jiazhang","jiazhangzhanghao",item,"xingbie")
                                                this.getfollow("jiazhang","jiazhangzhanghao",item,"banji")
                                                                    this.getfollow("jiazhang","jiazhangzhanghao",item,"jiazhangxingming")
                                                                }else if (this.data.jiazhangzhanghaoList.length == 1) {
        this.setData({
                jiazhangzhanghaoIndex: 0,
                jiazhangzhanghao: v
        })
    }
})


const  def_8=  "正常"  ;
this.data.kaoqinzhuangtaiList.map((v, index) => {
    if (v == data.kaoqinzhuangtai|| (v == def_8 && def_8 !=null)) {
        this.setData({
                kaoqinzhuangtaiIndex: index,
                kaoqinzhuangtai: v
        })
    }else if (this.data.kaoqinzhuangtaiList.length == 1) {
        this.setData({
                kaoqinzhuangtaiIndex: 0,
                kaoqinzhuangtai: v,
                kaoqinzhuangtaiList:[def_8]
        })
    }
})




const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
let  objtemp= {
detailList,
        xuehao: data.xuehao,
        jiazhangzhanghao: data.jiazhangzhanghao,
        riqi: data.riqi,
}
this.setData(objtemp);

//ss读取
let c = this.data
this.setData({
});

}else {
this.setData({
})
}



// ss读取
let sessionReadArr=[]

this.setData({
cross:options?.cross,
ro,
id,
sessionReadArr

})



},

getUUID () {
return new Date().getTime();
},
onUnload: function () {
console.log('页面被卸载，执行销毁操作');
},
onShow() {








},













async getfollow(refTable, refColumn, refColumnValue, suiColumnName) {
const {
    data
} = await follow(`${refTable}/${refColumn}`, refColumnValue)
let tempObj = {};
tempObj[suiColumnName] = data[suiColumnName];
this.setData(tempObj);
},

async xuehaoChange(e) {
const selectedIndex = e.detail.value;
let  xuehao=this.data.xuehaoList[selectedIndex]
this.setData({
    xuehaoIndex: selectedIndex,
    xuehao
});
const {
data
} = await follow('xuesheng/xuehao', xuehao)
    if(data.xueshengxingming){
        this.setData({
                xueshengxingming:data.xueshengxingming
        })
    }
    if(data.xingbie){
        this.setData({
                xingbie:data.xingbie
        })
    }
    if(data.banji){
        this.setData({
                banji:data.banji
        })
    }
    if(data.jiazhangxingming){
        this.setData({
                jiazhangxingming:data.jiazhangxingming
        })
    }

},
































async getfollow(refTable, refColumn, refColumnValue, suiColumnName) {
const {
    data
} = await follow(`${refTable}/${refColumn}`, refColumnValue)
let tempObj = {};
tempObj[suiColumnName] = data[suiColumnName];
this.setData(tempObj);
},

async jiazhangzhanghaoChange(e) {
const selectedIndex = e.detail.value;
let  jiazhangzhanghao=this.data.jiazhangzhanghaoList[selectedIndex]
this.setData({
    jiazhangzhanghaoIndex: selectedIndex,
    jiazhangzhanghao
});
const {
data
} = await follow('jiazhang/jiazhangzhanghao', jiazhangzhanghao)
    if(data.xueshengxingming){
        this.setData({
                xueshengxingming:data.xueshengxingming
        })
    }
    if(data.xingbie){
        this.setData({
                xingbie:data.xingbie
        })
    }
    if(data.banji){
        this.setData({
                banji:data.banji
        })
    }
    if(data.jiazhangxingming){
        this.setData({
                jiazhangxingming:data.jiazhangxingming
        })
    }

},
















riqiChange(e) {
this.setData({
riqi: e.detail.value
})
},








async kaoqinzhuangtaiChange(e) {
const selectedIndex = e.detail.value;
let  kaoqinzhuangtai=this.data.kaoqinzhuangtaiList[selectedIndex]
this.setData({
    kaoqinzhuangtaiIndex: selectedIndex,
    kaoqinzhuangtai
});
},






async submit() {
let that = this
var query = wx.createSelectorQuery();







if(this.data.riqi?.includes("请选择") || this.data.riqi==""){
wx.showToast({
icon: "none",
title: `日期不能为空`,
})
return
}


const baseURL = wx.getStorageSync('baseURL') + "/"
const regex = new RegExp(baseURL, "g");
const obj={
xuehao: this.data. xuehao,
xueshengxingming: this.data. xueshengxingming,
xingbie: this.data. xingbie,
banji: this.data. banji,
jiazhangzhanghao: this.data. jiazhangzhanghao,
jiazhangxingming: this.data. jiazhangxingming,
riqi: this.data. riqi,
kaoqinzhuangtai: this.data. kaoqinzhuangtai,
}
const detailId= getApp().globalData.detailId
const tableName= `xueshengkaoqin`

//跨表计算判断
var obj2;
var  ruleForm=obj
obj2 = ruleForm
this.data.refid==""? ruleForm['refid']= getApp().globalData.detailId:""
ruleForm['userid']=getApp().globalData.userInfo.id
var userInfo=getApp().globalData.userInfo


const sessionReadArr=this.data.sessionReadArr
const phonePattern = /^\(?\d{3}\)?[-.\s]?\d{3}[-.\s]?\d{4}$/;
const mobilePattern = /^(?:\+?86)?1[3-9]\d{9}$/;
const emailPattern = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;
const idPattern = /^[1-9]\d{5}(18|19|20)\d{2}(0[1-9]|1[0-2])(0[1-9]|[1-2]\d|3[0-1])\d{3}[\dxX]$/;
const urlPattern = /^(http|https):\/\/[\w\-]+(\.[\w\-]+)+[/#?]?.*$/;






if(this.data.xuehaoList[this.data.xuehaoIndex]==undefined ){
wx.showToast({
icon: "none",
title: `学号不能为空`,
})
return
}




































if(this.data.jiazhangzhanghaoList[this.data.jiazhangzhanghaoIndex]==undefined ){
wx.showToast({
icon: "none",
title: `家长账号不能为空`,
})
return
}



























if(this.data.kaoqinzhuangtaiList[this.data.kaoqinzhuangtaiIndex]==undefined ){
wx.showToast({
icon: "none",
title: `考勤状态不能为空`,
})
return
}







//更新跨表属性
var crossuserid;
var crossrefid;
var crossoptnum;

if(this.data.cross) {
wx.setStorageSync('crossCleanType', true);
var statusColumnName = wx.getStorageSync('statusColumnName');
var statusColumnValue = wx.getStorageSync('statusColumnValue');
if (statusColumnName != '') {
obj2 = wx.getStorageSync('crossObj');
if (!statusColumnName.startsWith("[")) {
for (var o in obj2) {
if (statusColumnName.includes(o)){
    obj2[o] = statusColumnValue;
}

}
var table = wx.getStorageSync('crossTable');
await update(table, obj2)
} else {

crossuserid =getApp().globalData.userInfo.id
crossrefid =  this.data.id
crossoptnum = wx.getStorageSync('statusColumnName');
crossoptnum = crossoptnum.replace(/\[/, "").replace(/\]/, "");
}
}
}
this.data.cross ? (crossrefid = this.data.id, crossuserid =this.data.userid) : ""

if(crossrefid && crossuserid) {
ruleForm['crossuserid'] = this.data.userid
ruleForm['crossrefid'] =this.data.id

this.setData({
ruleForm
})
let params = {
page: 1,
limit: 10,
crossuserid: crossuserid,
crossrefid: crossrefid,
}
const tips = wx.getStorageSync('tips')
let corssRes = await list(`xueshengkaoqin`, params)
crossoptnum = wx.getStorageSync('statusColumnName');
crossoptnum = crossoptnum.match(/\d+/g);
if (corssRes.data.total >= parseInt(crossoptnum)) {
wx.showToast({
icon: "none",
title: tips,
})
wx.removeStorageSync('crossCleanType');
return ;
}
else {


//跨表计算









if (ruleForm.id ) {
await update(`xueshengkaoqin`, ruleForm)
}
else {
await add(`xueshengkaoqin`, ruleForm)
}
}


}
else {


//跨表计算
if (ruleForm.id || this.data.editStatus) {
this.data.editStatus?ruleForm['id']= getApp().globalData.detailId:""
await update(`xueshengkaoqin`, ruleForm)
}
else {
await add(`xueshengkaoqin`, ruleForm)
}
}
getApp().globalData.editorContent=''
wx.showToast({
title: '提交成功',
icon: "none"
})
const preId = getApp().globalData.detailId

if(table){
let res = await detail(table, preId)
if(res.code==0){
getApp().globalData.detailList = res.data
}

}



wx.navigateBack({
delta: 1,
complete: () => {
// 触发事件通知，传递需要更新的数据
const pages = getCurrentPages();
if (pages.length >= 1) {
const prePage = pages[pages.length - 1];
prePage.onLoad(); //
}
}
})













},

onHide() {

},

/**
* 生命周期函数--监听页面卸载
*/
onUnload() {

},


/**
* 页面相关事件处理函数--监听用户下拉动作
*/
onPullDownRefresh() {

},

/**
* 页面上拉触底事件的处理函数
*/
onReachBottom() {

},

/**
* 用户点击右上角分享
*/
onShareAppMessage() {

}
})