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
import Swal from 'sweetalert2'
export default{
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
            let result = await axios.post('http://127.0.0.1:62164/users.signUp',{
                name: this.name,
                email: this.email,
                password: this.password
            });

            if(result.status == 200){
                Swal.fire({
                    title: 'Success!',
                    text: 'Data saved successfully.',
                    icon: 'success'
                }).then(() => {
                    this.name = '';
                    this.email = '';
                    this.password = '';
                    
                    this.$router.push({name:'LoginPage'});
                });
            }
        }
    },
    mounted(){
        let userCheck = localStorage.getItem('oUser');
        if(userCheck){
            this.$router.push({name:'HomePage'});
        }else{
            this.$router.push({name:'signUp'});
        } 
    }
}
</script>