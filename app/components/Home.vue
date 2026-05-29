<script setup lang="ts">
import { ref, computed, onUnmounted } from "nativescript-vue";
import { ScrollView, isAndroid, isIOS, Application } from "@nativescript/core";

// Countdown Timer reactive state
const hours = ref(2);
const minutes = ref(12);
const seconds = ref(56);
let timerInterval: any = null;

const formatTime = (val: number) => {
  return val.toString().padStart(2, "0");
};

const formattedHours = computed(() => formatTime(hours.value));
const formattedMinutes = computed(() => formatTime(minutes.value));
const formattedSeconds = computed(() => formatTime(seconds.value));

// Page loaded event - NativeScript standard guarantees this fires reliably on active rendering
const onPageLoaded = () => {
  if (timerInterval) {
    clearInterval(timerInterval);
  }

  timerInterval = setInterval(() => {
    if (hours.value === 0 && minutes.value === 0 && seconds.value === 0) {
      clearInterval(timerInterval);
      return;
    }

    if (seconds.value > 0) {
      seconds.value--;
    } else {
      seconds.value = 59;
      if (minutes.value > 0) {
        minutes.value--;
      } else {
        minutes.value = 59;
        if (hours.value > 0) {
          hours.value--;
        }
      }
    }
  }, 1000);

  // Set status bar color on Android to match the Coral Red theme
  if (isAndroid) {
    try {
      const activity = Application.android.foregroundActivity || Application.android.startActivity;
      if (activity) {
        const window = activity.getWindow();
        if (window) {
          window.setStatusBarColor((global as any).android.graphics.Color.parseColor("#ff3b30"));
        }
      }
    } catch (err) {
      console.log("Error setting status bar color:", err);
    }
  }
};

onUnmounted(() => {
  if (timerInterval) {
    clearInterval(timerInterval);
  }
});

// Category filtering state
const selectedCategory = ref("All");

const selectCategory = (category: string) => {
  selectedCategory.value = category;
  loadedCount.value = itemsPerPage; // Reset pagination count on category change
};

// 20 Dummy Premium Products
const allProducts = ref([
  // Category: Clothes
  {
    id: 1,
    name: "Light Brown Coat",
    price: 405.0,
    rating: 4.5,
    category: "Clothes",
    icon: "🧥",
    isFavorite: true,
  },
  {
    id: 2,
    name: "Red Dress",
    price: 120.0,
    rating: 4.8,
    category: "Clothes",
    icon: "👗",
    isFavorite: false,
  },
  {
    id: 3,
    name: "Denim Jacket",
    price: 89.0,
    rating: 4.3,
    category: "Clothes",
    icon: "🧥",
    isFavorite: false,
  },
  {
    id: 4,
    name: "Classic Suit",
    price: 299.0,
    rating: 4.9,
    category: "Clothes",
    icon: "👔",
    isFavorite: true,
  },
  {
    id: 5,
    name: "Sport Hoodie",
    price: 59.0,
    rating: 4.4,
    category: "Clothes",
    icon: "👕",
    isFavorite: false,
  },
  {
    id: 6,
    name: "Winter Scarf",
    price: 25.0,
    rating: 4.2,
    category: "Clothes",
    icon: "🧣",
    isFavorite: false,
  },

  // Category: Electronics
  {
    id: 7,
    name: "MacBook Neo 14",
    price: 1999.0,
    rating: 5.0,
    category: "Electronics",
    icon: "💻",
    isFavorite: true,
  },
  {
    id: 8,
    name: "iPhone 15 Pro",
    price: 999.0,
    rating: 4.9,
    category: "Electronics",
    icon: "📱",
    isFavorite: false,
  },
  {
    id: 9,
    name: "Studio Headphones",
    price: 349.0,
    rating: 4.7,
    category: "Electronics",
    icon: "🎧",
    isFavorite: true,
  },
  {
    id: 10,
    name: "Wireless Keyboard",
    price: 99.0,
    rating: 4.5,
    category: "Electronics",
    icon: "⌨️",
    isFavorite: false,
  },
  {
    id: 11,
    name: "Smart Speaker",
    price: 129.0,
    rating: 4.3,
    category: "Electronics",
    icon: "🔊",
    isFavorite: false,
  },

  // Category: Shoes
  {
    id: 12,
    name: "Air Running Shoes",
    price: 150.0,
    rating: 4.6,
    category: "Shoes",
    icon: "👟",
    isFavorite: false,
  },
  {
    id: 13,
    name: "Classic boots",
    price: 180.0,
    rating: 4.7,
    category: "Shoes",
    icon: "🥾",
    isFavorite: true,
  },
  {
    id: 14,
    name: "Casual Sneakers",
    price: 75.0,
    rating: 4.2,
    category: "Shoes",
    icon: "👟",
    isFavorite: false,
  },
  {
    id: 15,
    name: "Sport Sandals",
    price: 45.0,
    rating: 4.0,
    category: "Shoes",
    icon: "🩴",
    isFavorite: false,
  },
  {
    id: 16,
    name: "Formal Shoes",
    price: 135.0,
    rating: 4.5,
    category: "Shoes",
    icon: "👞",
    isFavorite: false,
  },

  // Category: Watch
  {
    id: 17,
    name: "Watch Ultra",
    price: 799.0,
    rating: 4.9,
    category: "Watch",
    icon: "⌚",
    isFavorite: true,
  },
  {
    id: 18,
    name: "Classic Chrono",
    price: 250.0,
    rating: 4.6,
    category: "Watch",
    icon: "⌚",
    isFavorite: false,
  },
  {
    id: 19,
    name: "Slim Watch",
    price: 120.0,
    rating: 4.4,
    category: "Watch",
    icon: "⌚",
    isFavorite: false,
  },
  {
    id: 20,
    name: "Fit Tracker",
    price: 79.0,
    rating: 4.1,
    category: "Watch",
    icon: "⌚",
    isFavorite: false,
  },
]);

// Infinite Scroll pagination details
const itemsPerPage = 6;
const loadedCount = ref(6);

const toggleFavorite = (productId: number) => {
  const prod = allProducts.value.find((p) => p.id === productId);
  if (prod) {
    prod.isFavorite = !prod.isFavorite;
  }
};

// Filtered items computed property
const filteredProducts = computed(() => {
  if (selectedCategory.value === "All") {
    return allProducts.value;
  }
  return allProducts.value.filter((p) => p.category === selectedCategory.value);
});

// Currently loaded and visible list of items (paginated)
const visibleProducts = computed(() => {
  return filteredProducts.value.slice(0, loadedCount.value);
});

// Grid rows grouping structure
const productRows = computed(() => {
  const rows = [];
  const list = visibleProducts.value;
  for (let i = 0; i < list.length; i += 2) {
    rows.push({
      item1: list[i],
      item2: list[i + 1] || null,
    });
  }
  return rows;
});

// Scroll Event for Infinite Scroll - robust height threshold triggers loading
const onScroll = (args: any) => {
  const scrollView = args.object as ScrollView;
  const offset = scrollView.verticalOffset;
  const maxOffset = scrollView.scrollableHeight;

  if (maxOffset <= 0) return;

  if (maxOffset - offset < 120) {
    if (loadedCount.value < filteredProducts.value.length) {
      loadedCount.value = Math.min(
        loadedCount.value + itemsPerPage,
        filteredProducts.value.length,
      );
    }
  }
};
</script>

<template>
  <Page class="bg-fog" actionBarHidden="true" @loaded="onPageLoaded">
    <!-- Main Layout -->
    <GridLayout rows="auto, *, auto" class="h-full w-full">
      <!-- Top Coral Red Header (Deep padding-top clears the iOS status bar notch) -->
      <StackLayout row="0" :class="['red-header px-7 pb-8', isAndroid ? 'android-header' : 'ios-header']">
        <!-- Search Bar & Filter Row -->
        <GridLayout columns="*, auto" class="w-full items-center">
          <!-- White Rounded Search Input -->
          <GridLayout
            col="0"
            columns="auto, *"
            class="search-input-container p-3"
          >
            <Label col="0" text="🔍" class="text-graphite mr-2 text-lg" />
            <TextField
              col="1"
              hint="Search"
              class="search-textfield text-ink"
            />
          </GridLayout>
          <!-- Notification Bell inside semi-transparent circle -->
          <GridLayout col="1" class="notification-badge-container">
            <Label text="🔔" class="text-xl text-center text-snow" />
            <GridLayout class="badge-dot" />
          </GridLayout>
        </GridLayout>
      </StackLayout>

      <!-- Scrollable Content with Infinite Scroll Event -->
      <ScrollView row="1" @scroll="onScroll">
        <StackLayout class="pb-10">
          <!-- Categories Tab Selection -->
          <StackLayout class="mx-7 mt-8">
            <GridLayout columns="*, auto" class="mb-4 items-center">
              <Label col="0" text="Category" class="section-title text-ink" />
              <Label
                col="1"
                text="See All"
                class="text-body-sm font-bold text-accent"
              />
            </GridLayout>

            <!-- 4 Rounded categories with soft coral backgrounds -->
            <GridLayout columns="*, *, *, *" class="text-center w-full">
              <StackLayout
                col="0"
                class="items-center"
                @tap="selectCategory('Clothes')"
              >
                <GridLayout
                  :class="[
                    'category-circle mb-2',
                    selectedCategory === 'Clothes'
                      ? 'active-category-circle'
                      : '',
                  ]"
                >
                  <Label text="👕" class="text-2xl text-center" />
                </GridLayout>
                <Label
                  text="Clothes"
                  :class="[
                    'text-caption font-bold',
                    selectedCategory === 'Clothes'
                      ? 'text-accent font-extrabold'
                      : 'text-ink',
                  ]"
                />
              </StackLayout>

              <StackLayout
                col="1"
                class="items-center"
                @tap="selectCategory('Electronics')"
              >
                <GridLayout
                  :class="[
                    'category-circle mb-2',
                    selectedCategory === 'Electronics'
                      ? 'active-category-circle'
                      : '',
                  ]"
                >
                  <Label text="📱" class="text-2xl text-center" />
                </GridLayout>
                <Label
                  text="Electronics"
                  :class="[
                    'text-caption font-bold',
                    selectedCategory === 'Electronics'
                      ? 'text-accent font-extrabold'
                      : 'text-ink',
                  ]"
                />
              </StackLayout>

              <StackLayout
                col="2"
                class="items-center"
                @tap="selectCategory('Shoes')"
              >
                <GridLayout
                  :class="[
                    'category-circle mb-2',
                    selectedCategory === 'Shoes'
                      ? 'active-category-circle'
                      : '',
                  ]"
                >
                  <Label text="👟" class="text-2xl text-center" />
                </GridLayout>
                <Label
                  text="Shoes"
                  :class="[
                    'text-caption font-bold',
                    selectedCategory === 'Shoes'
                      ? 'text-accent font-extrabold'
                      : 'text-ink',
                  ]"
                />
              </StackLayout>

              <StackLayout
                col="3"
                class="items-center"
                @tap="selectCategory('Watch')"
              >
                <GridLayout
                  :class="[
                    'category-circle mb-2',
                    selectedCategory === 'Watch'
                      ? 'active-category-circle'
                      : '',
                  ]"
                >
                  <Label text="⌚" class="text-2xl text-center" />
                </GridLayout>
                <Label
                  text="Watch"
                  :class="[
                    'text-caption font-bold',
                    selectedCategory === 'Watch'
                      ? 'text-accent font-extrabold'
                      : 'text-ink',
                  ]"
                />
              </StackLayout>
            </GridLayout>
          </StackLayout>

          <!-- Flash Sale Section -->
          <StackLayout class="mx-7 mt-8">
            <!-- Title & Dynamic Real-time ticking Countdown -->
            <GridLayout columns="*, auto" class="mb-4 items-center">
              <Label col="0" text="Flash Sale" class="section-title text-ink" />
              <StackLayout
                col="1"
                orientation="horizontal"
                verticalAlignment="middle"
              >
                <Label
                  text="Closing in : "
                  class="text-body-sm text-graphite font-bold mr-1"
                />
                <Label :text="formattedHours" class="timer-box" />
                <Label text=":" class="timer-colon" />
                <Label :text="formattedMinutes" class="timer-box" />
                <Label text=":" class="timer-colon" />
                <Label :text="formattedSeconds" class="timer-box" />
              </StackLayout>
            </GridLayout>

            <!-- Horizontal Tags Scroll for quick category filter -->
            <ScrollView
              orientation="horizontal"
              scrollBarIndicatorVisible="false"
              class="mb-5"
            >
              <StackLayout orientation="horizontal" class="h-10">
                <Button
                  text="All"
                  :class="[
                    'tag-btn mr-2',
                    selectedCategory === 'All'
                      ? 'active-tag-btn'
                      : 'inactive-tag-btn',
                  ]"
                  @tap="selectCategory('All')"
                />
                <Button
                  text="Clothes"
                  :class="[
                    'tag-btn mr-2',
                    selectedCategory === 'Clothes'
                      ? 'active-tag-btn'
                      : 'inactive-tag-btn',
                  ]"
                  @tap="selectCategory('Clothes')"
                />
                <Button
                  text="Electronics"
                  :class="[
                    'tag-btn mr-2',
                    selectedCategory === 'Electronics'
                      ? 'active-tag-btn'
                      : 'inactive-tag-btn',
                  ]"
                  @tap="selectCategory('Electronics')"
                />
                <Button
                  text="Shoes"
                  :class="[
                    'tag-btn mr-2',
                    selectedCategory === 'Shoes'
                      ? 'active-tag-btn'
                      : 'inactive-tag-btn',
                  ]"
                  @tap="selectCategory('Shoes')"
                />
                <Button
                  text="Watch"
                  :class="[
                    'tag-btn mr-2',
                    selectedCategory === 'Watch'
                      ? 'active-tag-btn'
                      : 'inactive-tag-btn',
                  ]"
                  @tap="selectCategory('Watch')"
                />
              </StackLayout>
            </ScrollView>

            <!-- Dynamic 2-Column Product Grid with native spaces (No touches overlap) -->
            <StackLayout class="w-full">
              <GridLayout
                v-for="(row, rowIndex) in productRows"
                :key="rowIndex"
                columns="*, 16, *"
                class="mb-4"
              >
                <!-- Left Column Card -->
                <StackLayout col="0" class="product-card" v-if="row.item1">
                  <GridLayout class="product-img-container mb-3">
                    <Label
                      :text="row.item1.icon"
                      class="text-5xl text-center"
                    />
                  </GridLayout>
                  <Label
                    :text="row.item1.name"
                    class="product-title font-bold mb-1"
                  />
                  <Label
                    :text="'★ ' + row.item1.rating"
                    class="text-caption text-graphite mb-2"
                  />
                  <GridLayout columns="*, auto" class="items-center">
                    <Label
                      col="0"
                      :text="'$' + row.item1.price.toFixed(2)"
                      class="product-price font-bold"
                    />
                    <!-- Clickable favorite heart -->
                    <Label
                      col="1"
                      :text="row.item1.isFavorite ? '❤️' : '♡'"
                      :class="[
                        'text-lg',
                        row.item1.isFavorite ? 'text-accent' : 'text-graphite',
                      ]"
                      @tap="toggleFavorite(row.item1.id)"
                    />
                  </GridLayout>
                </StackLayout>

                <!-- Spacing Column (Guarantees perfect gaps) -->
                <GridLayout col="1" />

                <!-- Right Column Card -->
                <StackLayout col="2" class="product-card" v-if="row.item2">
                  <GridLayout class="product-img-container mb-3">
                    <Label
                      :text="row.item2.icon"
                      class="text-5xl text-center"
                    />
                  </GridLayout>
                  <Label
                    :text="row.item2.name"
                    class="product-title font-bold mb-1"
                  />
                  <Label
                    :text="'★ ' + row.item2.rating"
                    class="text-caption text-graphite mb-2"
                  />
                  <GridLayout columns="*, auto" class="items-center">
                    <Label
                      col="0"
                      :text="'$' + row.item2.price.toFixed(2)"
                      class="product-price font-bold"
                    />
                    <Label
                      col="1"
                      :text="row.item2.isFavorite ? '❤️' : '♡'"
                      :class="[
                        'text-lg',
                        row.item2.isFavorite ? 'text-accent' : 'text-graphite',
                      ]"
                      @tap="toggleFavorite(row.item2.id)"
                    />
                  </GridLayout>
                </StackLayout>
              </GridLayout>

              <!-- Loading spinner indicator for Infinite Scroll -->
              <ActivityIndicator
                v-if="loadedCount < filteredProducts.length"
                busy="true"
                class="my-4 text-accent"
              />
            </StackLayout>
          </StackLayout>
        </StackLayout>
      </ScrollView>

      <!-- Bottom Navigation Bar (Sticky white bar, perfectly centered and raised above safe area) -->
      <GridLayout row="2" class="bottom-nav border-t border-silver-mist">
        <GridLayout
          columns="*, *, *, *, *"
          class="w-full text-center items-center"
        >
          <StackLayout col="0">
            <Label text="🏠" class="text-xl mx-auto mb-1 text-accent" />
            <Label text="Home" class="nav-text text-accent font-bold" />
          </StackLayout>
          <StackLayout col="1">
            <Label text="♡" class="text-xl mx-auto mb-1 text-graphite" />
            <Label text="Wishlist" class="nav-text text-graphite font-medium" />
          </StackLayout>
          <StackLayout col="2">
            <Label text="🛍️" class="text-xl mx-auto mb-1 text-graphite" />
            <Label text="Cart" class="nav-text text-graphite font-medium" />
          </StackLayout>
          <StackLayout col="3">
            <Label text="💬" class="text-xl mx-auto mb-1 text-graphite" />
            <Label text="Chat" class="nav-text text-graphite font-medium" />
          </StackLayout>
          <StackLayout col="4">
            <Label text="👤" class="text-xl mx-auto mb-1 text-graphite" />
            <Label text="Profile" class="nav-text text-graphite font-medium" />
          </StackLayout>
        </GridLayout>
      </GridLayout>
    </GridLayout>
  </Page>
</template>

<style scoped>
/* Scoped styles to ensure premium Apple Style aesthetics + Coral Red theme */

.red-header {
  background-color: #ff3b30;
  border-bottom-left-radius: 36;
  border-bottom-right-radius: 36;
}

.android-header {
  padding-top: 28; /* Beautiful top padding to prevent clipping on Android */
}

.ios-header {
  padding-top: 6; /* Sleek padding for iOS status bar notch */
}

.text-snow-opaque {
  color: rgba(255, 255, 255, 0.76);
}

.notification-badge-container {
  background-color: rgba(255, 255, 255, 0.2);
  border-radius: 20;
  width: 40;
  height: 40;
  align-items: center;
  justify-content: center;
  position: relative;
}

.badge-dot {
  width: 8;
  height: 8;
  background-color: #ffffff;
  border-radius: 4;
  position: absolute;
  top: 10;
  right: 10;
}

.search-input-container {
  background-color: #ffffff;
  border-radius: 24;
  height: 48;
  align-items: center;
  margin-right: 10;
}

.search-textfield {
  font-family: system;
  font-size: 16;
  border-width: 0;
  background-color: transparent;
  placeholder-color: #a8a8a8;
}

.filter-btn-container {
  background-color: #ffffff;
  border-radius: 12;
  width: 48;
  height: 48;
  align-items: center;
  justify-content: center;
}

.text-accent {
  color: #ff3b30;
}

.section-title {
  font-family: system;
  font-size: 20;
  font-weight: 700;
}

.banner-badge {
  background-color: #ffffff;
  color: #1d1d1f;
  font-size: 11;
  border-radius: 10;
  padding: 4 10;
  align-self: flex-start;
  margin-bottom: 8;
}

.banner-title {
  font-family: system;
  font-size: 24;
  color: #ffffff;
}

.banner-subtitle {
  font-family: system;
  font-size: 16;
  color: #ffffff;
}

.claim-btn {
  background-color: #ff3b30;
  color: #ffffff;
  font-family: system;
  font-size: 13;
  border-radius: 16;
  padding: 6 18;
  horizontal-alignment: right;
  vertical-alignment: bottom;
}

.banner-dot {
  width: 6;
  height: 6;
  border-radius: 3;
}

.active-banner-dot {
  background-color: #ff3b30;
  width: 14; /* active dash effect */
}

.inactive-banner-dot {
  background-color: #d2d2d7;
  opacity: 0.6;
}

.category-circle {
  background-color: #fff0f0; /* Soft warm pink-red category backgrounds */
  border-radius: 28;
  width: 56;
  height: 56;
  align-items: center;
  justify-content: center;
  border-width: 1.5;
  border-color: transparent;
}

.active-category-circle {
  border-color: #ff3b30;
  background-color: #ffe5e5;
}

.timer-box {
  background-color: #ff3b30;
  color: #ffffff;
  font-family: system;
  font-size: 12;
  font-weight: bold;
  border-radius: 4;
  padding: 2 6;
  text-align: center;
}

.timer-colon {
  color: #ff3b30;
  font-weight: bold;
  font-size: 12;
  margin-left: 2;
  margin-right: 2;
  vertical-align: middle;
}

.tag-btn {
  font-family: system;
  font-size: 14;
  border-radius: 20;
  padding: 4 18;
  height: 38;
}

.active-tag-btn {
  background-color: #ff3b30;
  color: #ffffff;
  font-weight: bold;
}

.inactive-tag-btn {
  background-color: #ffffff;
  color: #1d1d1f;
  border-width: 1;
  border-color: #e8e8ed;
}

.product-card {
  background-color: #ffffff;
  border-radius: 28; /* Signature Apple card radius */
  padding: 14;
  margin-bottom: 8;
  margin-left: 4;
  margin-right: 4;
}

.product-img-container {
  background-color: #f5f5f7;
  border-radius: 20;
  height: 140;
  align-items: center;
  justify-content: center;
}

.product-title {
  font-family: system;
  font-size: 16;
  color: #1d1d1f;
}

.product-price {
  font-family: system;
  font-size: 17;
  color: #1d1d1f;
}

.bottom-nav {
  background-color: #ffffff;
  vertical-alignment: bottom;
  border-top-left-radius: 28;
  border-top-right-radius: 28;
  padding-top: 16; /* Provides high-quality, spacious padding away from top rounded border */
  padding-bottom: 16; /* Auto-extends and fills all bottom safe area boundary elegantly */
}

.nav-text {
  font-family: system;
  font-size: 10;
}
</style>
