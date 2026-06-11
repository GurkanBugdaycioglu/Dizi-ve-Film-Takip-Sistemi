const API_KEY = '6361ea894fe344464a169746a055ea7f';
const BASE_URL = 'https://api.themoviedb.org/3';

export async function fetchMoviesFromEndpoint(endpoint) {
    try {
        const response = await fetch(`${BASE_URL}/movie/${endpoint}?api_key=${API_KEY}`);
        const data = await response.json();
        return data.results;
    } catch (error) {
        console.error(`Failed loading endpoint: ${endpoint}`, error);
        return [];
    }
}

export async function fetchMovieDetails(movieId) {
    try {
        const response = await fetch(`${BASE_URL}/movie/${movieId}?api_key=${API_KEY}&append_to_response=videos`);
        return await response.json();
    } catch (error) {
        console.error(`Failed loading movie details for ${movieId}`, error);
        return null;
    }
}

export async function searchMovies(query) {
    if (!query.trim()) return [];
    try {
        const response = await fetch(
            `${BASE_URL}/search/movie?api_key=${API_KEY}&query=${encodeURIComponent(query)}&include_adult=false`
        );
        const data = await response.json();
        return data.results || [];
    } catch (error) {
        console.error('Search failed:', error);
        return [];
    }
}
