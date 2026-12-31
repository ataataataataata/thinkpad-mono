// Numbered shortcuts only: searching is the address bar's job.
const list = document.getElementById("links");

LINKS.slice(0, 9).forEach((link, i) => {
  const li = document.createElement("li");
  const a = document.createElement("a");
  a.href = link.url;
  const key = document.createElement("b");
  key.textContent = String(i + 1);
  a.append(key, link.name);
  li.append(a);
  list.append(li);
});

window.addEventListener("keydown", (e) => {
  if (e.ctrlKey || e.metaKey || e.altKey || !/^[1-9]$/.test(e.key)) return;
  const link = LINKS[Number(e.key) - 1];
  if (link) location.href = link.url;
});
