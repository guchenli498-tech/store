<!--
 * @Description: 
 * @Author: Rabbiter
 * @Date: 2023-03-26 15:27:05
-->
<template>
<div class="wrapper" >
 <div class="login-box">
   <div style="flex: 1; display: flex;justify-content: center; background-color: rgba(255,255,255,1)">

     <div>
       <div>
         <div style="font-size: 30px;text-align: center; margin-top: 40px;margin-bottom: 40px;color: #090909" >网 上 购 物 商 城</div>
       </div>
       <el-form style="width: 100%">
         <el-form-item >
           <el-input v-model.trim="user.username" aria-required="true" style="width: 350px"  placeholder="请输入用户名"></el-input>
         </el-form-item>
         <el-form-item >
           <el-input v-model.trim="user.password" show-password aria-required="true" style="width: 350px"  placeholder="请输入密码"></el-input>
         </el-form-item>
         <el-form-item style="text-align: center;margin-top: 60px">
           <el-button  @click="onSubmit" style="width: 170px;background-color: #007fff;color: #FFF">登录</el-button>
           <el-button  @click="$router.push('/register')" style="width: 170px;background-color: #7cd43d;color: #FFF">注册</el-button>
         </el-form-item>
       </el-form>
     </div>
   </div>




 </div>
</div>
</template>

<script>
import md5 from 'js-md5'

export default {
  name: "Login",
  data(){
    return {
      to: '/',//登陆成功跳转的页面
      user: {},
    }
  },
  created() {
      this.to = this.$route.query.to ? this.$route.query.to : "/"
    },
  methods: {
    onSubmit() {
      if(this.user.username==='' || this.user.password===''){
        this.$message.error("账号或密码不能为空")
        return false;
      }
      let form = {}
      Object.assign(form, this.user);
      form.password = md5(this.user.password);
      this.request.post("/login",form).then(res=>{
        if(res.code==='200'){
          this.$message.success({message: "登陆成功",showClose: true})
          this.$router.push(this.to)
          localStorage.setItem("user",JSON.stringify(res.data))
        }else{
          this.$message.error(res.msg)
        }
      })
    }
  }
}
</script>
<style scoped>
.wrapper {
  height: 100vh;
  background-image: url("../resource/img/bg2.jpg") ;
  background-size:100% 100%;
  /*background-size:cover;*/
  overflow: auto;
  overflow: hidden;
}
.login-box {
  display: flex;
  margin: 220px auto;
  /*padding: 40px;*/
  width: 25%;
  height: 45%;
  background-color: rgba(255,255,255,1);
  border-radius: 10px;

}
.title {
  /*text-align: center;*/
  /*margin: 30px auto;*/
  /*font-size: 25px;*/
}
</style>