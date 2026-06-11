import { updateTMDbWatchlist } from './tmdbWatchlist.js';

const WATCHLIST_KEY = 'movie-tracker-watchlist';
const THEME_KEY = 'movie-tracker-theme';

export function getWatchlist() {
    try {
        return JSON.parse(localStorage.getItem(WATCHLIST_KEY) || '[]');
    } catch {
        return [];
    }
}

export function saveWatchlist(items) {
    localStorage.setItem(WATCHLIST_KEY, JSON.stringify(items));
}

export function isMovieInWatchlist(movieId) {
    return getWatchlist().some((movie) => movie.id === movieId);
}

export async function toggleMovieInWatchlist(movie) {
    const current = getWatchlist();
    const exists = current.some((item) => item.id === movie.id);
    const next = exists
        ? current.filter((item) => item.id !== movie.id)
        : [...current, movie];

    saveWatchlist(next);

    updateTMDbWatchlist(movie.id, !exists).catch(() => {});

    return { exists, next };
}

export function getPreferredTheme() {
    return localStorage.getItem(THEME_KEY) || 'dark';
}

export function setPreferredTheme(theme) {
    localStorage.setItem(THEME_KEY, theme);
}
