const table = document.getElementById("fileTable");

async function loadFiles() {

  const response = await fetch("api/files.aspx");

  const files = await response.json();

  table.innerHTML = "";

  files.forEach((file) => {

    const row = document.createElement("tr");

    row.innerHTML = `

      <td>${file.name}</td>
      <td>${file.modified}</td>
      <td>${file.type}</td>
      <td>${file.size}</td>

      <td>
        <a href="reports/${file.name}" download>
          <button class="download-btn">
            Download
          </button>
        </a>
      </td>

    `;

    table.appendChild(row);

  });

}

loadFiles();

setInterval(loadFiles, 3000);