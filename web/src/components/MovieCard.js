import { isMovieInWatchlist } from '../utils/storage.js?v=2';

function escapeText(value = '') {
    return String(value)
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#39;');
}

export function createMovieCard(movie) {
    const posterPath = movie.poster_path
        ? `https://image.tmdb.org/t/p/w500${movie.poster_path}`
        : 'assets/movie-img/fallback-placeholder.webp';

    const inWatchlist = isMovieInWatchlist(movie.id);
    const summary = (movie.overview || '').substring(0, 60);

    return `
        <div class="movie-list-item" data-id="${movie.id}" data-title="${escapeText(movie.title)}" data-overview="${escapeText(movie.overview || '')}" data-poster-path="${movie.poster_path || ''}">
            <img class="movie-list-item-img" src="${posterPath}" alt="${escapeText(movie.title)}">
            <span class="movie-list-item-title">${escapeText(movie.title)}</span>
            <p class="movie-list-item-desc">${escapeText(summary)}...</p>
            <button class="watchlist-btn ${inWatchlist ? 'active' : ''}" type="button" data-movie-id="${movie.id}" aria-pressed="${inWatchlist}">
                ${inWatchlist ? 'In List' : 'Add to List'}
            </button>
        </div>
    `;
}