<script setup lang="ts">
import { ref, $navigateTo } from "nativescript-vue";
import { ScrollView, Screen } from "@nativescript/core";
import Home from "./Home.vue";

const currentIndex = ref(0);
const screenWidth = ref(Screen.mainScreen.widthDIPs);
const scrollViewRef = ref<any>(null);

const slides = [
  {
    title: "Curated Collection",
    description: "Handpicked premium essentials tailored for your modern lifestyle.",
    icon: "✨",
  },
  {
    title: "Intelligent Search",
    description: "Find exactly what you need with our fast and contextual filters.",
    icon: "🔍",
  },
  {
    title: "Express Shipping",
    description: "Same-day dispatch and zero carbon shipping in elegant packaging.",
    icon: "📦",
  },
  {
    title: "Apple Pay Ready",
    description: "Complete your checkout securely in a single touch or click.",
    icon: "💳",
  },
  {
    title: "Welcome to Store.",
    description: "A cool, flat-lit gallery of outstanding product design.",
    icon: "🛍️",
  },
];

const onScrollViewLoaded = (args: any) => {
  const scrollView = args.object as ScrollView;
  if (scrollView.ios) {
    scrollView.ios.pagingEnabled = true;
    scrollView.ios.bounces = true;
    scrollView.ios.showsHorizontalScrollIndicator = false;
  }
};

const onScroll = (args: any) => {
  const scrollView = args.object as ScrollView;
  const x = scrollView.horizontalOffset;
  const index = Math.round(x / screenWidth.value);
  if (index >= 0 && index < slides.length) {
    currentIndex.value = index;
  }
};

const scrollToNext = () => {
  if (currentIndex.value < slides.length - 1) {
    const nextIndex = currentIndex.value + 1;
    const targetX = nextIndex * screenWidth.value;
    const scrollView = scrollViewRef.value?.nativeView as ScrollView;
    if (scrollView) {
      scrollView.scrollToHorizontalOffset(targetX, true);
    }
  }
};

const goToHome = () => {
  $navigateTo(Home, {
    clearHistory: true,
    transition: {
      name: "slideLeft",
    },
  });
};
</script>

<template>
  <Page actionBarHidden="true" class="bg-fog">
    <!-- GridLayout with strict rows prevents ScrollView from overlapping and blocking touch events in Row 1 -->
    <GridLayout rows="*, 120" class="h-full w-full">
      
      <!-- Smooth Horizontal ScrollView -->
      <ScrollView 
        row="0" 
        ref="scrollViewRef" 
        orientation="horizontal" 
        scrollBarIndicatorVisible="false" 
        @scroll="onScroll"
        @loaded="onScrollViewLoaded"
        class="w-full h-full"
      >
        <StackLayout orientation="horizontal" class="h-full">
          
          <!-- Viewport cards side by side -->
          <GridLayout 
            v-for="(slide, index) in slides" 
            :key="index" 
            :width="screenWidth"
            class="h-full px-8 justify-center"
          >
            <StackLayout verticalAlignment="middle" class="text-center">
              <!-- Premium Typographic/Icon Container -->
              <GridLayout class="logo-container mb-8 mx-auto">
                <Label :text="slide.icon" class="logo-icon" />
              </GridLayout>

              <!-- Apple poster-scale headline -->
              <Label :text="slide.title" class="slide-title text-center mb-4" />

              <!-- Feather-light description -->
              <Label :text="slide.description" class="slide-description text-center max-w-[280px] mx-auto" textWrap="true" />
            </StackLayout>
          </GridLayout>
          
        </StackLayout>
      </ScrollView>

      <!-- Bottom Controls Area (Guaranteed no bottom clipping and safe touch hits) -->
      <StackLayout row="1" class="controls-container">
        <!-- Pagination Dots -->
        <StackLayout orientation="horizontal" horizontalAlignment="center" class="dots-container">
          <GridLayout 
            v-for="(slide, index) in slides" 
            :key="index"
            :class="['dot mx-1.5', currentIndex === index ? 'active-dot' : 'inactive-dot']"
          />
        </StackLayout>

        <!-- Dynamic Action Row -->
        <GridLayout class="action-row">
          <Button 
            v-if="currentIndex === slides.length - 1"
            text="Get Started" 
            class="get-started-btn font-semibold"
            @tap="goToHome"
          />
          <GridLayout v-else columns="*, *" class="w-full">
            <Label
              col="0"
              text="Skip"
              class="nav-label text-left text-graphite"
              @tap="goToHome"
            />
            <Label
              col="1"
              text="Next"
              class="nav-label text-right text-azure font-bold"
              @tap="scrollToNext"
            />
          </GridLayout>
        </GridLayout>
      </StackLayout>
      
    </GridLayout>
  </Page>
</template>

<style scoped>
/* Scoped styles to ensure pixel-perfect NativeScript rendering and sizing */

.logo-container {
  width: 140;
  height: 140;
  background-color: #ffffff;
  border-radius: 28;
  border-width: 1;
  border-color: #e8e8ed;
  align-items: center;
  justify-content: center;
}

.logo-icon {
  font-size: 48;
  text-align: center;
}

.slide-title {
  font-family: system;
  font-size: 32;
  font-weight: 700;
  color: #1d1d1f;
}

.slide-description {
  font-family: system;
  font-size: 16;
  font-weight: 300;
  color: #707070;
  line-height: 1.4;
}

.controls-container {
  height: 140; /* Increased to 140 to accommodate safe area and spacing perfectly! */
  padding-left: 32;
  padding-right: 32;
  justify-content: flex-start;
}

.dots-container {
  margin-top: 10;
  margin-bottom: 24; /* Generous 24dp gap between dots and buttons so they never touch! */
}

.dot {
  width: 8;
  height: 8;
  border-radius: 4;
}

.active-dot {
  background-color: #1d1d1f;
}

.inactive-dot {
  background-color: #d2d2d7;
  opacity: 0.6;
}

.action-row {
  height: 48; /* Exact height for the button and labels area! */
  width: 100%;
}

.get-started-btn {
  background-color: #0071e3;
  color: #ffffff;
  font-family: system;
  font-size: 16;
  border-radius: 24;
  height: 48;
  width: 240;
  text-align: center;
}

.nav-label {
  font-family: system;
  font-size: 17;
  height: 48; /* Match parent row height perfectly! */
  vertical-align: middle;
}
</style>
