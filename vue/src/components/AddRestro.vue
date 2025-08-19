<template>
    <HeaderPage/>
    <h1>Add Restaurant</h1>
    <form class="add">
        <input type="text" name="name" placeholder="Enter Name" v-model="restaurant.name">
        <input type="text" name="address" placeholder="Enter Address" v-model="restaurant.address">
        <input type="text" name="contact" placeholder="Enter Contact" v-model="restaurant.contact" maxlength="10" @input="restaurant.contact = restaurant.contact.replace(/[^0-9]/g, '')">
        <button type="button" v-on:click="addRestaurant()">Add New Restaurant</button>
    </form>
</template>

<script>
import axios from 'axios';
import HeaderPage from './HeaderPage.vue';
import Swal from 'sweetalert2'
export default{
    name: 'AddRestro',
    components: {
        HeaderPage
    },
    data(){
        return {
            restaurant: {
                name: '',
                address: '',
                contact: ''
            }
        }
    },
    methods: {
        async addRestaurant(){
            let result = await axios.post('http://127.0.0.1:62164/users.addRestro',{
                name: this.restaurant.name,
                address: this.restaurant.address,
                contact: this.restaurant.contact
            });

            if(result.status == 200){
                Swal.fire({
                    title: 'Success!',
                    text: 'Data saved successfully.',
                    icon: 'success'
                });

                this.restaurant.name = '';
                this.restaurant.address = '';
                this.restaurant.contact = '';
            }
            console.log('result==>', result);
        }
    },
    mounted(){
        let userCheck = localStorage.getItem('oUser');
        if(userCheck){
            this.$router.push({name:'AddRestro'});
        }else{
            this.$router.push({name:'LoginPage'});
        } 
    }
}
</script>