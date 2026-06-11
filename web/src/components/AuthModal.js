import { loginWithTMDb, loginAsGuest, logout, isLoggedIn, getStoredUsername, getAuthType } from '../utils/tmdbAuth.js';

const MODAL_ID = 'auth-modal';
const OVERLAY_ID = 'auth-overlay';

function escapeText(value = '') {
    return String(value)
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#39;');
}

function createModalHTML() {
    return `
    <div id="${OVERLAY_ID}" class="auth-overlay"></div>
    <div id="${MODAL_ID}" class="auth-modal" role="dialog" aria-modal="true" aria-labelledby="auth-modal-title">
        <button id="auth-modal-close" class="auth-modal-close" type="button" aria-label="Close">&times;</button>
        <h2 id="auth-modal-title" class="auth-modal-title">Sign in to Movie Tracker</h2>
        <p class="auth-modal-subtitle">Use your TMDb account or continue as guest</p>

        <form id="auth-form" class="auth-form" novalidate>
            <label class="auth-label" for="auth-username">TMDb Username</label>
            <input id="auth-username" class="auth-input" type="text" placeholder="Enter TMDb username" autocomplete="username" />

            <label class="auth-label" for="auth-password">Password</label>
            <input id="auth-password" class="auth-input" type="password" placeholder="Enter password" autocomplete="current-password" />

            <p id="auth-error" class="auth-error hidden"></p>

            <button id="auth-submit" class="auth-btn-primary" type="submit">Sign In</button>
        </form>

        <div class="auth-divider"><span>or</span></div>

        <button id="auth-guest-btn" class="auth-btn-guest" type="button">Continue as Guest</button>

        <p class="auth-modal-note">
            Don't have a TMDb account?
            <a href="https://www.themoviedb.org/signup" target="_blank" rel="noreferrer">Create one free</a>
        </p>
    </div>
    `;
}

function injectModal() {
    if (document.getElementById(MODAL_ID)) return;
    const wrapper = document.createElement('div');
    wrapper.innerHTML = createModalHTML();
    document.body.appendChild(wrapper.firstElementChild);
    document.body.appendChild(wrapper.lastElementChild);
}

export function openAuthModal() {
    injectModal();
    document.getElementById(OVERLAY_ID)?.classList.add('open');
    document.getElementById(MODAL_ID)?.classList.add('open');
    document.getElementById('auth-username')?.focus();
    bindModalEvents();
}

export function closeAuthModal() {
    document.getElementById(OVERLAY_ID)?.classList.remove('open');
    document.getElementById(MODAL_ID)?.classList.remove('open');
    clearError();
}

function showError(msg) {
    const el = document.getElementById('auth-error');
    if (!el) return;
    el.textContent = msg;
    el.classList.remove('hidden');
}

function clearError() {
    const el = document.getElementById('auth-error');
    if (!el) return;
    el.textContent = '';
    el.classList.add('hidden');
}

function setLoading(loading) {
    const btn = document.getElementById('auth-submit');
    const guestBtn = document.getElementById('auth-guest-btn');
    if (btn) {
        btn.disabled = loading;
        btn.textContent = loading ? 'Signing in…' : 'Sign In';
    }
    if (guestBtn) guestBtn.disabled = loading;
}

let eventsBound = false;

function bindModalEvents() {
    if (eventsBound) return;
    eventsBound = true;

    document.getElementById('auth-modal-close')?.addEventListener('click', closeAuthModal);
    document.getElementById(OVERLAY_ID)?.addEventListener('click', closeAuthModal);

    document.getElementById('auth-form')?.addEventListener('submit', async (e) => {
        e.preventDefault();
        clearError();

        const username = document.getElementById('auth-username')?.value.trim();
        const password = document.getElementById('auth-password')?.value;

        if (!username || !password) {
            showError('Please enter both username and password.');
            return;
        }

        setLoading(true);
        try {
            await loginWithTMDb(username, password);
            closeAuthModal();
            onAuthSuccess();
        } catch (err) {
            showError(err.message || 'Login failed. Please check your credentials.');
        } finally {
            setLoading(false);
        }
    });

    document.getElementById('auth-guest-btn')?.addEventListener('click', async () => {
        setLoading(true);
        try {
            await loginAsGuest();
            closeAuthModal();
            onAuthSuccess();
        } catch (err) {
            showError('Failed to start guest session. Please try again.');
        } finally {
            setLoading(false);
        }
    });
}

export function updateProfileUI() {
    const usernameEl = document.getElementById('profile-username');
    const loginBtn = document.getElementById('login-username-btn');

    if (isLoggedIn()) {
        const name = getStoredUsername() || 'Guest';
        const type = getAuthType();
        if (usernameEl) usernameEl.textContent = escapeText(name);
        if (loginBtn) {
            loginBtn.textContent = 'Log out';
            loginBtn.onclick = async () => {
                await logout();
                updateProfileUI();
            };
        }
    } else {
        if (usernameEl) usernameEl.textContent = 'Guest';
        if (loginBtn) {
            loginBtn.textContent = 'Sign in';
            loginBtn.onclick = openAuthModal;
        }
    }
}

function onAuthSuccess() {
    updateProfileUI();
    eventsBound = false;
}
