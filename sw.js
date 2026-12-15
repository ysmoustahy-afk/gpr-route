const C='gpr-route-v1',A=['./','index.html','manifest.webmanifest','icon.svg','leaflet.css','leaflet.js'];
self.addEventListener('install',e=>{e.waitUntil(caches.open(C).then(c=>c.addAll(A)).then(()=>self.skipWaiting()))});
self.addEventListener('activate',e=>{e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x!==C).map(x=>caches.delete(x)))).then(()=>self.clients.claim()))});
self.addEventListener('fetch',e=>{const u=new URL(e.request.url);
 if(u.hostname.includes('nominatim')||u.hostname.includes('osrm'))return;
 if(u.hostname==='tile.openstreetmap.org'){e.respondWith(caches.open('tiles').then(c=>c.match(e.request).then(r=>r||fetch(e.request).then(n=>{c.put(e.request,n.clone());return n}))));return}
 e.respondWith(caches.match(e.request).then(r=>r||fetch(e.request)))});
