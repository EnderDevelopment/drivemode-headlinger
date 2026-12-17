const panel = document.getElementById('panel');
document.getElementById('vehinfo').textContent = 'Kocsi: - | Rendszám: -';

function closePanel() {
    panel.classList.add('hidden');
    fetch(`https://${GetParentResourceName()}/close`, { method: 'POST', body: '{}' });
}

document.getElementById('closeBtn').onclick = closePanel;
document.addEventListener('keydown', e => { if (e.key === 'Escape') closePanel(); });

// live slider labels
const live = [
    ['wheelSize', 'wheelSizeVal', v => parseFloat(v).toFixed(2)],
    ['wheelWidth', 'wheelWidthVal', v => parseFloat(v).toFixed(2)],
    ['engine', 'engineVal', v => parseFloat(v).toFixed(1)]
];
live.forEach(([input, label, fmt]) => {
    document.getElementById(input).addEventListener('input', e => {
        document.getElementById(label).textContent = fmt(e.target.value);
    });
});

document.getElementById('applyBtn').onclick = () => {
    const data = {
        wheelType: parseInt(document.getElementById('wheelType').value),
        wheelSize: parseFloat(document.getElementById('wheelSize').value),
        wheelWidth: parseFloat(document.getElementById('wheelWidth').value),
        engine: parseFloat(document.getElementById('engine').value),
        transmission: parseInt(document.getElementById('transmission').value),
        brakes: parseInt(document.getElementById('brakes').value),
        suspension: parseInt(document.getElementById('suspension').value),
        primaryColor: hexToInt(document.getElementById('primaryColor').value),
        secondaryColor: hexToInt(document.getElementById('secondaryColor').value)
    };
    fetch(`https://${GetParentResourceName()}/apply`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(data)
    });
};

function hexToInt(hex) {
    return parseInt(hex.replace('#', ''), 16);
}

window.addEventListener('message', (event) => {
    const msg = event.data;
    if (msg.action === 'open') {
        document.getElementById('vehinfo').textContent = `Kocsi: ${msg.modelName} | Rendszám: ${msg.plate}`;
        panel.classList.remove('hidden');
    } else if (msg.action === 'close') {
        panel.classList.add('hidden');
    }
});
