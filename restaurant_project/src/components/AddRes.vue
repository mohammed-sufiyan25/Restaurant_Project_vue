<template>
    <HeaderPage/>
    <h1>Add Restaurent</h1>
    <form class="add">
        <input type="text" name="name" placeholder="Enter Name" v-model="restaurant.name">
        <input type="text" name="address" placeholder="Enter Address" v-model="restaurant.address">
        <input type="text" name="contact" placeholder="Enter Contact" v-model="restaurant.contact">
        <button type="button" v-on:click="addRestaurant()">Add New Restaurant</button>
    </form>
</template>

<script>
import HeaderPage from './HeaderPage.vue'
export default {
    name: 'AddRes',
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
    methods:{
        addRestaurant(){
            console.log('restaurant==>', this.restaurant);
        }
    }
}
</script>