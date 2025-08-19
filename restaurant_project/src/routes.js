import {createWebHistory, createRouter} from 'vue-router'
import HomePage from './components/HomePage.vue'
import SingUp from './components/SingUp.vue'
import LoginPage from './components/LoginPage.vue'
import AddRes from './components/AddRes.vue'
import UpdateRes from './components/UpdateRes.vue'

const routes=[
    {
        name:'HomePage',
        path:'/',
        component: HomePage
    },
    {
        name:'signUp',
        path:'/sign-up',
        component: SingUp
    },
    {
        name:'login',
        path:'/login',
        component: LoginPage
    },
    {
        name:'AddRes',
        path:'/add',
        component: AddRes
    },
    {
        name:'UpdateRes',
        path:'/update/:id',
        component: UpdateRes
    }
]

const router= createRouter({
    history: createWebHistory(),
    routes
})

export default router