(function(){
  const STORAGE_KEY = 'admin_name';

  function getAdminName(){
    try { return localStorage.getItem(STORAGE_KEY) || ''; } catch(e) { return ''; }
  }
  function setAdminName(name){
    try { if(name) localStorage.setItem(STORAGE_KEY, name); } catch(e) {}
  }
  function clearAdminName(){
    try { localStorage.removeItem(STORAGE_KEY); } catch(e) {}
  }

  function onDomReady(fn){
    if(document.readyState === 'loading') document.addEventListener('DOMContentLoaded', fn);
    else fn();
  }

  onDomReady(function(){
    // Index/dashboard welcome injection
    const welcomeEl = document.querySelector('[data-welcome]');
    if (welcomeEl) {
      const name = getAdminName();
      if (name) {
        welcomeEl.textContent = 'Welcome, ' + name;
      }
    }

    // Login form handler
    const loginForm = document.querySelector('[data-login-form]');
    if (loginForm) {
      loginForm.addEventListener('submit', function(ev){
        ev.preventDefault();
        const nameInput = loginForm.querySelector('[name="name"]');
        const emailInput = loginForm.querySelector('[name="email"]');
        const name = (nameInput && nameInput.value.trim()) || (emailInput && emailInput.value.split('@')[0]) || '';
        if (name) setAdminName(name);
        window.location.href = '../index.html';
      });
    }

    // Register form handler
    const registerForm = document.querySelector('[data-register-form]');
    if (registerForm) {
      registerForm.addEventListener('submit', function(ev){
        ev.preventDefault();
        const nameInput = registerForm.querySelector('[name="name"]');
        const name = nameInput ? nameInput.value.trim() : '';
        if (name) setAdminName(name);
        window.location.href = 'login.html';
      });
    }

    // Logout clear
    const logoutEl = document.querySelector('[data-logout]');
    if (logoutEl) {
      clearAdminName();
    }
  });
})();
