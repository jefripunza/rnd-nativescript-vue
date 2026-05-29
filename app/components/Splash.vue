<script setup lang="ts">
import { onMounted, $navigateTo } from "nativescript-vue";
import Onboarding from "./Onboarding.vue";

onMounted(() => {
  setTimeout(() => {
    $navigateTo(Onboarding, {
      clearHistory: true,
      transition: {
        name: "fade",
      },
    });
  }, 2500);
});
</script>

<template>
  <Page actionBarHidden="true" class="bg-fog">
    <GridLayout rows="*, auto" class="h-full w-full">
      <!-- Brand Content -->
      <StackLayout row="0" verticalAlignment="center" class="p-8">
        <!-- Typographic Logo: Premium minimalist black circle with white 'S' -->
        <GridLayout class="logo-container mb-8 mx-auto">
          <Label text="S" class="logo-text" />
        </GridLayout>

        <!-- App Title with Apple Chiseled Typography -->
        <Label text="Store." class="splash-title text-center mb-2" />

        <!-- Tagline -->
        <Label
          text="The gallery of modern essentials"
          class="splash-tagline text-center"
        />
      </StackLayout>

      <!-- Bottom Branding and Premium Loading Line -->
      <StackLayout row="1" class="pb-16">
        <!-- Elegant loader container -->
        <GridLayout class="loader-container mx-auto mb-6">
          <StackLayout class="loader-bar" />
        </GridLayout>

        <!-- Signature Footer -->
        <Label
          text="Designed by Apple Style"
          class="splash-footer text-center"
        />
      </StackLayout>
    </GridLayout>
  </Page>
</template>

<style scoped>
/* Scoped styles to ensure precise parsing by NativeScript CSS engine */

.logo-container {
  width: 80;
  height: 80;
  background-color: #1d1d1f;
  border-radius: 40;
  align-items: center;
  justify-content: center;
}

.logo-text {
  color: #ffffff;
  font-size: 32;
  font-weight: bold;
  text-align: center;
}

.splash-title {
  font-family: system;
  font-size: 44;
  font-weight: 700;
  color: #1d1d1f;
}

.splash-tagline {
  font-family: system;
  font-size: 16;
  font-weight: 300;
  color: #707070;
}

.loader-container {
  width: 128;
  height: 3;
  background-color: #e8e8ed;
  border-radius: 1.5;
  overflow: hidden;
}

.loader-bar {
  height: 3;
  width: 48;
  background-color: #0071e3;
  border-radius: 1.5;
  animation-name: load;
  animation-duration: 2s;
  animation-iteration-count: infinite;
  animation-timing-function: ease-in-out;
}

.splash-footer {
  font-family: system;
  font-size: 11;
  font-weight: 600;
  color: #474747;
}

@keyframes load {
  0% {
    transform: translate(-48px, 0);
  }
  50% {
    transform: translate(128px, 0);
  }
  100% {
    transform: translate(-48px, 0);
  }
}
</style>
