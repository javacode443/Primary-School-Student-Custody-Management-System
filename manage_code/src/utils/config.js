const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/cl20305183/client/h5/index.html'
        }
    },
    getProjectName(){
        return {
            projectName: "Java-横塘小学学生托管管理系统的设计与实现"
        } 
    }
}
export default config
