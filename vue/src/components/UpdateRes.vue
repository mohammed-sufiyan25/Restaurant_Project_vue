<template>
    <HeaderPage/>
    <h1>Update Restaurent</h1>
    <form class="add">
        <input type="text" name="name" placeholder="Enter Name" v-model="restaurant.name">
        <input type="text" name="address" placeholder="Enter Address" v-model="restaurant.address">
        <input type="text" name="contact" placeholder="Enter Contact" v-model="restaurant.contact" maxlength="10" @input="restaurant.contact = restaurant.contact.replace(/[^0-9]/g, '')">
        <button type="button" v-on:click="updateRestaurant()">Update Restaurant</button>
    </form>
</template>

<script>
import HeaderPage from './HeaderPage.vue';
import axios from 'axios';
import Swal from 'sweetalert2'
export default {
    name: 'UpdateRes',
    data(){
        return {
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
            const updateRes = await axios.post('http://127.0.0.1:62164/users.updateResData', {
                id: this.$route.params.id,
                name: this.restaurant.name,
                address: this.restaurant.address,
                contact: this.restaurant.contact
            });

            if(updateRes.status == 200){
                Swal.fire({
                    title: "Success!",
                    text: "Data updated successfully.",
                    icon: "success",
                    confirmButtonText: "OK"
                }).then(()=>{
                    this.$router.push({name:'HomePage'});
                })
            }
            console.log(updateRes);
        }
    },

    async mounted() {
        let result = await axios.get('http://127.0.0.1:62164/users.getResById',{
            params: {
                userId: this.$route.params.id
            }
        });
        console.log('result==>', result.data[0]);
        this.restaurant = result.data[0];
    }
}
</script>