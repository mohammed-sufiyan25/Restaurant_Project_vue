<template>
    <HeaderPage/>
    <h1>Home Page <!-- {{ name }} --></h1>
    <table border="1" class="table">
        <tr class="fw-bold">
            <!-- <td>ID</td> -->
            <td>Name</td>
            <td>Address</td>
            <td>Contact</td>
            <td>Actions</td>
        </tr>
        <tr v-for="item in restaurants" :key="item.id">
            <!-- <td>{{ item.id }}</td> -->
            <td>{{ item.name }}</td>
            <td>{{ item.address }}</td>
            <td>{{ item.contact }}</td>
            <td>
                <router-link :to="'/update/'+item.id">Update</router-link>
                <button type="button" v-on:click="deleteRetaurant(item.id)">Delete</button>
            </td>
        </tr>
    </table>
</template>

<script>
import axios from 'axios';
import HeaderPage from './HeaderPage.vue';
import Swal from 'sweetalert2'

export default{
    name: 'HomePage',
    components: {
        HeaderPage,
    },
    data() {
        return {
            name: '',
            restaurants: []
        }
    },
    methods: {
        deleteRetaurant(id){
            Swal.fire({
                title: "Are you sure?",
                text: "You won't be able to revert this!",
                icon: "warning",
                showCancelButton: true,
                confirmButtonColor: "#3085d6",
                cancelButtonColor: "#d33",
                confirmButtonText: "Yes, delete it!"
                }).then(async(result) => {
                if (result.isConfirmed) {
                    let delResData = await axios.post('http://127.0.0.1:62164/users.delRestrodata',{
                        id: id
                    });
                    console.log(delResData);
                    Swal.fire({
                        title: "Deleted!",
                        text: "Your file has been deleted.",
                        icon: "success"
                    }).then(() => {
                        this.loadData();
                    })
                }
            });
        },

        async loadData(){
            let result = await axios.get('http://127.0.0.1:62164/users.getUsers');
            this.restaurants = result.data;

            let userCheck = localStorage.getItem('oUser');
            /* this.name = JSON.parse(userCheck).name; */
            if(userCheck){
                this.$router.push({name:'HomePage'});
            }else{
                this.$router.push({name:'LoginPage'});
            } 
        }
    },
    mounted() {
        this.loadData();
    }
}
</script>

<style>
td{
    width: 160px;
    height: 40px;
}
</style>