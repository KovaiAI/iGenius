<template>
  <NuxtLink to="/" class="logo" aria-label="iGenius home">
    <svg width="36" height="36" viewBox="0 0 64 64" aria-hidden="true">
      <defs>
        <linearGradient id="logoGrad" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0" stop-color="#4f46e5" />
          <stop offset="1" stop-color="#06b6d4" />
        </linearGradient>
      </defs>
      <rect width="64" height="64" rx="14" fill="url(#logoGrad)" />
      <text x="32" y="43" font-family="Arial, sans-serif" font-size="28" font-weight="700" fill="#fff" text-anchor="middle">iG</text>
    </svg>
    <span class="logo-text">i<strong>Genius</strong></span>
  </NuxtLink>
</template>

<style scoped>
.logo { display: inline-flex; align-items: center; gap: .6rem; }
.logo-text { font-size: 1.35rem; color: var(--dark); letter-spacing: -.02em; }
.logo-text strong { color: var(--primary); }
</style>
