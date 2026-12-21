/* In-browser inference bridge for DentaScan AI.
   Runs the exported EfficientNet-B0 ONNX model with ONNX Runtime Web.
   window.dentalPredict(dataUrl) -> Promise<JSON string {probs:[...]}> */
(function () {
  var MODEL_URL = 'models/dental/dental.onnx';
  var SIZE = 224;
  var MEAN = [0.485, 0.456, 0.406];
  var STD = [0.229, 0.224, 0.225];
  var sessionPromise = null;

  ort.env.wasm.numThreads = 1;
  ort.env.wasm.wasmPaths = new URL('vendor/', document.baseURI).href;

  function loadSession() {
    if (!sessionPromise) {
      // Never let the UI sit on "جارٍ التحليل" forever: if the runtime cannot
      // start within 90s, fail with a message the app can show.
      sessionPromise = Promise.race([
        ort.InferenceSession.create(MODEL_URL, {
          executionProviders: ['wasm'],
          graphOptimizationLevel: 'all'
        }),
        new Promise(function (_, reject) {
          setTimeout(function () { reject(new Error('انتهت مهلة تحميل الموديل')); }, 90000);
        })
      ]).catch(function (e) { sessionPromise = null; throw e; });
    }
    return sessionPromise;
  }

  function loadImage(src) {
    return new Promise(function (resolve, reject) {
      var img = new Image();
      img.onload = function () { resolve(img); };
      img.onerror = function () { reject(new Error('could not read the image')); };
      img.src = src;
    });
  }

  window.dentalPredict = async function (dataUrl) {
    try {
      var session = await loadSession();
      var img = await loadImage(dataUrl);
      var canvas = document.createElement('canvas');
      canvas.width = SIZE;
      canvas.height = SIZE;
      var ctx = canvas.getContext('2d');
      ctx.drawImage(img, 0, 0, SIZE, SIZE);
      var pixels = ctx.getImageData(0, 0, SIZE, SIZE).data;

      var input = new Float32Array(3 * SIZE * SIZE);
      var plane = SIZE * SIZE;
      for (var i = 0; i < plane; i++) {
        var r = pixels[i * 4] / 255;
        var g = pixels[i * 4 + 1] / 255;
        var b = pixels[i * 4 + 2] / 255;
        input[i] = (r - MEAN[0]) / STD[0];
        input[plane + i] = (g - MEAN[1]) / STD[1];
        input[2 * plane + i] = (b - MEAN[2]) / STD[2];
      }

      var tensor = new ort.Tensor('float32', input, [1, 3, SIZE, SIZE]);
      var output = await session.run({ input: tensor });
      var logits = Array.prototype.slice.call(output.logits.data);
      var max = Math.max.apply(null, logits);
      var exps = logits.map(function (v) { return Math.exp(v - max); });
      var sum = exps.reduce(function (a, b) { return a + b; }, 0);
      var probs = exps.map(function (v) { return v / sum; });
      var boot = document.getElementById('boot');
      if (boot) { boot.remove(); }
      if (window.FB && window.FB.saveScan) { window.FB.saveScan({ probs: probs }); }
      return JSON.stringify({ probs: probs });
    } catch (e) {
      return JSON.stringify({ error: String((e && e.message) || e) });
    }
  };
})();
