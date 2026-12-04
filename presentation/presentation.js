const slides = [...document.querySelectorAll('.slide')];
const stage = document.getElementById('stage');
const counter = document.getElementById('count');
const requestedSlide = Number(location.hash.slice(1) || 1);
let current = Number.isFinite(requestedSlide) ? requestedSlide - 1 : 0;

function show(index) {
  current = Math.max(0, Math.min(slides.length - 1, index));
  slides.forEach((slide, slideIndex) => {
    slide.classList.toggle('active', slideIndex === current);
  });
  counter.textContent = `${current + 1} / ${slides.length}`;
  history.replaceState(null, '', `#${current + 1}`);
}

function resize() {
  const scale = Math.min(innerWidth / 1280, (innerHeight - 65) / 720);
  stage.style.transform = `translate(-50%, -50%) scale(${scale})`;
}

async function fullscreen() {
  if (document.fullscreenElement) {
    await document.exitFullscreen();
  } else {
    await document.documentElement.requestFullscreen();
  }
}

document.getElementById('prev').onclick = () => show(current - 1);
document.getElementById('next').onclick = () => show(current + 1);
document.getElementById('print').onclick = () => print();
document.getElementById('full').onclick = fullscreen;

addEventListener('keydown', (event) => {
  if (event.target.closest('button, a')) return;

  if (['ArrowRight', 'ArrowDown', ' ', 'PageDown'].includes(event.key)) {
    event.preventDefault();
    show(current + 1);
  }
  if (['ArrowLeft', 'ArrowUp', 'PageUp'].includes(event.key)) {
    event.preventDefault();
    show(current - 1);
  }
  if (event.key === 'Home') show(0);
  if (event.key === 'End') show(slides.length - 1);
  if (event.key.toLowerCase() === 'f') fullscreen();
});

addEventListener('resize', resize);
slides.forEach((slide, index) => {
  slide.dataset.page = `${index + 1} / ${slides.length}`;
});
show(current);
resize();
