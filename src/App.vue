<script setup></script>

<template>
  <div class="container">
    <h1 class="ai-title">MIDOTA</h1>
  </div>
</template>

<style>
body{
  margin: 0;
  padding: 0;
  font-family: 'Arial', sans-serif;
}
.container {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
}

.ai-title {
  font-size: clamp(1.5rem, 4vw, 3.5rem);
  font-weight: 900;
  letter-spacing: 0.15em;
  text-transform: uppercase;
  background: linear-gradient(
    90deg,
    #4f46e5 0%,
    #7c3aed 15%,
    #06b6d4 30%,
    #ffffff 45%,
    #a78bfa 60%,
    #06b6d4 75%,
    #7c3aed 85%,
    #4f46e5 100%
  );
  background-size: 250% 100%;
  -webkit-background-clip: text;
  background-clip: text;
  -webkit-text-fill-color: transparent;
  color: transparent;
  animation: shimmer 3s linear infinite;
}

@keyframes shimmer {
  0% {
    background-position: 200% center;
  }
  100% {
    background-position: -200% center;
  }
}
</style>
