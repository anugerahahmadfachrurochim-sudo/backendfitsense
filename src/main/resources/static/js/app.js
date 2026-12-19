const statusNode = document.getElementById("status");
const checkButton = document.getElementById("check");

async function checkHealth() {
    if (!statusNode) return;
    statusNode.textContent = "checking…";
    try {
        const response = await fetch("/health", {headers: {Accept: "application/json"}});
        if (!response.ok) throw new Error(`HTTP ${response.status}`);
        const body = await response.json();
        statusNode.textContent = `${body.status} · ${body.service} ${body.version}`;
    } catch (error) {
        statusNode.textContent = `unreachable (${error.message})`;
    }
}

checkButton?.addEventListener("click", checkHealth);
checkHealth();
