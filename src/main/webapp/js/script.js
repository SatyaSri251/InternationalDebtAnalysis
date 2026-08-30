document.addEventListener("DOMContentLoaded", function () {

    console.log("International Debt Dashboard Loaded");

    // ==========================
    // Live Search
    // ==========================

    const searchInput = document.getElementById("searchInput");

    if (searchInput) {

        searchInput.addEventListener("keyup", function () {

            const filter = this.value.toLowerCase();

            const rows = document.querySelectorAll("#resultTable tbody tr");

            rows.forEach(function (row) {

                const text = row.textContent.toLowerCase();

                if (text.includes(filter)) {
                    row.style.display = "";
                } else {
                    row.style.display = "none";
                }

            });

        });

    }

    // ==========================
    // Dynamic Column Visibility
    // ==========================

    const checkboxes = document.querySelectorAll(".columnCheckbox");

    checkboxes.forEach(function (checkbox) {

        checkbox.addEventListener("change", function () {

            const columnIndex = parseInt(this.dataset.column);

            document.querySelectorAll("#resultTable tr").forEach(function (row) {

                if (row.children[columnIndex]) {

                    row.children[columnIndex].style.display =
                        checkbox.checked ? "" : "none";

                }

            });

        });

    });

});