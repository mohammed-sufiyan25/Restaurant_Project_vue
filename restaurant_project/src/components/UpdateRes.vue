<template>
    <HeaderPage/>
    <h1>Update Restaurent</h1>
    <form class="add">
        <input type="text" name="name" placeholder="Enter Name" v-model="restaurant.name">
        <input type="text" name="address" placeholder="Enter Address" v-model="restaurant.address">
        <input type="text" name="contact" placeholder="Enter Contact" v-model="restaurant.contact">
        <button type="button" v-on:click="updateRestaurant()">Update Restaurant</button>
    </form>
</template>

<script>
import HeaderPage from './HeaderPage.vue'
import axios from 'axios'
export default {
    name: 'UpdateRes',
    data(){
        return{
            restaurant: {
                name:'',
                address:'',
                contact:''
            }
        }
    },
    components: {
        HeaderPage
    },
    methods: {
        async updateRestaurant(){
            const result = await axios.put('http://localhost:3000/Restaurant/'+ this.$route.params.id,{
                name: this.restaurant.name,
                address: this.restaurant.address,
                contact: this.restaurant.contact,
            })
            if(result.status == 200){
                this.$router.push({name:'HomePage'});
            }
        }
    },
    async mounted(){
        /* let user = localStorage.getItem('user-info');
        if(!user){
            this.$router.push({name:'signUp'});
        } */
        const result = await axios.get('http://localhost:3000/Restaurant/'+ this.$route.params.id);
        this.restaurant = result.data;
    }
}
</script>