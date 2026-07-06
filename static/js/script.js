document.addEventListener("DOMContentLoaded", () => {
    const arrival = document.getElementById("arrival_date");
    const departure = document.getElementById("departure_date");

    // set today's date as min
    const today = new Date().toISOString().split("T")[0];
    arrival.min = today;
    departure.min = today;

    // update departure min when arrival changes
    arrival.addEventListener("change", function () {
        departure.min = this.value;
        if (departure.value < this.value) {
            departure.value = this.value;
        }
        // auto-set to next day
        const nextDay = new Date(this.value);
        nextDay.setDate(nextDay.getDate() + 1);
        departure.value = nextDay.toISOString().split("T")[0];
    });

    // dynamically update advance booking amount
    const roomsInput = document.getElementById("rooms");
    const advanceNote = document.getElementById("advance-amount-note");
    if (roomsInput && advanceNote) {
        const updateAdvance = () => {
            const rooms = parseInt(roomsInput.value) || 1;
            const totalAdvance = rooms * 1000;
            if (rooms <= 1) {
                advanceNote.textContent = `Advance booking amount: ₹1,000 per room`;
            } else {
                advanceNote.textContent = `Advance booking amount: ₹${totalAdvance.toLocaleString('en-IN')} for ${rooms} rooms`;
            }
        };
        roomsInput.addEventListener("input", updateAdvance);
        roomsInput.addEventListener("change", updateAdvance);
        updateAdvance();
    }
});