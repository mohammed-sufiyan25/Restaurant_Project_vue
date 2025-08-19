<template>
    <HeaderPage/>
    <h1>Home Page {{ name }}</h1>
    <table border="1">
        <tr>
            <td>ID</td>
            <td>Name</td>
            <td>Address</td>
            <td>Contact</td>
            <td>Actions</td>
        </tr>
        <tr v-for="item in restaurants" :key="item.id">
            <td>{{ item.id }}</td>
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
import HeaderPage from './HeaderPage.vue'
import axios from 'axios'
export default{
    name: 'HomePage',
    data(){
        return {
            name:'',
            restaurants: []
        }
    },
    components: {
        HeaderPage
    },
    methods: {
        async deleteRetaurant(id){
            let result = await axios.delete('http://localhost:3000/Restaurant/'+id);
            if(result.status == 200){
                this.loadData();
            }
        },

        async loadData(){
            let user = localStorage.getItem('user_info');
            this.name = JSON.parse(user)[0].name;
            if(!user){
                this.$router.push({name:'signUp'});
            }

            let result = await axios.get('http://localhost:3000/Restaurant');
            console.log('result==>', result);
            this.restaurants = result.data;
        }
    },
    mounted(){    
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