import {createWebHistory, createRouter} from 'vue-router'
import HomePage from './components/HomePage.vue'
import signUp from './components/SignUp.vue'
import AddRestro from './components/AddRestro.vue'
import LoginPage from './components/LoginPage.vue'
import UpdateRes from './components/UpdateRes.vue'
import RestroList from './components/RestroList.vue'

const routes=[
    {
        name: 'HomePage',
        path: '/',
        component: HomePage
    },
    {
        name: 'signUp',
        path: '/sign-up',
        component: signUp
    },
    {
        name: 'AddRestro',
        path: '/AddRestro',
        component: AddRestro
    },
    {
        name: 'LoginPage',
        path: '/login',
        component: LoginPage
    },
    {
        name: 'UpdateRes',
        path: '/update/:id',
        component: UpdateRes
    },
    {
        name: 'RestroList',
        path: '/RestroList',
        component: RestroList
    }
]

const router= createRouter({
    history: createWebHistory(),
    routes
})

export default router