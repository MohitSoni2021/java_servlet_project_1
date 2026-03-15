<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Student Manager</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
  </head>
  <body class="bg-gray-50 min-h-screen font-sans text-gray-800">

    <!-- Header -->
    <header class="bg-white border-b border-gray-200 shadow-sm">
      <div class="max-w-4xl mx-auto px-6 py-4">
        <h1 class="text-2xl font-bold text-indigo-600 tracking-tight">Student Manager</h1>
        <p class="text-sm text-gray-500 mt-0.5">Manage student records easily</p>
      </div>
    </header>

    <main class="max-w-4xl mx-auto px-6 py-8 space-y-8">

      <!-- Add Student Form -->
      <section class="bg-white rounded-2xl border border-gray-200 shadow-sm p-6">
        <h2 class="text-lg font-semibold text-gray-700 mb-4">Add New Student</h2>
        <form id="addStudentForm" class="flex flex-col sm:flex-row gap-3">
          <input
            type="text"
            id="nameInput"
            name="name"
            placeholder="Student name"
            required
            class="flex-1 border border-gray-300 rounded-lg px-4 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-400 focus:border-indigo-400 placeholder-gray-400 bg-gray-50"
          />
          <input
            type="number"
            id="marksInput"
            name="marks"
            placeholder="Marks"
            required
            min="0"
            max="100"
            class="w-full sm:w-32 border border-gray-300 rounded-lg px-4 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-400 focus:border-indigo-400 placeholder-gray-400 bg-gray-50"
          />
          <button
            type="submit"
            class="bg-indigo-600 hover:bg-indigo-700 active:bg-indigo-800 text-white text-sm font-medium px-6 py-2.5 rounded-lg transition-colors duration-150 whitespace-nowrap"
          >
            Add Student
          </button>
        </form>
        <p id="formMessage" class="mt-3 text-sm hidden"></p>
      </section>

      <!-- Students Table -->
      <section class="bg-white rounded-2xl border border-gray-200 shadow-sm overflow-hidden">
        <div class="flex items-center justify-between px-6 py-4 border-b border-gray-100">
          <h2 class="text-lg font-semibold text-gray-700">All Students</h2>
          <button
            onclick="fetchStudents()"
            class="text-sm text-indigo-600 hover:text-indigo-800 font-medium transition-colors"
          >
            &#8635; Refresh
          </button>
        </div>

        <div id="tableWrapper" class="overflow-x-auto">
          <table class="w-full text-sm">
            <thead class="bg-gray-50 text-gray-500 uppercase text-xs tracking-wide">
              <tr>
                <th class="px-6 py-3 text-left font-medium">ID</th>
                <th class="px-6 py-3 text-left font-medium">Name</th>
                <th class="px-6 py-3 text-left font-medium">Marks</th>
                <th class="px-6 py-3 text-left font-medium">Grade</th>
              </tr>
            </thead>
            <tbody id="studentTableBody" class="divide-y divide-gray-100">
              <tr>
                <td colspan="4" class="px-6 py-8 text-center text-gray-400">Loading...</td>
              </tr>
            </tbody>
          </table>
        </div>

        <div id="emptyState" class="hidden px-6 py-10 text-center text-gray-400">
          <p class="text-base font-medium text-gray-500">No students found</p>
          <p class="text-sm mt-1">Add a student using the form above.</p>
        </div>
      </section>

    </main>

    <script>
      const BASE_URL = "students";

      function getGrade(marks) {
        if (marks >= 90) return { label: "A+", color: "text-emerald-600 bg-emerald-50" };
        if (marks >= 75) return { label: "A",  color: "text-green-600 bg-green-50" };
        if (marks >= 60) return { label: "B",  color: "text-blue-600 bg-blue-50" };
        if (marks >= 45) return { label: "C",  color: "text-yellow-600 bg-yellow-50" };
        return { label: "F", color: "text-red-600 bg-red-50" };
      }

      async function fetchStudents() {
        const tbody = document.getElementById("studentTableBody");
        const empty = document.getElementById("emptyState");
        tbody.innerHTML = `<tr><td colspan="4" class="px-6 py-8 text-center text-gray-400">Loading...</td></tr>`;
        empty.classList.add("hidden");

        try {
          const res = await fetch(BASE_URL);
          if (!res.ok) throw new Error("Server error");
          const students = await res.json();

          if (!Array.isArray(students) || students.length === 0) {
            tbody.innerHTML = "";
            empty.classList.remove("hidden");
            return;
          }

          tbody.innerHTML = students.map((s, i) => {
            const grade = getGrade(s.marks);
            const rowBg = i % 2 === 0 ? "bg-white" : "bg-gray-50/50";
            return `
              <tr class="${rowBg} hover:bg-indigo-50/40 transition-colors">
                <td class="px-6 py-3.5 text-gray-400 font-mono text-xs">#${s.id}</td>
                <td class="px-6 py-3.5 font-medium text-gray-800">${escapeHtml(s.name)}</td>
                <td class="px-6 py-3.5 text-gray-600">${s.marks}</td>
                <td class="px-6 py-3.5">
                  <span class="inline-block px-2.5 py-0.5 rounded-full text-xs font-semibold ${grade.color}">${grade.label}</span>
                </td>
              </tr>`;
          }).join("");

        } catch (err) {
          tbody.innerHTML = `<tr><td colspan="4" class="px-6 py-8 text-center text-red-400">Failed to load students. Is the server running?</td></tr>`;
          console.error(err);
        }
      }

      function escapeHtml(str) {
        return str.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
      }

      document.getElementById("addStudentForm").addEventListener("submit", async function (e) {
        e.preventDefault();
        const msgEl = document.getElementById("formMessage");
        const name   = document.getElementById("nameInput").value.trim();
        const marks  = document.getElementById("marksInput").value.trim();

        msgEl.classList.add("hidden");
        msgEl.textContent = "";

        const body = new URLSearchParams({ name, marks });

        try {
          const res = await fetch(BASE_URL, { method: "POST", body });
          const data = await res.json();

          if (data.message && data.message.toLowerCase().includes("success")) {
            msgEl.textContent = "✓ " + data.message;
            msgEl.className = "mt-3 text-sm text-emerald-600 font-medium";
            this.reset();
            fetchStudents();
          } else {
            msgEl.textContent = "✗ " + (data.error || data.message || "Unknown error");
            msgEl.className = "mt-3 text-sm text-red-500 font-medium";
          }
        } catch (err) {
          msgEl.textContent = "✗ Network error. Check your connection.";
          msgEl.className = "mt-3 text-sm text-red-500 font-medium";
        }

        msgEl.classList.remove("hidden");
      });

      // Load students on page load
      fetchStudents();
    </script>

  </body>
</html>