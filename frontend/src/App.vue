<template>
  <div id="app">
    <header v-if="authStore.isAuthenticated" class="app-header">
      <div class="header-content">
        <h1>👥 Управление пользователями</h1>
        <div class="user-info">
          <span>{{ authStore.user?.firstName }} {{ authStore.user?.lastName }}</span>
          <button @click="logout" class="btn btn-sm btn-outline">Выйти</button>
        </div>
      </div>
    </header>
    <main class="app-main">
      <router-view />
    </main>
  </div>
</template>

<script setup>
import { useAuthStore } from './stores/auth'
import { useRouter } from 'vue-router'

const authStore = useAuthStore()
const router = useRouter()

const logout = () => {
  authStore.logout()
  router.push('/login')
}
</script>
