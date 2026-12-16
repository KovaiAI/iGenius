<template>
  <div>
    <section class="page-header">
      <div class="container">
        <h1>About iGenius</h1>
        <p>We are a software development and services company helping businesses turn ideas into dependable digital products.</p>
      </div>
    </section>

    <section class="section">
      <div class="container about-intro">
        <div>
          <h2 class="section-title">Who we are</h2>
          <p class="muted">
            iGenius was founded in India with a simple belief: great software should be reliable, understandable and built to last.
            We work with startups, SMEs and enterprises to design, build and operate custom applications.
          </p>
          <p class="muted">
            From a first prototype to a production platform serving thousands of users, our team stays involved end to end.
          </p>
        </div>
        <div class="card stats">
          <div><strong>50+</strong><span>Projects delivered</span></div>
          <div><strong>30+</strong><span>Happy clients</span></div>
          <div><strong>10+</strong><span>Years combined experience</span></div>
        </div>
      </div>
    </section>

    <section class="section section-alt">
      <div class="container">
        <h2 class="section-title">Mission & Vision</h2>
        <div class="grid">
          <div class="card">
            <h3>Our Mission</h3>
            <p class="muted">Deliver high-quality software that solves real business problems and creates measurable value.</p>
          </div>
          <div class="card">
            <h3>Our Vision</h3>
            <p class="muted">Become a trusted technology partner for companies across India and the world.</p>
          </div>
        </div>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <h2 class="section-title">Our Values</h2>
        <div class="grid">
          <div v-for="v in values" :key="v.title" class="card">
            <h3>{{ v.title }}</h3>
            <p class="muted">{{ v.text }}</p>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
useSeoMeta({
  title: 'About Us | iGenius',
  description: 'Learn about iGenius, our mission, vision and values.'
})

const values = [
  { title: 'Quality First', text: 'We test, review and refine every release before it reaches users.' },
  { title: 'Client Partnership', text: 'Your goals guide our decisions, and we keep you informed throughout.' },
  { title: 'Continuous Learning', text: 'We keep our skills current with the latest tools and best practices.' },
  { title: 'Integrity', text: 'Honest estimates, clear contracts and no surprises.' }
]
</script>

<style scoped>
.about-intro { display: grid; gap: 2.5rem; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); align-items: center; }
.stats { display: grid; gap: 1.5rem; text-align: center; }
.stats div { display: flex; flex-direction: column; }
.stats strong { font-size: 2.2rem; color: var(--primary); }
.stats span { color: var(--muted); }
</style>
