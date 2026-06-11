import { createMovieCard } from './MovieCard.js?v=2';

export class MovieSlider {
    constructor(element) {
        this.list = element.querySelector(".movie-list");
        this.rightArrow = element.querySelector(".arrow-right");
        this.leftArrow = element.querySelector(".arrow-left");
        
        this.clickCounter = 0;
        this.itemWidth = this.getItemWidth();

        if (this.list && this.rightArrow && this.leftArrow) {
            this.initEvents();
            this.initResizeHandler();
        }
    }

    getItemWidth() {
        const item = this.list?.querySelector('.movie-list-item');
        if (!item) return 224;

        const style = window.getComputedStyle(item);
        const width = item.getBoundingClientRect().width || item.offsetWidth || 224;
        const marginRight = parseFloat(style.marginRight || 0);

        return width + marginRight;
    }

    initEvents() {
        this.rightArrow.addEventListener("click", () => {
            console.log('right clicked', this.clickCounter, this.itemWidth);
            this.slideRight();
        });
        this.leftArrow.addEventListener("click", () => {
            console.log('left clicked', this.clickCounter, this.itemWidth);
            this.slideLeft();
        });
    }

    initResizeHandler() {
        this.handleResize = () => {
            this.clickCounter = 0;
            this.itemWidth = this.getItemWidth();
            this.list.style.transform = 'translate3d(0, 0, 0)';
        };

        window.addEventListener('resize', this.handleResize);
    }

    slideRight() {
        if (!this.itemWidth) this.itemWidth = this.getItemWidth();

        const itemNumber = this.list.querySelectorAll("img").length;
        const ratio = Math.floor(window.innerWidth / this.itemWidth);
        console.log('slideRight state', { itemNumber, ratio, itemWidth: this.itemWidth, clickCounter: this.clickCounter });

        this.clickCounter++;
        if (itemNumber - (6 + this.clickCounter) + (6 - ratio) >= 0) {
            this.list.style.transform = `translate3d(-${this.clickCounter * this.itemWidth}px, 0, 0)`;
        } else {
            this.list.style.transform = 'translate3d(0, 0, 0)';
            this.clickCounter = 0;
        }
    }

    slideLeft() {
        if (!this.itemWidth) this.itemWidth = this.getItemWidth();

        const itemNumber = this.list.querySelectorAll("img").length;
        const ratio = Math.floor(window.innerWidth / this.itemWidth);

        if (this.clickCounter > 0) {
            this.clickCounter--;
            this.list.style.transform = `translate3d(-${this.clickCounter * this.itemWidth}px, 0, 0)`;
        } else {
            this.clickCounter = itemNumber - ratio;
            if (this.clickCounter < 0) this.clickCounter = 0;
            this.list.style.transform = `translate3d(-${this.clickCounter * this.itemWidth}px, 0, 0)`;
        }
    }
}

export function renderMovieSlider(title, movies) {
    const sectionContainer = document.createElement('div');
    sectionContainer.className = 'movie-list-container';

    const movieCardsHTML = movies.map(movie => createMovieCard(movie)).join('');

    sectionContainer.innerHTML = `
        <h1 class="movie-list-title">${title}</h1>
        <div class="movie-list-wrapper">
            <button type="button" class="slider-arrow arrow-left" aria-label="Scroll left">&#8249;</button>
            <div class="movie-list">
                ${movieCardsHTML}
            </div>
            <button type="button" class="slider-arrow arrow-right" aria-label="Scroll right">&#8250;</button>
        </div>
    `;

    new MovieSlider(sectionContainer);

    return sectionContainer;
}

