document.addEventListener("DOMContentLoaded", function () {
    const messageBox = document.getElementById("page-message");
    if (!messageBox) {
        return;
    }

    const params = new URLSearchParams(window.location.search);
    const success = params.get("success");
    const error = params.get("error");

    if (success) {
        messageBox.textContent = success;
        messageBox.classList.add("success");
        messageBox.hidden = false;
    } else if (error) {
        messageBox.textContent = error;
        messageBox.classList.add("error");
        messageBox.hidden = false;
    }
});
