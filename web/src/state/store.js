import { getWatchlist } from '../utils/storage.js';

export const appStore = {
    watchlist: getWatchlist(),
};

export function setWatchlist(items) {
    appStore.watchlist = items;
}
