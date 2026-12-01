<template>
  <div class="login-container">
    <div class="login-card">
      <h2>🔐 Вход в систему</h2>
      <form @submit.prevent="handleLogin">
        <div class="form-group">
          <label for="login">Логин</label>
          <input
            id="login"
            v-model="form.login"
            type="text"
            placeholder="Введите логин"
            required
            autocomplete="username"
          />
        </div>
        <div class="form-group">
          <label for="password">Пароль</label>
          <input
            id="password"
            v-model="form.password"
            type="password"
            placeholder="Введите пароль"
            required
            autocomplete="current-password"
          />
        </div>
        <div v-if="error" class="error-message">{{ error }}</div>
        <button type="submit" class="btn btn-primary btn-full" :disabled="loading">
          {{ loading ? 'Вход...' : 'Войти' }}
        </button>
      </form>
      <div class="login-hint">
        <p><strong>Тестовый аккаунт:</strong></p>
        <p>Логин: admin</p>
        <p>Пароль: admin123</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '../stores/auth'

const router = useRouter()
const authStore = useAuthStore()

const form = reactive({
  login: '',
  password: ''
})
const error = ref('')
const loading = ref(false)

const handleLogin = async () => {
  error.value = ''
  loading.value = true
  
  try {
    await authStore.login(form)
    router.push('/')
  } catch (err) {
    error.value = err.response?.data?.error || 'Ошибка авторизации'
  } finally {
    loading.value = false
  }
}
</script>
