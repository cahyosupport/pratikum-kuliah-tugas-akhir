<script setup lang="ts"></script>

<template>
  <UApp>
    <div class="flex min-h-dvh flex-col bg-default text-default">
      <header class="sticky top-0 z-10 border-b border-default bg-default/80 backdrop-blur">
        <div class="mx-auto flex h-14 max-w-4xl items-center justify-between px-4">
          <RouterLink to="/" class="flex items-center gap-2 font-semibold">
            <UIcon name="i-lucide-clipboard-check" class="size-5 text-primary" />
            Manajemen Tugas Kuliah
          </RouterLink>
          <UColorModeButton aria-label="Ganti tema" />
        </div>
      </header>
      <main class="mx-auto flex w-full max-w-4xl flex-1 flex-col px-4 py-6">
        <RouterView />
      </main>
    </div>
  </UApp>
</template>
