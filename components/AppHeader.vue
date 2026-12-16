<template>
  <header class="header">
    <div class="container header-inner">
      <AppLogo />

      <button class="menu-toggle" :aria-expanded="open" aria-label="Toggle menu" @click="open = !open">
        <span></span><span></span><span></span>
      </button>

      <nav class="nav" :class="{ open }" aria-label="Main navigation">
        <NuxtLink
          v-for="item in links"
          :key="item.to"
          :to="item.to"
          class="nav-link"
          active-class="active"
          :exact-active-class="item.to === '/' ? 'active' : ''"
        >
          {{ item.label }}
        </NuxtLink>
        <NuxtLink to="/contact" class="btn nav-cta">Get in Touch</NuxtLink>
      </nav>
    </div>
  </header>
</template>

<script setup lang="ts">
const open = ref(false)
const route = useRoute()

const links = [
  { label: 'Home', to: '/' },
  { label: 'About Us', to: '/about' },
  { label: 'Services', to: '/services' },
  { label: 'Contact Us', to: '/contact' }
]

watch(() => route.path, () => { open.value = false })
</script>

<style scoped>
.header {
  position: sticky; top: 0; z-index: 100;
  background: rgba(255, 255, 255, .92);
  backdrop-filter: blur(8px);
  border-bottom: 1px solid #e2e8f0;
}
.header-inner { display: flex; align-items: center; justify-content: space-between; height: 72px; }
.nav { display: flex; align-items: center; gap: 1.75rem; }
.nav-link { font-weight: 500; color: var(--muted); transition: color .2s; }
.nav-link:hover, .nav-link.active { color: var(--primary); }
.nav-cta { padding: .55rem 1.2rem; font-size: .95rem; }
.nav-cta.router-link-active { color: #fff; }

.menu-toggle {
  display: none; flex-direction: column; gap: 5px;
  background: none; border: 0; cursor: pointer; padding: 6px;
}
.menu-toggle span { width: 24px; height: 2px; background: var(--dark); border-radius: 2px; }

@media (max-width: 768px) {
  .menu-toggle { display: flex; }
  .nav {
    position: absolute; top: 72px; left: 0; right: 0;
    flex-direction: column; align-items: stretch; gap: 0;
    background: #fff; border-bottom: 1px solid #e2e8f0;
    max-height: 0; overflow: hidden; transition: max-height .3s ease;
  }
  .nav.open { max-height: 420px; }
  .nav-link { padding: 1rem 1.25rem; border-top: 1px solid #f1f5f9; }
  .nav-cta { margin: 1rem 1.25rem; text-align: center; }
}
</style>
