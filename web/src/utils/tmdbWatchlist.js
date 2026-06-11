import { getSessionId, getAuthType } from './tmdbAuth.js';

const API_KEY = '6361ea894fe344464a169746a055ea7f';
const BASE_URL = 'https://api.themoviedb.org/3';

let _cachedAccountId = null;

export async function getAccountId() {
    if (_cachedAccountId) return _cachedAccountId;

    const sessionId = getSessionId();
    if (!sessionId) return null;

    try {
        const res = await fetch(
            `${BASE_URL}/account?api_key=${API_KEY}&session_id=${sessionId}`
        );
        if (!res.ok) return null;
        const data = await res.json();
        _cachedAccountId = data.id;
        return _cachedAccountId;
    } catch {
        return null;
    }
}

export function clearAccountIdCache() {
    _cachedAccountId = null;
}

export async function fetchTMDbWatchlist() {
    const sessionId = getSessionId();
    const accountId = await getAccountId();
    if (!sessionId || !accountId) return [];

    const movies = [];
    let page = 1;

    try {
        while (true) {
            const res = await fetch(
                `${BASE_URL}/account/${accountId}/watchlist/movies?api_key=${API_KEY}&session_id=${sessionId}&page=${page}`
            );
            if (!res.ok) break;
            const data = await res.json();
            movies.push(...(data.results || []));
            if (page >= data.total_pages) break;
            page++;
        }
    } catch (err) {
        console.error('Failed to fetch TMDb watchlist:', err);
    }

    return movies;
}

export async function updateTMDbWatchlist(movieId, shouldAdd) {
    if (getAuthType() !== 'tmdb') return; // guest — skip

    const sessionId = getSessionId();
    const accountId = await getAccountId();
    if (!sessionId || !accountId) return;

    try {
        await fetch(
            `${BASE_URL}/account/${accountId}/watchlist?api_key=${API_KEY}&session_id=${sessionId}`,
            {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    media_type: 'movie',
                    media_id: movieId,
                    watchlist: shouldAdd,
                }),
            }
        );
    } catch (err) {
        console.error('Failed to update TMDb watchlist:', err);
    }
}

export async function syncWatchlistFromTMDb() {
    if (getAuthType() !== 'tmdb') return;

    const tmdbMovies = await fetchTMDbWatchlist();
    if (!tmdbMovies.length) return;

    // normalise to the same shape as local watchlist items
    const normalised = tmdbMovies.map((m) => ({
        id: m.id,
        title: m.title || m.name || 'Untitled',
        poster_path: m.poster_path || '',
        overview: m.overview || '',
    }));

    const { getWatchlist, saveWatchlist } = await import('./storage.js');
    const local = getWatchlist();
    const localIds = new Set(local.map((m) => m.id));
    const merged = [
        ...local,
        ...normalised.filter((m) => !localIds.has(m.id)),
    ];
    saveWatchlist(merged);
}
