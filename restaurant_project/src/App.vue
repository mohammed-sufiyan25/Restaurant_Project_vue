<template>
  <router-view></router-view>
</template>

<script>
// import signUp from './components/SingUp.vue'
export default {
  name: 'App',
  /* components:{
    signUp
  } */
}
</script>

<style>
#app {
  font-family: Avenir, Helvetica, Arial, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  text-align: center;
  color: #2c3e50;
}

body{
  margin: 0;
  padding: 0;
}

.logo {
    width: 100px;
}

.register input, .login input, .add input {
    display: block;
    margin-left: auto;
    margin-right: auto;
    margin-bottom: 30px;
    width: 300px;
    height: 40px;
    padding-left: 20px;
    border: 1px solid skyblue;
}

.register button, .login button, .add button {
    width: 320px;
    height: 40px;
    color: white;
    background-color: skyblue;
    border: 1px solid skyblue;
    cursor: pointer;
}
</style>
