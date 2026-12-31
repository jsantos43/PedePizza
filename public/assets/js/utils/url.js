// Raiz do site a partir do local deste arquivo (assets/js/utils/url.js),
// para funcionar também em um subcaminho, ex: meudominio.com/pedepizza
const url = new URL('../../..', import.meta.url).href.replace(/\/$/, '');

export default url;
