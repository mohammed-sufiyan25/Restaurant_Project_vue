<template>
    <div class="nav">
        <router-link to="/" exact>Home</router-link>
        <router-link to="/RestroList">RestroList</router-link>
        <router-link to="/AddRestro">Add Restaurant</router-link>
        <a v-on:click="logout()" href="#">Logout</a>
    </div>
</template>

<script>
import Swal from 'sweetalert2'
export default {
    name: 'HeaderPage',
    methods: {
        logout(){
            Swal.fire({
                title: "Are you sure?",
                text: "You will be logged out of your account.",
                icon: "warning",
                showCancelButton: true,
                confirmButtonText: "Yes, logout",
                cancelButtonText: "Cancel"
            }).then((result) => {
                if (result.isConfirmed) {
                    Swal.fire({
                        title: "Logged out",
                        text: "You have been successfully logged out.",
                        icon: "success",
                        confirmButtonText: "OK"
                    }).then(() => {
                        localStorage.removeItem("oUser");
                        this.$router.push({name:'LoginPage'});
                    });
                }
            });
        }
    }
}
</script>

<style>
.nav{
    background-color: #333;
    overflow: hidden;
}

.nav a{
    color: #f2f2f2;
    float: left;
    text-align: center;
    padding: 16px 14px;
    text-decoration: none;
    font-size: 16px;
    margin-right: 4px;
}

.nav a:hover{
    background-color: #ddd;
    color: #222;
}

.nav .router-link-active {
    background-color: #ddd;
    color: #222;
}
</style>