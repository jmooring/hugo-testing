/**
 * Search component for Hugo's native search feature.
 *
 * Expects markup like the following, rendered by layouts/_partials/search.html:
 *
 *   <input type="search" data-search-client="/_search/client.js">
 *   <div id="search-results"></div>
 *
 * @returns {Promise<void>}
 */
export async function initSearch() {
  const input = document.querySelector('[data-search-client]');
  const output = document.getElementById('search-results');

  if (!input || !output) return;

  const { createSearch } = await import(input.dataset.searchClient);
  const client = createSearch();

  let timer;
  let seq = 0;

  const render = (query, total, results) => {
    output.replaceChildren();
    if (!query) return;

    const summary = document.createElement('p');
    summary.textContent = total
      ? `${total} result${total === 1 ? '' : 's'} for "${query}"`
      : `No results for "${query}"`;
    output.append(summary);

    if (!results.length) return;

    const list = document.createElement('ul');
    for (const r of results) {
      const li = document.createElement('li');
      const a = document.createElement('a');
      a.href = r.url;
      a.textContent = r.hierarchy.join(' » ') || r.title;
      li.append(a);
      if (r.snippet) {
        const p = document.createElement('p');
        p.textContent = r.snippet;
        li.append(p);
      }
      list.append(li);
    }
    output.append(list);
  };

  const run = async () => {
    const query = input.value.trim();
    const current = ++seq;
    if (!query) {
      render('', 0, []);
      return;
    }
    try {
      const { total, results } = await client.search(query, { limit: 10 });
      if (current === seq) render(query, total, results);
    } catch (err) {
      console.error(err);
      if (current === seq) output.textContent = 'Search failed. See console for details.';
    }
  };

  input.addEventListener('input', () => {
    clearTimeout(timer);
    timer = setTimeout(run, 150);
  });

  input.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') {
      input.value = '';
      run();
    }
  });
}
