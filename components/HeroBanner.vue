<template>
  <section class="hero">
    <div class="hero-bg" aria-hidden="true">
      <span
        v-for="n in 6"
        :key="n"
        class="orb"
        :style="orbStyle(n)"
      />
    </div>

    <div class="container hero-content">
      <p v-if="eyebrow" class="eyebrow">{{ eyebrow }}</p>
      <h1>{{ title }}</h1>
      <p class="lead">{{ subtitle }}</p>
      <div class="hero-actions">
        <NuxtLink v-if="primaryTo" :to="primaryTo" class="btn">{{ primaryText }}</NuxtLink>
        <NuxtLink v-if="secondaryTo" :to="secondaryTo" class="btn btn-outline btn-light">{{ secondaryText }}</NuxtLink>
      </div>
    </div>
  </section>
</template>

<script setup lang="ts">
defineProps<{
  eyebrow?: string
  title: string
  subtitle?: string
  primaryText?: string
  primaryTo?: string
  secondaryText?: string
  secondaryTo?: string
}>()

const orbStyle = (n: number) => ({
  width: `${80 + n * 40}px`,
  height: `${80 + n * 40}px`,
  left: `${(n * 17) % 100}%`,
  top: `${(n * 29) % 100}%`,
  animationDelay: `${-n * 1.5}s`,
  animationDuration: `${10 + n * 2}s`
})
</script>

<style scoped>
.hero {
  position: relative; overflow: hidden; color: #fff;
  min-height: 620px; display: flex; align-items: center;
  background: linear-gradient(120deg, #312e81, #4f46e5, #0891b2, #6366f1);
  background-size: 300% 300%;
  animation: gradientShift 14s ease infinite;
}
.hero-bg { position: absolute; inset: 0; pointer-events: none; }
.orb {
  position: absolute; border-radius: 50%;
  background: radial-gradient(circle at 30% 30%, rgba(255,255,255,.35), rgba(255,255,255,.04));
  filter: blur(2px);
  animation: float ease-in-out infinite;
}
.hero-content { position: relative; z-index: 1; padding: 5rem 1.25rem; max-width: 760px; }
.eyebrow {
  display: inline-block; padding: .35rem .9rem; border-radius: 999px;
  background: rgba(255,255,255,.15); font-size: .9rem; margin: 0 0 1.25rem;
}
.hero h1 { font-size: clamp(2.2rem, 5vw, 3.6rem); line-height: 1.15; margin: 0 0 1.25rem; letter-spacing: -.02em; }
.lead { font-size: 1.15rem; opacity: .92; margin: 0 0 2rem; max-width: 620px; }
.hero-actions { display: flex; flex-wrap: wrap; gap: 1rem; }
.btn-light { color: #fff; }
.btn-light:hover { background: rgba(255,255,255,.12); }

@keyframes gradientShift {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}
@keyframes float {
  0%, 100% { transform: translateY(0) scale(1); }
  50% { transform: translateY(-30px) scale(1.05); }
}
@media (prefers-reduced-motion: reduce) {
  .hero, .orb { animation: none; }
}
</style>
