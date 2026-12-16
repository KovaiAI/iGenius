<template>
  <div>
    <HeroBanner
      eyebrow="Software Development & IT Services"
      title="We build software that powers growing businesses"
      subtitle="iGenius designs, develops and supports web, mobile and cloud solutions for companies across India."
      primary-text="Explore Services"
      primary-to="/services"
      secondary-text="Contact Us"
      secondary-to="/contact"
    />

    <section class="section">
      <div class="container">
        <h2 class="section-title">Why choose iGenius?</h2>
        <p class="section-intro">A small team with big engineering standards, focused on quality, speed and long-term partnership.</p>
        <div class="grid">
          <div v-for="item in highlights" :key="item.title" class="card">
            <h3>{{ item.title }}</h3>
            <p class="muted">{{ item.text }}</p>
          </div>
        </div>
      </div>
    </section>

    <section class="section section-alt">
      <div class="container cta">
        <h2 class="section-title">Have a project in mind?</h2>
        <p class="section-intro">Tell us about your idea and our team will get back to you within one business day.</p>
        <NuxtLink to="/contact" class="btn">Start a Conversation</NuxtLink>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
useSeoMeta({
  title: 'iGenius | Software Development & IT Services',
  description: 'iGenius builds web, mobile and cloud software for businesses in India.'
})

const highlights = [
  { title: 'Experienced Engineers', text: 'Full-stack developers skilled in Vue, React, Nuxt and modern cloud tooling.' },
  { title: 'Transparent Process', text: 'Clear milestones, regular demos and open communication at every stage.' },
  { title: 'Scalable Architecture', text: 'Systems designed to grow with your users, data and business needs.' },
  { title: 'Ongoing Support', text: 'Maintenance, monitoring and enhancements long after launch.' }
]
</script>

<style scoped>
.cta { text-align: center; }
.cta .section-intro { margin: 0 auto 1.5rem; }
</style>
