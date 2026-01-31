let items = [];
let recyclables = [];
let selectedItem = null;
let currentAmount = 1;

const app = document.getElementById('app');
const itemsGrid = document.getElementById('items-grid');
const noSelection = document.getElementById('no-selection');
const selectionPanel = document.getElementById('selection-panel');
const amountInput = document.getElementById('amount-input');
const decreaseBtn = document.getElementById('decrease-btn');
const increaseBtn = document.getElementById('increase-btn');
const processBtn = document.getElementById('process-btn');

// Listen for messages from client
window.addEventListener('message', (event) => {
    const data = event.data;

    if (data.action === 'open') {
        items = data.items || [];
        recyclables = data.recyclables || [];
        renderItems();
        app.style.display = 'flex';
    }

    if (data.action === 'close') {
        app.style.display = 'none';
        resetUI();
    }
});

function renderItems() {
    itemsGrid.innerHTML = '';

    if (items.length === 0) {
        itemsGrid.innerHTML = '<p style="grid-column: 1/-1; text-align: center; color: var(--text-muted);">No recyclable items found</p>';
        return;
    }

    items.forEach(item => {
        const card = document.createElement('div');
        card.className = 'item-card';
        card.innerHTML = `
            <div class="item-card-icon">
                <img src="https://cfx-nui-ox_inventory/web/images/${item.item}.png" alt="${item.label}" onerror="this.style.display='none'; this.parentElement.innerHTML='<i class=\\'fa-solid fa-trash-can\\'></i>';">
            </div>
            <span class="item-card-name">${item.label}</span>
            <span class="item-card-count">x${item.count}</span>
        `;

        card.addEventListener('click', () => selectItem(item, card));
        itemsGrid.appendChild(card);
    });
}

function selectItem(item, cardElement) {
    selectedItem = item;

    // Update card visuals
    document.querySelectorAll('.item-card').forEach(c => c.classList.remove('selected'));
    cardElement.classList.add('selected');

    // Show selection panel
    noSelection.style.display = 'none';
    selectionPanel.style.display = 'flex';

    // Update item preview image
    const previewIcon = document.querySelector('.preview-icon');
    previewIcon.innerHTML = `<img src="https://cfx-nui-ox_inventory/web/images/${item.item}.png" alt="${item.label}" onerror="this.style.display='none'; this.parentElement.innerHTML='<i class=\\'fa-solid fa-trash-can\\'></i>';" style="width: 100%; height: 100%; object-fit: contain;">`;

    // Update item info
    document.getElementById('selected-item-name').innerText = item.label;
    document.getElementById('selected-item-count').innerText = `Available: ${item.count}`;

    // Set amount limits
    currentAmount = item.minAmount;
    amountInput.value = currentAmount;
    amountInput.min = item.minAmount;
    amountInput.max = Math.min(item.maxAmount, item.count);
    document.getElementById('amount-range').innerText = `Range: ${item.minAmount}-${Math.min(item.maxAmount, item.count)}`;

    // Update rewards
    updateRewards();
}

function updateRewards() {
    const rewardsList = document.getElementById('rewards-list');
    rewardsList.innerHTML = '';

    if (!selectedItem) return;

    // Find the recyclable config
    const config = recyclables.find(r => r.item === selectedItem.item);
    if (!config || !config.rewards) return;

    config.rewards.forEach(reward => {
        const rewardDiv = document.createElement('div');
        rewardDiv.className = 'reward-item';

        if (reward.type === 'money') {
            const min = reward.amount.min * currentAmount;
            const max = reward.amount.max * currentAmount;
            rewardDiv.innerHTML = `
                <span><i class="fa-solid fa-dollar-sign"></i> Cash</span>
                <span class="reward-value">$${min}-$${max}</span>
            `;
        } else if (reward.type === 'item') {
            const min = reward.amount.min * currentAmount;
            const max = reward.amount.max * currentAmount;
            const chanceText = reward.chance ? ` (${reward.chance}%)` : '';
            rewardDiv.innerHTML = `
                <span><i class="fa-solid fa-box"></i> ${reward.item}${chanceText}</span>
                <span class="reward-value">${min}-${max}x</span>
            `;
        }

        rewardsList.appendChild(rewardDiv);
    });
}

// Amount controls
decreaseBtn.addEventListener('click', () => {
    if (!selectedItem) return;
    const min = selectedItem.minAmount;
    if (currentAmount > min) {
        currentAmount--;
        amountInput.value = currentAmount;
        updateRewards();
    }
});

increaseBtn.addEventListener('click', () => {
    if (!selectedItem) return;
    const max = Math.min(selectedItem.maxAmount, selectedItem.count);
    if (currentAmount < max) {
        currentAmount++;
        amountInput.value = currentAmount;
        updateRewards();
    }
});

// Process button
processBtn.addEventListener('click', () => {
    if (!selectedItem) return;

    fetch(`https://${GetParentResourceName()}/recycle`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
            item: selectedItem.item,
            amount: currentAmount
        })
    });
});

// ESC to close
document.addEventListener('keyup', (e) => {
    if (e.key === 'Escape') {
        fetch(`https://${GetParentResourceName()}/close`, {
            method: 'POST'
        });
    }
});

function resetUI() {
    selectedItem = null;
    currentAmount = 1;
    noSelection.style.display = 'flex';
    selectionPanel.style.display = 'none';
    itemsGrid.innerHTML = '';
}

function GetParentResourceName() {
    const queryString = window.location.search;
    const urlParams = new URLSearchParams(queryString);
    return urlParams.get('resource') || 'z-recycler';
}
