<template>
    <HeaderPage/>
    <h1>Restaurant List Ag-Grid</h1>

    <ag-grid-vue
        style="width: 100%"
        class="ag-theme-quartz"
        :columnDefs="columnDefs"
        :rowData="rowData"
        domLayout="autoHeight"
    >
    </ag-grid-vue>
</template>

<script>
import axios from 'axios';
import HeaderPage from './HeaderPage.vue';
import { AgGridVue } from "ag-grid-vue3";
import 'font-awesome/css/font-awesome.min.css';
import Swal from 'sweetalert2'

import { ModuleRegistry, AllCommunityModule } from 'ag-grid-community';    
ModuleRegistry.registerModules([ AllCommunityModule ]);
import 'bootstrap/dist/css/bootstrap.min.css'
import 'bootstrap/dist/js/bootstrap.bundle.min.js'

export default {
    name: 'RestroList',
    components: {
        HeaderPage,
        AgGridVue
    },
    data(){
        return {
            columnDefs: [
                /* { headerName: "ID", field: "id"}, */
                { headerName: "Name", field: "name"},
                { headerName: "Address", field: "address"},
                { headerName: "Contact", field: "contact"},
                { headerName: "Actions",
                    cellRenderer: (params) => {
                        if (!params.data) return;

                        const eDiv = document.createElement('div');
                        let innerHTML = '';
                        if (params.data) {
                            innerHTML += `<button title="Edit" type="button" class="btn btn-warning btn-xs edit-M-button"><i class="fa fa-pencil"></i></button> `;
                            innerHTML += `<button title="Delete" type="button" class="btn btn-danger btn-xs delete-M-button"><i class="fa fa-trash"></i></button> `;
                        }
                        eDiv.innerHTML = innerHTML;

                        eDiv.querySelector('.edit-M-button').addEventListener('click', () => {
                            console.log("Edit clicked for ID:", params.data.id);
                            this.$router.push(`/update/${params.data.id}`);
                        });

                        eDiv.querySelector('.delete-M-button').addEventListener('click', () => {
                            this.deleteRetaurant(params.data.id);
                        });

                        return eDiv;
                    }
                }
            ],

            rowData: [],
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

            this.rowData = result.data.map(user => ({
                id: user.id,
                name: user.name,
                address: user.address,
                contact: user.contact,
                actions: ''
            }));

            let userCheck = localStorage.getItem('oUser');
            this.name = JSON.parse(userCheck).name;
            if(userCheck){
                this.$router.push({name:'RestroList'});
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