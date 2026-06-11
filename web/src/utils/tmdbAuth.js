const API_KEY = '6361ea894fe344464a169746a055ea7f';
const BASE_URL = 'https://api.themoviedb.org/3';

const SESSION_KEY = 'tmdb-session-id';
const GUEST_SESSION_KEY = 'tmdb-guest-session';
const USERNAME_KEY = 'tmdb-username';
const AUTH_TYPE_KEY = 'tmdb-auth-type';

export function getSessionId() {
    return localStorage.getItem(SESSION_KEY) || null;
}

export function getGuestSession() {
    try {
        return JSON.parse(localStorage.getItem(GUEST_SESSION_KEY) || 'null');
    } catch {
        return null;
    }
}

export function getAuthType() {
    return localStorage.getItem(AUTH_TYPE_KEY) || null;
}

export function getStoredUsername() {
    return localStorage.getItem(USERNAME_KEY) || null;
}

export function isLoggedIn() {
    const type = getAuthType();
    if (type === 'tmdb') return !!getSessionId();
    if (type === 'guest') {
        const guest = getGuestSession();
        if (!guest) return false;
        return new Date(guest.expires_at) > new Date();
    }
    return false;
}

function saveSession(sessionId, username) {
    localStorage.setItem(SESSION_KEY, sessionId);
    localStorage.setItem(USERNAME_KEY, username);
    localStorage.setItem(AUTH_TYPE_KEY, 'tmdb');
}

function saveGuestSession(guestSession) {
    localStorage.setItem(GUEST_SESSION_KEY, JSON.stringify(guestSession));
    localStorage.setItem(USERNAME_KEY, 'Guest');
    localStorage.setItem(AUTH_TYPE_KEY, 'guest');
}

export function clearSession() {
    localStorage.removeItem(SESSION_KEY);
    localStorage.removeItem(GUEST_SESSION_KEY);
    localStorage.removeItem(USERNAME_KEY);
    localStorage.removeItem(AUTH_TYPE_KEY);
}

async function getRequestToken() {
    const res = await fetch(`${BASE_URL}/authentication/token/new?api_key=${API_KEY}`);
    if (!res.ok) throw new Error('Failed to get request token');
    const data = await res.json();
    if (!data.success) throw new Error('TMDb returned failure on token request');
    return data.request_token;
}

async function validateWithLogin(requestToken, username, password) {
    const res = await fetch(
        `${BASE_URL}/authentication/token/validate_with_login?api_key=${API_KEY}`,
        {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ username, password, request_token: requestToken }),
        }
    );
    const data = await res.json();
    if (!res.ok || !data.success) {
        throw new Error(data.status_message || 'Invalid username or password');
    }
    return data.request_token;
}

async function createSession(validatedToken) {
    const res = await fetch(
        `${BASE_URL}/authentication/session/new?api_key=${API_KEY}`,
        {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ request_token: validatedToken }),
        }
    );
    const data = await res.json();
    if (!res.ok || !data.success) throw new Error('Failed to create session');
    return data.session_id;
}

export async function loginWithTMDb(username, password) {
    const requestToken = await getRequestToken();
    const validatedToken = await validateWithLogin(requestToken, username, password);
    const sessionId = await createSession(validatedToken);
    saveSession(sessionId, username);

    // pull their TMDb watchlist into local storage
    const { syncWatchlistFromTMDb } = await import('./tmdbWatchlist.js');
    await syncWatchlistFromTMDb();

    return { sessionId, username };
}

export async function loginAsGuest() {
    const res = await fetch(`${BASE_URL}/authentication/guest_session/new?api_key=${API_KEY}`);
    const data = await res.json();
    if (!res.ok || !data.success) throw new Error('Failed to create guest session');
    saveGuestSession(data);
    return data;
}

export async function logout() {
    const sessionId = getSessionId();
    if (sessionId) {
        try {
            await fetch(
                `${BASE_URL}/authentication/session?api_key=${API_KEY}`,
                {
                    method: 'DELETE',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ session_id: sessionId }),
                }
            );
        } catch {}
    }

    const { clearAccountIdCache } = await import('./tmdbWatchlist.js');
    clearAccountIdCache();

    const { saveWatchlist } = await import('./storage.js');
    saveWatchlist([]);

    clearSession();
}
