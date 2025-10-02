const navSlide = () => {
    const menupanel = document.querySelector(`.menu-panel`);
    const header = document.querySelector(`.nav-links`);
    const navLinks = document.querySelectorAll(`.nav-links li`);
    
    menupanel.addEventListener(`click`,() => {
        //Toggle Key
        header.classList.toggle(`nav-active`);

        //Animate Links
        navLinks.forEach((link, index) => {
            if(link.style.animation) {
                link.style.animation = ``;
            } else {
                link.style.animation = `navLinkFade 0.5s ease forwards ${index / 7 + 0.6}s`;
    
            }
        });

        //MenuPanel Animation
        menupanel.classList.toggle(`toggle`);
    });

    
}
navSlide();