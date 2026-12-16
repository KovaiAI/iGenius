<template>
  <div>
    <section class="page-header">
      <div class="container">
        <h1>Contact Us</h1>
        <p>Share your project details and our team will reply within one business day.</p>
      </div>
    </section>

    <section class="section">
      <div class="container contact-grid">
        <form class="card form" novalidate @submit.prevent="submit">
          <div class="field">
            <label for="name">Full name *</label>
            <input id="name" v-model="form.name" type="text" required />
          </div>
          <div class="field">
            <label for="email">Email *</label>
            <input id="email" v-model="form.email" type="email" required />
          </div>
          <div class="field">
            <label for="phone">Phone</label>
            <input id="phone" v-model="form.phone" type="tel" />
          </div>
          <div class="field">
            <label for="subject">Subject</label>
            <input id="subject" v-model="form.subject" type="text" />
          </div>
          <div class="field">
            <label for="message">Message *</label>
            <textarea id="message" v-model="form.message" rows="5" required></textarea>
          </div>

          <p v-if="status.message" :class="status.type">{{ status.message }}</p>

          <button class="btn" type="submit" :disabled="sending">
            {{ sending ? 'Sending...' : 'Send Message' }}
          </button>
        </form>

        <aside class="card info">
          <h3>Get in touch</h3>
          <p><strong>Email:</strong> hello@igenius.example</p>
          <p><strong>Phone:</strong> +91 00000 00000</p>
          <p><strong>Address:</strong> Your Street, City, India</p>
          <p><strong>Hours:</strong> Mon to Fri, 9:30 AM to 6:30 PM IST</p>
        </aside>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
useSeoMeta({
  title: 'Contact Us | iGenius',
  description: 'Contact iGenius to discuss your software project.'
})

const form = reactive({ name: '', email: '', phone: '', subject: '', message: '' })
const sending = ref(false)
const status = reactive<{ type: string; message: string }>({ type: '', message: '' })

const submit = async () => {
  status.message = ''
  sending.value = true
  try {
    await $fetch('/api/contact', { method: 'POST', body: { ...form } })
    status.type = 'success'
    status.message = 'Thank you! Your message has been sent.'
    Object.assign(form, { name: '', email: '', phone: '', subject: '', message: '' })
  } catch (err: any) {
    status.type = 'error'
    const errors = err?.data?.data?.errors || err?.data?.errors
    status.message = errors?.join(' ') || 'Something went wrong. Please try again.'
  } finally {
    sending.value = false
  }
}
</script>

<style scoped>
.contact-grid { display: grid; gap: 2rem; grid-template-columns: 2fr 1fr; }
.form { display: grid; gap: 1rem; }
.field { display: grid; gap: .35rem; }
.field label { font-weight: 600; font-size: .95rem; }
.field input, .field textarea {
  font: inherit; padding: .7rem .85rem; border: 1px solid #cbd5e1; border-radius: 8px;
}
.field input:focus, .field textarea:focus { outline: 2px solid var(--primary); border-color: transparent; }
.success { color: #15803d; }
.error { color: #b91c1c; }
.info { align-self: start; display: grid; gap: .6rem; }
.info h3 { margin: 0 0 .25rem; }
.info p { margin: 0; color: var(--muted); }
@media (max-width: 820px) { .contact-grid { grid-template-columns: 1fr; } }
</style>
