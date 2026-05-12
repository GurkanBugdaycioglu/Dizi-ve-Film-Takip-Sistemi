const rightArrows = document.querySelectorAll(".arrow-right");
const leftArrows = document.querySelectorAll(".arrow-left");
const movieLists = document.querySelectorAll(".movie-list");

movieLists.forEach((list, i) => {
    let clickCounter = 0;
    const itemNumber = list.querySelectorAll("img").length;
    const rightArrow = rightArrows[i];
    const leftArrow = leftArrows[i];
    const ratio = Math.floor(window.innerWidth / 224);

    // RIGHT ARROW: Wrap to start if at the end
    rightArrow.addEventListener("click", () => {
        clickCounter++;
        if (itemNumber - (6 + clickCounter) + (6 - ratio) >= 0) {
            list.style.transform = `translateX(${-(clickCounter * 224)}px)`;
        } else {
            list.style.transform = "translateX(0)";
            clickCounter = 0;
        }
    });

    // LEFT ARROW: Wrap to end if at the start
    leftArrow.addEventListener("click", () => {
        if (clickCounter > 0) {
            // Standard move back
            clickCounter--;
            list.style.transform = `translateX(${-(clickCounter * 224)}px)`;
        } else {
            // WRAPPING LOGIC: Jump to the very end
            clickCounter = itemNumber - ratio; 
            list.style.transform = `translateX(${-(clickCounter * 224)}px)`;
        }
    });
});





const ball = document.querySelector(".toggle-ball");
const items = document.querySelectorAll(".container,.movie-list-title,.navbar-container,.toggle,.featured-content,.featured-desc");

ball.addEventListener("click",()=>{
    items.forEach(item=>{
        item.classList.toggle("active");
    })
    ball.classList.toggle("active");
})



console.log()