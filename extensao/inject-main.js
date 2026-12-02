// Injeta page-hook.js no contexto MAIN da página em document_start (usado no MV2 do Firefox/Zen)
(() => {
  try {
    const s = document.createElement('script');
    s.src = chrome.runtime.getURL('page-hook.js');
    s.async = false;
    s.onload = () => s.remove();
    (document.head || document.documentElement).appendChild(s);
  } catch {}
})();
