<template>
  <div>
    <section class="page-header">
      <div class="container">
        <h1>Our Services</h1>
        <p>End-to-end software services, from strategy and design to development, deployment and support.</p>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <p v-if="pending" class="muted">Loading services...</p>
        <p v-else-if="error" class="error">Unable to load services right now. Please try again later.</p>
        <div v-else-if="services?.length" class="grid">
          <div v-for="s in services" :key="s.id" class="card service">
            <span class="service-icon" aria-hidden="true">{{ s.icon || '⚙️' }}</span>
            <h3>{{ s.title }}</h3>
            <p class="muted">{{ s.description }}</p>
          </div>
        </div>
        <p v-else class="muted">No services available yet.</p>
      </div>
    </section>

    <section class="section section-alt">
      <div class="container cta">
        <h2 class="section-title">Need a custom solution?</h2>
        <p class="section-intro">We will scope your requirements and propose the right approach and budget.</p>
        <NuxtLink to="/contact" class="btn">Request a Quote</NuxtLink>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
useSeoMeta({
  title: 'Services | iGenius',
  description: 'Software development, web, mobile, cloud and consulting services by iGenius.'
})

const { data: services, pending, error } = await useFetch<any[]>('/api/services', {
  default: () => []
})
</script>

<style scoped>
.service { display: flex; flex-direction: column; gap: .4rem; }
.service-icon { font-size: 2rem; }
.service h3 { margin: .25rem 0 0; }
.error { color: #b91c1c; }
.cta { text-align: center; }
.cta .section-intro { margin: 0 auto 1.5rem; }
</style>
