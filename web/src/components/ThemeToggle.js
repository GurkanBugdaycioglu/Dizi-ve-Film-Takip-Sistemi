import { getPreferredTheme, setPreferredTheme } from '../utils/storage.js?v=2';

export function initThemeToggle() {
    const ball = document.querySelector('.toggle-ball');
    if (!ball) return;

    const applyTheme = (isLight) => {
        document.documentElement.classList.toggle('light-theme', isLight);
        ball.classList.toggle('active', isLight);
    };

    applyTheme(getPreferredTheme() === 'light');

    ball.addEventListener('click', () => {
        const isLight = !document.documentElement.classList.contains('light-theme');
        applyTheme(isLight);
        setPreferredTheme(isLight ? 'light' : 'dark');
    });
}