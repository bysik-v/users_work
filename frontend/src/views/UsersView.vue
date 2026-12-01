<template>
  <div class="users-container">
    <div class="toolbar">
      <div class="search-box">
        <input
          v-model="searchQuery"
          type="text"
          placeholder="Поиск по имени..."
          @input="handleSearch"
        />
      </div>
      <button @click="openCreateModal" class="btn btn-primary">
        + Добавить пользователя
      </button>
    </div>

    <div v-if="loading" class="loading">Загрузка...</div>
    
    <div v-else class="users-table-wrapper">
      <table class="users-table">
        <thead>
          <tr>
            <th>ID</th>
            <th>Логин</th>
            <th>Имя</th>
            <th>Фамилия</th>
            <th>Email</th>
            <th>Телефон</th>
            <th>Роль</th>
            <th>Статус</th>
            <th>Действия</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="user in users" :key="user.id">
            <td>{{ user.id }}</td>
            <td><strong>{{ user.login }}</strong></td>
            <td>{{ user.firstName }}</td>
            <td>{{ user.lastName }}</td>
            <td>{{ user.email }}</td>
            <td>{{ user.phone }}</td>
            <td>
              <span :class="['role-badge', user.role === 'ADMIN' ? 'role-admin' : 'role-user']">
                {{ user.role }}
              </span>
            </td>
            <td>
              <span :class="['status-badge', user.active ? 'status-active' : 'status-inactive']">
                {{ user.active ? 'Активен' : 'Заблокирован' }}
              </span>
            </td>
            <td class="actions">
              <button @click="openEditModal(user)" class="btn btn-sm btn-edit" title="Редактировать">✏️</button>
              <button @click="toggleActive(user)" class="btn btn-sm btn-toggle" :title="user.active ? 'Заблокировать' : 'Активировать'">
                {{ user.active ? '🔒' : '🔓' }}
              </button>
              <button @click="deleteUser(user.id)" class="btn btn-sm btn-delete" title="Удалить">🗑️</button>
            </td>
          </tr>
        </tbody>
      </table>
      
      <div v-if="users.length === 0" class="empty-state">
        <p>Пользователи не найдены</p>
      </div>
    </div>

    <!-- Modal -->
    <div v-if="showModal" class="modal-overlay" @click.self="closeModal">
      <div class="modal">
        <h3>{{ editingUser ? 'Редактировать пользователя' : 'Новый пользователь' }}</h3>
        <form @submit.prevent="saveUser">
          <div class="form-row">
            <div class="form-group">
              <label>Логин *</label>
              <input v-model="userForm.login" type="text" required :disabled="!!editingUser" />
            </div>
            <div class="form-group">
              <label>Пароль {{ editingUser ? '(оставьте пустым)' : '*' }}</label>
              <input v-model="userForm.password" type="password" :required="!editingUser" />
            </div>
          </div>
          <div class="form-row">
            <div class="form-group">
              <label>Имя *</label>
              <input v-model="userForm.firstName" type="text" required />
            </div>
            <div class="form-group">
              <label>Фамилия *</label>
              <input v-model="userForm.lastName" type="text" required />
            </div>
          </div>
          <div class="form-row">
            <div class="form-group">
              <label>Email</label>
              <input v-model="userForm.email" type="email" />
            </div>
            <div class="form-group">
              <label>Телефон</label>
              <input v-model="userForm.phone" type="text" />
            </div>
          </div>
          <div class="form-row">
            <div class="form-group">
              <label>Роль</label>
              <select v-model="userForm.role">
                <option value="USER">Пользователь</option>
                <option value="ADMIN">Администратор</option>
              </select>
            </div>
            <div class="form-group">
              <label>Активен</label>
              <select v-model="userForm.active">
                <option :value="true">Да</option>
                <option :value="false">Нет</option>
              </select>
            </div>
          </div>
          <div v-if="modalError" class="error-message">{{ modalError }}</div>
          <div class="modal-actions">
            <button type="button" @click="closeModal" class="btn btn-outline">Отмена</button>
            <button type="submit" class="btn btn-primary" :disabled="saving">
              {{ saving ? 'Сохранение...' : 'Сохранить' }}
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import api from '../services/api'

const users = ref([])
const loading = ref(false)
const searchQuery = ref('')
const showModal = ref(false)
const editingUser = ref(null)
const saving = ref(false)
const modalError = ref('')

const userForm = reactive({
  login: '',
  password: '',
  firstName: '',
  lastName: '',
  email: '',
  phone: '',
  role: 'USER',
  active: true
})

const loadUsers = async () => {
  loading.value = true
  try {
    const response = await api.get('/users')
    users.value = response.data
  } catch (err) {
    console.error('Error loading users:', err)
  } finally {
    loading.value = false
  }
}

const handleSearch = async () => {
  if (searchQuery.value.trim()) {
    try {
      const response = await api.get('/users/search', { params: { query: searchQuery.value } })
      users.value = response.data
    } catch (err) {
      console.error('Search error:', err)
    }
  } else {
    await loadUsers()
  }
}

const openCreateModal = () => {
  editingUser.value = null
  Object.assign(userForm, {
    login: '', password: '', firstName: '', lastName: '',
    email: '', phone: '', role: 'USER', active: true
  })
  modalError.value = ''
  showModal.value = true
}

const openEditModal = (user) => {
  editingUser.value = user
  Object.assign(userForm, {
    login: user.login,
    password: '',
    firstName: user.firstName,
    lastName: user.lastName,
    email: user.email || '',
    phone: user.phone || '',
    role: user.role,
    active: user.active
  })
  modalError.value = ''
  showModal.value = true
}

const closeModal = () => {
  showModal.value = false
  editingUser.value = null
  modalError.value = ''
}

const saveUser = async () => {
  saving.value = true
  modalError.value = ''
  
  try {
    if (editingUser.value) {
      await api.put(`/users/${editingUser.value.id}`, userForm)
    } else {
      await api.post('/users', userForm)
    }
    closeModal()
    await loadUsers()
  } catch (err) {
    modalError.value = err.response?.data?.error || 'Ошибка сохранения'
  } finally {
    saving.value = false
  }
}

const deleteUser = async (id) => {
  if (confirm('Удалить пользователя?')) {
    try {
      await api.delete(`/users/${id}`)
      await loadUsers()
    } catch (err) {
      alert(err.response?.data?.error || 'Ошибка удаления')
    }
  }
}

const toggleActive = async (user) => {
  try {
    await api.patch(`/users/${user.id}/toggle-active`)
    await loadUsers()
  } catch (err) {
    alert(err.response?.data?.error || 'Ошибка')
  }
}

onMounted(loadUsers)
</script>
