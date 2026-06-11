import { fetchMovieDetails, fetchMoviesFromEndpoint, searchMovies } from './api/movieService.js';
import { renderMovieSlider } from './components/MovieSlider.js';
import { initThemeToggle } from './components/ThemeToggle.js';
import { getWatchlist, toggleMovieInWatchlist } from './utils/storage.js';
import { updateProfileUI } from './components/AuthModal.js';

const sectionsWrapper = document.getElementById('movie-sections-wrapper');
const searchInput = document.getElementById('search-input');
const watchlistPanel = document.getElementById('watchlist-panel');
const watchlistItems = document.getElementById('watchlist-items');
const watchlistOverlay = document.getElementById('watchlist-overlay');
const watchlistClose = document.getElementById('watchlist-close');
const movieDetailsOverlay = document.getElementById('movie-details-overlay');
const movieDetailsModal = document.getElementById('movie-details-modal');
const movieDetailsContent = document.getElementById('movie-details-content');
const movieDetailsClose = document.getElementById('movie-details-close');

function escapeText(value = '') {
    return String(value)
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#39;');
}

function debounce(fn, delay) {
    let timer;
    return (...args) => {
        clearTimeout(timer);
        timer = setTimeout(() => fn(...args), delay);
    };
}

let searchPanel = null;

function getOrCreateSearchPanel() {
    if (searchPanel) return searchPanel;
    searchPanel = document.createElement('div');
    searchPanel.id = 'search-results-panel';
    searchPanel.className = 'search-results-panel';
    document.querySelector('.searchbar-container')?.appendChild(searchPanel);
    return searchPanel;
}

function closeSearchPanel() {
    if (searchPanel) {
        searchPanel.innerHTML = '';
        searchPanel.classList.remove('open');
    }
}

function renderSearchResults(movies) {
    const panel = getOrCreateSearchPanel();

    if (!movies.length) {
        panel.innerHTML = '<p class="search-no-results">No results found.</p>';
        panel.classList.add('open');
        return;
    }

    panel.innerHTML = movies.slice(0, 8).map((movie) => {
        const poster = movie.poster_path
            ? `https://image.tmdb.org/t/p/w92${movie.poster_path}`
            : '';
        const year = movie.release_date
            ? new Date(movie.release_date).getFullYear()
            : '';
        return `
            <button class="search-result-item" type="button" data-movie-id="${movie.id}">
                ${poster
                    ? `<img class="search-result-poster" src="${poster}" alt="${escapeText(movie.title)}" />`
                    : `<div class="search-result-poster search-result-poster--empty"></div>`
                }
                <div class="search-result-info">
                    <span class="search-result-title">${escapeText(movie.title)}</span>
                    ${year ? `<span class="search-result-year">${year}</span>` : ''}
                </div>
            </button>
        `;
    }).join('');

    panel.classList.add('open');

    panel.querySelectorAll('.search-result-item').forEach((btn) => {
        btn.addEventListener('click', async () => {
            const movieId = Number(btn.dataset.movieId);
            closeSearchPanel();
            if (searchInput) searchInput.value = '';
            const movie = await fetchMovieDetails(movieId);
            renderMovieDetails(movie);
        });
    });
}

const handleSearch = debounce(async (query) => {
    if (!query.trim()) {
        closeSearchPanel();
        return;
    }
    const panel = getOrCreateSearchPanel();
    panel.innerHTML = '<p class="search-loading">Searching\u2026</p>';
    panel.classList.add('open');
    const results = await searchMovies(query);
    renderSearchResults(results);
}, 350);

function renderWatchlist() {
    const items = getWatchlist();
    if (!watchlistItems) return;
    if (!items.length) {
        watchlistItems.innerHTML = '<p class="watchlist-empty">Your watchlist is empty yet.</p>';
        return;
    }
    watchlistItems.innerHTML = items.map((movie) => `
        <article class="watchlist-card" data-movie-id="${movie.id}">
            <img src="https://image.tmdb.org/t/p/w500${movie.poster_path || ''}"
                 alt="${escapeText(movie.title)}" class="watchlist-card-image" />
            <div class="watchlist-card-body">
                <h3>${escapeText(movie.title)}</h3>
                <p>${escapeText(movie.overview || 'No overview available.')}</p>
                <button class="watchlist-remove-btn" type="button"
                        data-remove-movie-id="${movie.id}">Remove</button>
            </div>
        </article>
    `).join('');
}

function openWatchlist() {
    renderWatchlist();
    watchlistPanel?.classList.add('open');
    watchlistOverlay?.classList.add('open');
}

function closeWatchlist() {
    watchlistPanel?.classList.remove('open');
    watchlistOverlay?.classList.remove('open');
}

function openMovieDetailsModal() {
    movieDetailsOverlay?.classList.add('open');
    movieDetailsModal?.classList.add('open');
}

function closeMovieDetailsModal() {
    movieDetailsOverlay?.classList.remove('open');
    movieDetailsModal?.classList.remove('open');
    if (movieDetailsContent) movieDetailsContent.innerHTML = '';
}

function renderMovieDetails(movie) {
    if (!movie) return;
    const trailer = (movie.videos?.results || []).find(
        (item) => item.type === 'Trailer' && item.site === 'YouTube'
    );
    const genres = movie.genres?.map((g) => g.name).join(', ') || 'Drama';
    const releaseYear = movie.release_date
        ? new Date(movie.release_date).getFullYear()
        : 'Unknown';
    const inWatchlist = getWatchlist().some((item) => item.id === movie.id);

    movieDetailsContent.innerHTML = `
        <img class="movie-details-poster"
             src="https://image.tmdb.org/t/p/w500${movie.poster_path || ''}"
             alt="${escapeText(movie.title)}" />
        <div class="movie-details-body">
            <p class="movie-details-meta">
                ${escapeText(String(releaseYear))} &bull;
                ${escapeText(movie.runtime ? movie.runtime + ' min' : 'Runtime unavailable')} &bull;
                ${escapeText(genres)}
            </p>
            <h2 id="movie-details-title">${escapeText(movie.title || 'Untitled movie')}</h2>
            <p class="movie-details-overview">
                ${escapeText(movie.overview || 'No overview available for this title.')}
            </p>
            <div class="movie-details-rating">
                &#11088; ${Number(movie.vote_average || 0).toFixed(1)} / 10
            </div>
            <button class="movie-details-watchlist-btn ${inWatchlist ? 'active' : ''}"
                    type="button" data-movie-details-id="${movie.id}">
                ${inWatchlist ? 'Remove from List' : 'Add to List'}
            </button>
            ${trailer
                ? '<a class="movie-trailer-btn" href="https://www.youtube.com/watch?v=' + trailer.key + '" target="_blank" rel="noreferrer">Watch trailer</a>'
                : '<p class="movie-details-note">No trailer was returned for this movie.</p>'
            }
        </div>
    `;
    openMovieDetailsModal();
}

function updateWatchlistBadge() {
    const count = getWatchlist().length;
    const existing = document.querySelector('.watchlist-badge');
    if (existing) existing.remove();
    const profileContainer = document.querySelector('.profile-container');
    if (!profileContainer) return;
    const badge = document.createElement('button');
    badge.type = 'button';
    badge.className = 'watchlist-badge';
    badge.textContent = 'Watchlist ' + count;
    badge.setAttribute('aria-label', 'Open watchlist');
    badge.addEventListener('click', openWatchlist);
    profileContainer.prepend(badge);
}

async function initApp() {
    initThemeToggle();
    updateProfileUI();
    updateWatchlistBadge();
    if (!sectionsWrapper) {
        console.error("Target container '#movie-sections-wrapper' not found in DOM.");
        return;
    }
    try {
        const [popularMovies, trendingMovies, topRatedMovies] = await Promise.all([
            fetchMoviesFromEndpoint('popular'),
            fetchMoviesFromEndpoint('now_playing'),
            fetchMoviesFromEndpoint('top_rated'),
        ]);
        sectionsWrapper.appendChild(renderMovieSlider('New Releases', trendingMovies));
        sectionsWrapper.appendChild(renderMovieSlider('Popular', popularMovies));
        sectionsWrapper.appendChild(renderMovieSlider('Trends', topRatedMovies));
        updateWatchlistBadge();
    } catch (error) {
        console.error('Error initializing sliders:', error);
    }
}

document.addEventListener('DOMContentLoaded', initApp);

document.addEventListener('click', (e) => {
    if (!e.target.closest('.searchbar-container')) closeSearchPanel();
});

searchInput?.addEventListener('input', (e) => handleSearch(e.target.value));
searchInput?.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') { closeSearchPanel(); searchInput.value = ''; }
});

sectionsWrapper?.addEventListener('click', async (event) => {
    const posterImage = event.target.closest('.movie-list-item-img');
    if (posterImage) {
        const card = posterImage.closest('.movie-list-item');
        const movieId = Number(card?.dataset.id || card?.dataset.movieId || 0);
        if (movieId) { const movie = await fetchMovieDetails(movieId); renderMovieDetails(movie); }
        return;
    }
    const button = event.target.closest('.watchlist-btn');
    if (!button) return;
    const movieId = Number(button.dataset.movieId);
    const card = button.closest('.movie-list-item');
    const movie = {
        id: movieId,
        title: card?.dataset.title || 'Untitled movie',
        poster_path: card?.dataset.posterPath || '',
        overview: card?.dataset.overview || '',
    };
    const result = await toggleMovieInWatchlist(movie);
    button.classList.toggle('active', !result.exists);
    button.textContent = result.exists ? 'Add to List' : 'In List';
    button.setAttribute('aria-pressed', String(!result.exists));
    updateWatchlistBadge();
    renderWatchlist();
});

watchlistClose?.addEventListener('click', closeWatchlist);
watchlistOverlay?.addEventListener('click', closeWatchlist);

watchlistItems?.addEventListener('click', async (event) => {
    const removeButton = event.target.closest('[data-remove-movie-id]');
    if (!removeButton) return;
    const movieId = Number(removeButton.dataset.removeMovieId);
    const movie = getWatchlist().find((item) => item.id === movieId);
    if (!movie) return;
    await toggleMovieInWatchlist(movie);
    renderWatchlist();
    updateWatchlistBadge();
});

movieDetailsContent?.addEventListener('click', async (event) => {
    const button = event.target.closest('.movie-details-watchlist-btn');
    if (!button) return;
    const movieId = Number(button.dataset.movieDetailsId);
    const movie = getWatchlist().find((item) => item.id === movieId) || {
        id: movieId,
        title: document.getElementById('movie-details-title')?.textContent || 'Untitled movie',
        poster_path: document.querySelector('.movie-details-poster')?.getAttribute('src')?.replace('https://image.tmdb.org/t/p/w500', '') || '',
        overview: document.querySelector('.movie-details-overview')?.textContent || '',
    };
    const result = await toggleMovieInWatchlist(movie);
    button.classList.toggle('active', !result.exists);
    button.textContent = !result.exists ? 'Remove from List' : 'Add to List';
    updateWatchlistBadge();
    renderWatchlist();
});

movieDetailsClose?.addEventListener('click', closeMovieDetailsModal);
movieDetailsOverlay?.addEventListener('click', closeMovieDetailsModal);
