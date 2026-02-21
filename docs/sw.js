// sw.js - Service Worker for SimCity 3000 Web Loader
const CACHE_NAME = 'sc3u-v1';
const ASSETS = [
  './',
  './index.html',
  './style.css',
  './libv86.js',
  './v86.wasm',
  './bios/seabios.bin',
  './bios/vgabios.bin'
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => cache.addAll(ASSETS))
  );
});

self.addEventListener('fetch', (event) => {
  event.respondWith(
    caches.match(event.request).then((response) => {
      return response || fetch(event.request);
    })
  );
});
