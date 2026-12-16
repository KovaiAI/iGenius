<template>
  <footer class="footer">
    <div class="container footer-grid">
      <div>
        <AppLogo />
        <p class="footer-text">Building reliable software, web platforms and digital services for businesses across India and beyond.</p>
      </div>

      <div>
        <h4>Company</h4>
        <ul>
          <li><NuxtLink to="/">Home</NuxtLink></li>
          <li><NuxtLink to="/about">About Us</NuxtLink></li>
          <li><NuxtLink to="/services">Services</NuxtLink></li>
          <li><NuxtLink to="/contact">Contact Us</NuxtLink></li>
        </ul>
      </div>

      <div>
        <h4>Services</h4>
        <ul>
          <li><NuxtLink to="/services">Web Development</NuxtLink></li>
          <li><NuxtLink to="/services">Mobile Apps</NuxtLink></li>
          <li><NuxtLink to="/services">Cloud & DevOps</NuxtLink></li>
          <li><NuxtLink to="/services">Consulting</NuxtLink></li>
        </ul>
      </div>

      <div>
        <h4>Contact</h4>
        <ul>
          <li>hello@igenius.example</li>
          <li>+91 00000 00000</li>
          <li>Your Street, City, India</li>
        </ul>
      </div>
    </div>

    <div class="footer-bottom">
      <div class="container">
        <p>&copy; {{ year }} iGenius Technologies Pvt. Ltd. All rights reserved.</p>
      </div>
    </div>
  </footer>
</template>

<script setup lang="ts">
const year = new Date().getFullYear()
</script>

<style scoped>
.footer { background: var(--dark); color: #cbd5e1; margin-top: auto; }
.footer-grid {
  display: grid; gap: 2rem; padding: 3.5rem 1.25rem 2.5rem;
  grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
}
.footer-text { margin-top: 1rem; font-size: .95rem; color: #94a3b8; }
.footer h4 { color: #fff; margin: 0 0 .9rem; font-size: 1rem; }
.footer ul { list-style: none; padding: 0; margin: 0; display: grid; gap: .5rem; font-size: .95rem; }
.footer a:hover { color: #fff; }
.footer-bottom { border-top: 1px solid #1e293b; padding: 1.25rem 0; font-size: .9rem; color: #94a3b8; }
.footer-bottom p { margin: 0; text-align: center; }
</style>
