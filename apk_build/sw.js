// 幸运抽奖 PWA Service Worker
// 支持离线使用和缓存管理

const CACHE_NAME = 'lucky-draw-v1.0.0';
const urlsToCache = [
  './',
  './test_flutter.html',
  './manifest.json',
  './icon-16.png',
  './icon-32.png', 
  './icon-192.png',
  './icon-512.png'
];

// 安装 Service Worker
self.addEventListener('install', function(event) {
  console.log('Service Worker 安装中...');
  
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then(function(cache) {
        console.log('缓存文件中...');
        return cache.addAll(urlsToCache);
      })
      .catch(function(error) {
        console.log('缓存失败:', error);
        // 即使缓存失败也继续安装
        return Promise.resolve();
      })
  );
});

// 激活 Service Worker
self.addEventListener('activate', function(event) {
  console.log('Service Worker 激活中...');
  
  event.waitUntil(
    caches.keys().then(function(cacheNames) {
      return Promise.all(
        cacheNames.map(function(cacheName) {
          // 删除旧版本的缓存
          if (cacheName !== CACHE_NAME) {
            console.log('删除旧缓存:', cacheName);
            return caches.delete(cacheName);
          }
        })
      );
    })
  );
});

// 拦截网络请求
self.addEventListener('fetch', function(event) {
  event.respondWith(
    caches.match(event.request)
      .then(function(response) {
        // 如果缓存中有该请求，则返回缓存的版本
        if (response) {
          return response;
        }

        // 否则发起网络请求
        return fetch(event.request).catch(function() {
          // 网络请求失败时的备用响应
          if (event.request.destination === 'document') {
            return caches.match('./test_flutter.html');
          }
        });
      })
  );
});

// 消息处理
self.addEventListener('message', function(event) {
  if (event.data && event.data.type === 'SKIP_WAITING') {
    self.skipWaiting();
  }
});

// 推送通知支持 (可选)
self.addEventListener('push', function(event) {
  if (event.data) {
    const options = {
      body: event.data.text(),
      icon: './icon-192.png',
      badge: './icon-192.png',
      vibrate: [100, 50, 100],
      data: {
        dateOfArrival: Date.now(),
        primaryKey: 1
      },
      actions: [
        {
          action: 'explore', 
          title: '开始抽奖',
          icon: './icon-192.png'
        },
        {
          action: 'close', 
          title: '关闭',
          icon: './icon-192.png'
        }
      ]
    };
    
    event.waitUntil(
      self.registration.showNotification('幸运抽奖', options)
    );
  }
});

// 通知点击处理
self.addEventListener('notificationclick', function(event) {
  event.notification.close();
  
  if (event.action === 'explore') {
    // 打开应用
    event.waitUntil(
      clients.openWindow('./')
    );
  }
});

console.log('幸运抽奖 Service Worker 加载完成');