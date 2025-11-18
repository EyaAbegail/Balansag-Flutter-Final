import Vue from 'vue'
import Router from 'vue-router'
import ContactList from './components/ContactList.vue'
import ContactForm from './components/ContactForm.vue'

Vue.use(Router)

export default new Router({
  routes: [
    { path: '/', component: ContactList },
    { path: '/add-contact', component: ContactForm },
    { path: '/contact/:id', component: ContactForm }
  ]
})
