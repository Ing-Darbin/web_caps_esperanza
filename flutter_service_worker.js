'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"flutter.js": "888483df48293866f9f41d3d9274a779",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"manifest.json": "4108170102ad706e4c79e52ef7e60cba",
"index.html": "bbbb8e7a9d1c9a921a658a88af0b30a7",
"/": "bbbb8e7a9d1c9a921a658a88af0b30a7",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/AssetManifest.bin.json": "4d811ab458bcc0e1390ff3f36e6d0f3f",
"assets/assets/images/localizacion.png": "01544d24d807919d30aaa265e6060813",
"assets/assets/images/correo.png": "a1adc32d1909c406a58ee7fb573e89b4",
"assets/assets/images/busqueda.png": "d638f6077802ba4730da72e1b18b8e15",
"assets/assets/images/servicios.png": "9535131b0eca529ada654062bd27d466",
"assets/assets/images/facebook.png": "cda4302d0f1ed1a978d8ad316f605a85",
"assets/assets/images/telefono.png": "ddbc22681a6fb82cea8cc7ca96e346ed",
"assets/assets/images/abastecimiento.png": "ad1416b0ef47311c66f815410e8eb173",
"assets/assets/images/whatsapp.png": "a76c7ecf33677bbea63e87941c57b9a1",
"assets/assets/images/HIstoria.png": "7ff9ab7fe23acb86b736301b9031160a",
"assets/assets/images/reconecciones.png": "51764b54e48b367a903e006cc2286f87",
"assets/assets/images/conoce%2520a%2520la%2520comunidad%2520las%2520merceditas.png": "b4c627d9a2c40825d2a2fd9792cbbe95",
"assets/assets/images/francisco%2520silva.png": "e1ea12e1a1d7fbc87d5a0e6646be7c75",
"assets/assets/images/mantenimiento.png": "f860fb0c09e50b734e7e9eb937c40e8e",
"assets/assets/images/mision.png": "531e0bab4bc6681c759691a4c57d398e",
"assets/assets/images/nuestros%2520logros.png": "269e21eb641a5dba8e6019c30899af12",
"assets/assets/images/covertura.png": "c31d5d0e718a0a3ebb8b8352fc0cb740",
"assets/assets/images/ariel%2520ramirez.png": "5d483b4fcf8a8ebd0c29462c20da02f1",
"assets/assets/images/blog.png": "949d09fe3d1ee28a1c4d90eb02d4eb30",
"assets/assets/images/santiago%2520salgado.png": "631a7cf3adac3e6cf77f6692b104387b",
"assets/assets/images/inicio.png": "4f078c871c306e99e984b2d0d71f911d",
"assets/assets/images/contacto.png": "e7143f22fa463e420363bec4806fada6",
"assets/assets/images/reparaciones.png": "095fa3659a49f7fa7d8a35e2cf7385de",
"assets/assets/images/un%2520gran%2520impacto.png": "9023209c36ca732cd396055fe7d9d464",
"assets/assets/images/logo.png": "24e91f0b073a3c7086bcf13224870172",
"assets/assets/images/sectores%2520atendido.png": "d941b64f73fddec9d4f9dcc7e4468c6d",
"assets/assets/images/nuestros%2520valores.png": "ed187ed2a70cb6ddff30a306c8a5925b",
"assets/assets/images/sectores.png": "4f42b3b34c8c5083c8968685455e2131",
"assets/assets/images/acerca%2520de.png": "28149122580050c9c13af06ee2c634e8",
"assets/assets/images/conoce%2520nuestro%2520equipo.png": "00d44ee0d3a0e311f53e88beca77c29f",
"assets/assets/images/napoleon%2520ramirez.png": "f5bf93d3c786e9616326af91c06c5451",
"assets/assets/images/lista-sectores.png": "a31d6e007f807f6bf9393d023c965d02",
"assets/assets/images/Horario%2520de%2520atencion.png": "4d7b70db2686112701c997cda413d947",
"assets/assets/images/mapa_ubicacion.png": "159ed037363ab04ba0a0e034a74926b4",
"assets/assets/images/5%2520tips%2520para%2520ahorrar%2520agua.png": "7b76fa6e9a71411c3500c8bf3e159ac0",
"assets/assets/images/modesto%2520hernandez.png": "cf5fd0e73e8c4bf44bbbc030952e5bce",
"assets/assets/images/tanque.png": "4256e8e0ed1a988cf625c9918f1fea67",
"assets/assets/images/servicios%2520que%2520ofrecemos.png": "db65d85d21ca406af5703bdefdd616b3",
"assets/assets/images/conecciones.png": "85e63c1b29101c99d9abf3b893dc9b80",
"assets/assets/images/fondo.png": "237c20e4f9befe768b036d3641ced959",
"assets/fonts/MaterialIcons-Regular.otf": "cd3f0544c6a751c7ecad77691b36624a",
"assets/NOTICES": "59ae89279d46017322f7fd488140e7b9",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/AssetManifest.bin": "72a7d1daa09b08a3f44a9f706a72595d",
"assets/AssetManifest.json": "85040eb0b8698c7d013eb152f16ad921",
"canvaskit/chromium/canvaskit.wasm": "24c77e750a7fa6d474198905249ff506",
"canvaskit/chromium/canvaskit.js": "5e27aae346eee469027c80af0751d53d",
"canvaskit/chromium/canvaskit.js.symbols": "193deaca1a1424049326d4a91ad1d88d",
"canvaskit/skwasm_heavy.wasm": "8034ad26ba2485dab2fd49bdd786837b",
"canvaskit/skwasm_heavy.js.symbols": "3c01ec03b5de6d62c34e17014d1decd3",
"canvaskit/skwasm.js": "1ef3ea3a0fec4569e5d531da25f34095",
"canvaskit/canvaskit.wasm": "07b9f5853202304d3b0749d9306573cc",
"canvaskit/skwasm_heavy.js": "413f5b2b2d9345f37de148e2544f584f",
"canvaskit/canvaskit.js": "140ccb7d34d0a55065fbd422b843add6",
"canvaskit/skwasm.wasm": "264db41426307cfc7fa44b95a7772109",
"canvaskit/canvaskit.js.symbols": "58832fbed59e00d2190aa295c4d70360",
"canvaskit/skwasm.js.symbols": "0088242d10d7e7d6d2649d1fe1bda7c1",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter_bootstrap.js": "ef1adb5d4d9ccf8f220b197d15db4c6e",
"version.json": "cd00978883db5a9778c345bf253358d5",
"main.dart.js": "53c34a76921b8157710af642c7c27269"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
