const status = document.getElementById('status');
const count = document.getElementById('count');

chrome.tabs.query({ currentWindow: true }, (tabs) => {
  count.textContent = tabs.length + ' tabs open';
});

function copyToClipboard(text) {
  navigator.clipboard.writeText(text).then(() => {
    status.textContent = 'Copied!';
    setTimeout(() => { status.textContent = ''; }, 1500);
  });
}

document.getElementById('copy-urls').addEventListener('click', () => {
  chrome.tabs.query({ currentWindow: true }, (tabs) => {
    copyToClipboard(tabs.map(t => t.url).join('\n'));
  });
});

document.getElementById('copy-titles').addEventListener('click', () => {
  chrome.tabs.query({ currentWindow: true }, (tabs) => {
    copyToClipboard(tabs.map(t => t.title).join('\n'));
  });
});

document.getElementById('copy-both').addEventListener('click', () => {
  chrome.tabs.query({ currentWindow: true }, (tabs) => {
    copyToClipboard(tabs.map(t => t.title + '\n' + t.url).join('\n\n'));
  });
});
