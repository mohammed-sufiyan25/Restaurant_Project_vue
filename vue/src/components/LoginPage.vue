<template>
    <img class="logo" src="../assets/logo.png">
    <h1>Login</h1>
    <div class="login">
        <input type="text" name="email" v-model="email" placeholder="Enter Email">
        <input type="password" name="password" v-model="password" placeholder="Enter Password">
        <button v-on:click="login()">Login</button>
        <p>
            <router-link to="/sign-up">Sign-Up</router-link>
        </p>
    </div>
</template>

<script>
import axios from 'axios';
import Swal from 'sweetalert2'

export default {
    name: 'LoginPage',
    data() {
        return {
            email: '',
            password: ''
        }
    },
    methods: {
        async login(){
            let result = await axios.post('http://127.0.0.1:62164/users.login',{
                email: this.email,
                password: this.password
            });
            
            if(result.status == 200 && result.data.length){
                Swal.fire({
                    text: "Login Successfully",
                    icon: "success",
                    confirmButtonText: "Ok, got it!"
                }).then(() => {
                    let localData = {
                        email: this.email,
                        name: result.data[0].name
                    }
                    localStorage.setItem('oUser', JSON.stringify(localData));
                    this.$router.push({name:'HomePage'});
                })
            }else{
                Swal.fire({
                    text: "Incorrect User name and Password",
                    icon: "warning",
                    confirmButtonText: "Ok, got it!"
                })
            }
        }
    },
    mounted(){
        let userCheck = localStorage.getItem('oUser');
        if(userCheck){
            this.$router.push({name:'HomePage'});
        }else{
            this.$router.push({name:'LoginPage'});
        }
    }
}
</script>