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

    banjiList:"${column.customize}".split(','),
    banjiIndex:null,
    jiaoshigonghaoIndex: null,
    jiaoshigonghaoList: [],
jiaoshixingming:"",
    pingjiadengjiList:"优秀,良好,一般".split(','),
    pingjiadengjiIndex:null,
jiazhangzhanghao:"",
jiazhangxingming:"",
pingjiaxiangqing:"",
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
const banjires = await option('banjixinxi/banji')
    banjires.data.unshift('请选择班级')
this.setData({
    banjiList: banjires.data
})
const jiaoshigonghaores = await option('jiaoshi/jiaoshigonghao')
    jiaoshigonghaores.data.unshift('请选择教师工号')
this.setData({
    jiaoshigonghaoList: jiaoshigonghaores.data
})
this.setData({
    pingjiadengjiList:  "优秀,良好,一般".split(',')
})



let  ro=this.data.ro
if(options?.cross){
var obj = wx.getStorageSync('crossObj');

for (var o in obj){

if(o=='banji'){
            this.setData({
                            banji: obj[o],
        })
        ro.banji = true;
    continue;
}else{
    }


if(o=='jiaoshigonghao'){
            this.setData({
                            jiaoshigonghao: obj[o],
        })
        ro.jiaoshigonghao = true;
    continue;
}else{
    }


if(o=='jiaoshixingming'){
            this.setData({
                            jiaoshixingming: obj[o],
        })
        ro.jiaoshixingming = true;
    continue;
}else{
    }


if(o=='pingjiadengji'){
            this.setData({
                            pingjiadengji: obj[o],
        })
        ro.pingjiadengji = true;
    continue;
}else{
    }


if(o=='pingjiaxiangqing'){
            this.setData({
                            pingjiaxiangqing: obj[o],
        })
        ro.pingjiaxiangqing = true;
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
    banjires.data.map((item, index) => {
    if (item == data.banji) {
        this.setData({
                banjiIndex: index,
                banji: item
        })
                                                                            this.getfollow("banjixinxi","banji",item,"jiaoshixingming")
                                                                                                        }else if (this.data.banjiList.length == 1) {
        this.setData({
                banjiIndex: 0,
                banji: v
        })
    }
})


    jiaoshigonghaores.data.map((item, index) => {
    if (item == data.jiaoshigonghao) {
        this.setData({
                jiaoshigonghaoIndex: index,
                jiaoshigonghao: item
        })
                                                                            this.getfollow("jiaoshi","jiaoshigonghao",item,"jiaoshixingming")
                                                                                                        }else if (this.data.jiaoshigonghaoList.length == 1) {
        this.setData({
                jiaoshigonghaoIndex: 0,
                jiaoshigonghao: v
        })
    }
})


const  def_4= null  ;
this.data.pingjiadengjiList.map((v, index) => {
    if (v == data.pingjiadengji|| (v == def_4 && def_4 !=null)) {
        this.setData({
                pingjiadengjiIndex: index,
                pingjiadengji: v
        })
    }else if (this.data.pingjiadengjiList.length == 1) {
        this.setData({
                pingjiadengjiIndex: 0,
                pingjiadengji: v,
                pingjiadengjiList:[def_4]
        })
    }
})




const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
let  objtemp= {
detailList,
        jiaoshigonghao: data.jiaoshigonghao,
        pingjiaxiangqing: data.pingjiaxiangqing,
        jiazhangzhanghao: data.jiazhangzhanghao,
        jiazhangxingming: data.jiazhangxingming,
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
let jiazhangzhanghao= getApp().globalData.userInfo.jiazhangzhanghao
ro.jiazhangzhanghao=true
this.setData({
        jiazhangzhanghao,
})
sessionReadArr.push('jiazhangzhanghao')
let jiazhangxingming= getApp().globalData.userInfo.jiazhangxingming
ro.jiazhangxingming=true
this.setData({
        jiazhangxingming,
})
sessionReadArr.push('jiazhangxingming')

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













async banjiChange(e) {
const selectedIndex = e.detail.value;
let  banji=this.data.banjiList[selectedIndex]
this.setData({
    banjiIndex: selectedIndex,
    banji
});
},








async getfollow(refTable, refColumn, refColumnValue, suiColumnName) {
const {
    data
} = await follow(`${refTable}/${refColumn}`, refColumnValue)
let tempObj = {};
tempObj[suiColumnName] = data[suiColumnName];
this.setData(tempObj);
},

async jiaoshigonghaoChange(e) {
const selectedIndex = e.detail.value;
let  jiaoshigonghao=this.data.jiaoshigonghaoList[selectedIndex]
this.setData({
    jiaoshigonghaoIndex: selectedIndex,
    jiaoshigonghao
});
const {
data
} = await follow('jiaoshi/jiaoshigonghao', jiaoshigonghao)
    if(data.jiaoshixingming){
        this.setData({
                jiaoshixingming:data.jiaoshixingming
        })
    }

},
















async pingjiadengjiChange(e) {
const selectedIndex = e.detail.value;
let  pingjiadengji=this.data.pingjiadengjiList[selectedIndex]
this.setData({
    pingjiadengjiIndex: selectedIndex,
    pingjiadengji
});
},








pingjiaxiangqingInput(e) {
this.setData({
    pingjiaxiangqing: e.detail.value // 每次输入变化时更新文本框的值
});
},























async submit() {
let that = this
var query = wx.createSelectorQuery();
// 在 Page 中的某个方法中调用

query.select('#pingjiaxiangqing').boundingClientRect();
query.exec(function (res) {
//res就是 所有标签为v1的元素的信息 的数组
that.setData({
    pingjiaxiangqing: res[0].dataset.info
})
})








const baseURL = wx.getStorageSync('baseURL') + "/"
const regex = new RegExp(baseURL, "g");
const obj={
banji: this.data. banji,
jiaoshigonghao: this.data. jiaoshigonghao,
jiaoshixingming: this.data. jiaoshixingming,
pingjiadengji: this.data. pingjiadengji,
jiazhangzhanghao: this.data. jiazhangzhanghao,
jiazhangxingming: this.data. jiazhangxingming,
pingjiaxiangqing:this.data. pingjiaxiangqing,
}
const detailId= getApp().globalData.detailId
const tableName= `jiaoshipingjia`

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






if(this.data.banjiList[this.data.banjiIndex]==undefined ){
wx.showToast({
icon: "none",
title: `班级不能为空`,
})
return
}









if(this.data.jiaoshigonghaoList[this.data.jiaoshigonghaoIndex]==undefined ){
wx.showToast({
icon: "none",
title: `教师工号不能为空`,
})
return
}


















if(this.data.pingjiadengjiList[this.data.pingjiadengjiIndex]==undefined ){
wx.showToast({
icon: "none",
title: `评价等级不能为空`,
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
let corssRes = await list(`jiaoshipingjia`, params)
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
await update(`jiaoshipingjia`, ruleForm)
}
else {
await add(`jiaoshipingjia`, ruleForm)
}
}


}
else {


//跨表计算
if (ruleForm.id || this.data.editStatus) {
this.data.editStatus?ruleForm['id']= getApp().globalData.detailId:""
await update(`jiaoshipingjia`, ruleForm)
}
else {
await add(`jiaoshipingjia`, ruleForm)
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