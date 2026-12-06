import story from '../public/story.json?raw';

document.querySelector('#app')!.textContent = JSON.parse(story) ? 'Kettlefish' : '';
