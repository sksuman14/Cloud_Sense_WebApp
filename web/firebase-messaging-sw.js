// Firebase Cloud Messaging Service Worker for Background & Closed-App Notifications
importScripts('https://www.gstatic.com/firebasejs/10.14.1/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.14.1/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: "AIzaSyC8VgXQxru1bzlbLTUvOc4o490gxDc_MDQ",
  authDomain: "cloudsense-cba8a.firebaseapp.com",
  projectId: "cloudsense-cba8a",
  storageBucket: "cloudsense-cba8a.firebasestorage.app",
  messagingSenderId: "209940213885",
  appId: "1:209940213885:web:1b68309df786c4c30fc114",
  measurementId: "G-HMXS0HV32J"
});

const messaging = firebase.messaging();

// Handles push notifications when the web app is in the background or completely closed
messaging.onBackgroundMessage(function (payload) {
  const notif = payload.notification || {};
  const data = payload.data || {};
  const title = notif.title || data.title || 'Cloud Sense Alert';
  const body = notif.body || data.body || 'New station alert received.';

  const options = {
    body: body,
    icon: '/favicon.png',
    badge: '/favicon.png',
    tag: data.notificationId || data.alertType || 'cloudsense-alert',
    renotify: true,
    requireInteraction: (data.severity === 'CRITICAL'),
    data: data,
  };

  return self.registration.showNotification(title, options);
});

// Deep-link to Device Health Status when user clicks the OS notification
self.addEventListener('notificationclick', function (event) {
  event.notification.close();
  const data = (event.notification && event.notification.data) || {};
  const targetPath = data.alertType ? '/admin/health' : '/home';

  event.waitUntil(
    clients.matchAll({ type: 'window', includeUncontrolled: true }).then(function (clientList) {
      for (let i = 0; i < clientList.length; i++) {
        const client = clientList[i];
        if ('focus' in client) {
          return client.focus();
        }
      }
      if (clients.openWindow) {
        return clients.openWindow(targetPath);
      }
    })
  );
});
