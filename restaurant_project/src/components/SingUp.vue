<template>
<img class="logo" src="../assets/logo.png">
<h1>Sign Up</h1>
<div class="register">
    <input type="text" name="name" v-model="name" placeholder="Enter Name">
    <input type="text" name="email" v-model="email" placeholder="Enter Email">
    <input type="password" name="password" v-model="password" placeholder="Enter Password">
    <button v-on:click="signUp()">Sign Up</button>
    <p>
        <router-link to="/login">Login</router-link>
    </p>
</div>
</template>

<script>
import axios from 'axios';
export default {
    name: 'SignUp',
    data(){
        return {
            name: '',
            email: '',
            password: ''
        }
    },
    methods: {
        async signUp(){
            let result = await axios.post('http://localhost:3000/users',{
                name: this.name,
                email: this.email,
                password: this.password
            })
            console.log('result==>', result);

            if(result.status == 201){
                localStorage.setItem('user_info', JSON.stringify(result.data));
                this.$router.push({name:'HomePage'});
            }
        }
    },
    mounted(){
        let user = localStorage.getItem('user_info');
        if(user){
            this.$router.push({name:'HomePage'});
        }
    }
}
</script>

<style>

</style>
