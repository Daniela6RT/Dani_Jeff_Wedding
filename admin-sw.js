// Service worker del panel (solo /admin…): muestra los avisos push y, al tocarlos, abre el panel.
// No guarda nada en caché: el panel siempre se carga fresco.
self.addEventListener('install', function(){ self.skipWaiting(); });
self.addEventListener('activate', function(event){ event.waitUntil(self.clients.claim()); });

self.addEventListener('push', function(event){
  var aviso = { title: 'Boda Dani & Jeff', body: '', url: '/admin.html', tag: 'boda' };
  try { aviso = Object.assign(aviso, event.data.json()); }
  catch(e){ if(event.data) aviso.body = event.data.text(); }
  event.waitUntil(self.registration.showNotification(aviso.title, {
    body: aviso.body,
    tag: aviso.tag,
    icon: '/img/panel-192.png',
    badge: '/img/panel-192.png',
    data: { url: aviso.url },
  }));
});

self.addEventListener('notificationclick', function(event){
  event.notification.close();
  var url = new URL((event.notification.data && event.notification.data.url) || '/admin.html', self.location.origin).href;
  event.waitUntil(self.clients.matchAll({ type: 'window', includeUncontrolled: true }).then(function(ventanas){
    for(var i = 0; i < ventanas.length; i++){
      if('focus' in ventanas[i]) return ventanas[i].focus();
    }
    return self.clients.openWindow(url);
  }));
});
