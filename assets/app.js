(() => {
  'use strict';

  const state = {
    catalog: null,
    activeView: 'home',
    // Reader state
    activeBookId: null,
    activePageIdx: 0,
    zoomPct: 100,
    // Techniques state
    activeTechNum: 1,
    // Studio state
    studioFilter: 'ALL',
    studioQuery: '',
    filteredPieces: [],
    // Audio dock state
    currentPiece: null,
    currentSpeedIdx: 2, // 0=lento, 1=medio, 2=concierto/objetivo
    pieceVariantIdx: {}, // slug -> active accompaniment index (0=sola, 1=maracas, 2=cuatro, 3=conjunto)
    fineRate: 1.0,
    loop: false,
  };

  function getVarIdx(piece) {
    if (!piece || !piece.variants || !piece.variants.length) return 0;
    const idx = state.pieceVariantIdx[piece.slug] || 0;
    return Math.max(0, Math.min(idx, piece.variants.length - 1));
  }

  function getActiveSource(piece) {
    if (!piece) return null;
    if (piece.variants && piece.variants.length) {
      return piece.variants[getVarIdx(piece)];
    }
    return piece;
  }

  function renderVariantBarHtml(piece, compact = false) {
    if (!piece.variants || piece.variants.length <= 1) return '';
    const curV = getVarIdx(piece);
    return `
      <div class="variant-bar">
        <span class="variant-lbl">${compact ? '🎧 Acompañamiento llanero (4 etapas):' : '🧪 Laboratorio Llanero — Elige acompañamiento (cambia en vivo):'}</span>
        <div class="variant-pills">
          ${piece.variants.map((vr, vIdx) => `
            <button class="variant-pill ${vIdx === curV ? 'active' : ''}" data-variant-slug="${piece.slug}" data-variant-idx="${vIdx}" title="${vr.desc}">
              ${vr.shortLabel}
            </button>
          `).join('')}
        </div>
      </div>
    `;
  }

  const el = (id) => document.getElementById(id);
  const norm = (str) => (str || '').toString().normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase();

  const fmtTime = (sec) => {
    if (!Number.isFinite(sec) || sec < 0) return '0:00';
    const m = Math.floor(sec / 60);
    const s = Math.floor(sec % 60);
    return `${m}:${s < 10 ? '0' : ''}${s}`;
  };

  // ==================== VIEW SWITCHING ====================
  function switchView(viewName) {
    state.activeView = viewName;
    document.querySelectorAll('.view').forEach((v) => v.classList.remove('active'));
    const target = el(`view-${viewName}`);
    if (target) target.classList.add('active');

    document.querySelectorAll('.nav-btn').forEach((b) => {
      b.classList.toggle('active', b.dataset.view === viewName);
    });
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }

  function openBookInReader(bookId, pageIdx = 0) {
    const book = state.catalog.books.find((b) => b.id === bookId) || state.catalog.books[0];
    if (!book) return;
    state.activeBookId = book.id;
    state.activePageIdx = Math.max(0, Math.min(pageIdx, book.pages.length - 1));
    el('readerBookSelect').value = book.id;
    renderReaderBook();
    switchView('reader');
  }

  // ==================== HOME SHELVES ====================
  function renderHomeShelves() {
    const container = el('booksShelvesContainer');
    const shelves = state.catalog.shelves;
    container.innerHTML = shelves.map((shelf) => {
      const books = state.catalog.books.filter((b) => b.shelf === shelf.id);
      const cardsHtml = books.map((b) => `
        <article class="book-card">
          <div class="book-cover-wrap" data-open-book="${b.id}" title="Abrir en el Lector de Atril">
            <img src="${b.pages[0]}" alt="Portada ${b.title}" class="book-cover-img" loading="lazy" />
            <span class="book-pages-tag">${b.pages.length} págs.</span>
          </div>
          <div class="book-body">
            <div><span class="badge ${b.badgeClass || 'badge-primary'}">${b.tag}</span></div>
            <h3 class="book-title">${b.title}</h3>
            <p class="book-desc">${b.description}</p>
            <div class="book-actions">
              <button class="btn btn-primary btn-sm" data-open-book="${b.id}">📖 Leer en Atril</button>
              <a class="btn btn-secondary btn-sm" href="${b.pdf}" download title="Guardar archivo PDF en tu dispositivo">⬇️ Descargar PDF</a>
              <a class="btn btn-sm" href="${b.pdf}" target="_blank" rel="noopener" title="Abrir PDF en pestaña nueva">↗ Ver PDF</a>
              ${b.pieceCategory ? `<button class="btn btn-ghost btn-sm" data-filter-cat="${b.pieceCategory}">🎧 Audios</button>` : ''}
            </div>
          </div>
        </article>
      `).join('');

      return `
        <div class="shelf-block">
          <div class="shelf-header">
            <h2 class="shelf-title">${shelf.title}</h2>
            <span class="shelf-desc">${shelf.subtitle}</span>
          </div>
          <div class="books-grid">${cardsHtml}</div>
        </div>
      `;
    }).join('');
  }

  // ==================== READER ====================
  function initReaderSelect() {
    const sel = el('readerBookSelect');
    sel.innerHTML = state.catalog.books.map((b) =>
      `<option value="${b.id}">${b.tag} — ${b.title} (${b.pages.length} págs.)</option>`
    ).join('');
    sel.addEventListener('change', () => {
      state.activeBookId = sel.value;
      state.activePageIdx = 0;
      renderReaderBook();
    });
  }

  function renderReaderBook() {
    const book = state.catalog.books.find((b) => b.id === state.activeBookId) || state.catalog.books[0];
    if (!book) return;
    state.activeBookId = book.id;

    el('readerDownloadPdf').href = book.pdf;
    if (el('readerOpenPdf')) el('readerOpenPdf').href = book.pdf;
    el('totPageNum').textContent = book.pages.length;

    const thumbs = el('readerThumbs');
    thumbs.innerHTML = book.pages.map((pUrl, idx) => `
      <div class="thumb-item ${idx === state.activePageIdx ? 'active' : ''}" data-page-idx="${idx}">
        <img src="${pUrl}" alt="Pág. ${idx + 1}" loading="lazy" />
        <span class="thumb-lbl">Pág. ${idx + 1}</span>
      </div>
    `).join('');

    updateReaderPageDisplay(book);

    // Populate associated pieces/audios on right sidebar
    const bookPieces = state.catalog.pieces.filter((p) => p.bookId === book.id || (book.extraBookIds && book.extraBookIds.includes(p.bookId)));
    const audioBox = el('readerAudioList');
    if (!bookPieces.length) {
      audioBox.innerHTML = `<p class="muted-small" style="padding-top:8px;">Este volumen es documental/visual o sus piezas se consultan en el catálogo general.</p>`;
    } else {
      audioBox.innerHTML = bookPieces.map((p) => {
        const src = getActiveSource(p);
        const isPlaying = state.currentPiece && state.currentPiece.slug === p.slug;
        return `
        <div class="reader-audio-item" data-piece-slug="${p.slug}">
          <span class="reader-audio-title"><span class="badge badge-terra">${p.badge}</span> ${p.shortTitle}</span>
          ${renderVariantBarHtml(p, true)}
          <div class="mini-speed-row">
            ${src.speeds.map((sp, sIdx) => `
              <button class="mini-btn ${isPlaying && state.currentSpeedIdx === sIdx ? 'playing' : ''}" data-play-slug="${p.slug}" data-speed-idx="${sIdx}">▶ ${sp.label}</button>
            `).join('')}
            <button class="mini-btn" data-modal-slug="${p.slug}" title="Ver partitura individual">🎼</button>
            <a class="mini-btn" href="${src.scorePdf}" download title="Descargar partitura PDF">PDF</a>
            <a class="mini-btn" href="${src.mscz}" download title="Descargar MuseScore 4 (.mscz)">.mscz</a>
          </div>
        </div>
        `;
      }).join('');
    }
  }

  function updateReaderPageDisplay(bookObj) {
    const book = bookObj || state.catalog.books.find((b) => b.id === state.activeBookId);
    if (!book) return;
    const idx = Math.max(0, Math.min(state.activePageIdx, book.pages.length - 1));
    state.activePageIdx = idx;

    const img = el('readerPageImg');
    img.src = book.pages[idx];
    img.style.maxWidth = `${Math.round(8.6 * state.zoomPct)}px`;
    el('curPageNum').textContent = idx + 1;
    el('prevPageBtn').disabled = idx === 0;
    el('nextPageBtn').disabled = idx === book.pages.length - 1;

    document.querySelectorAll('#readerThumbs .thumb-item').forEach((t, i) => {
      const active = i === idx;
      t.classList.toggle('active', active);
      if (active) t.scrollIntoView({ block: 'nearest', inline: 'nearest' });
    });
    el('readerStage').scrollTop = 0;
  }

  // ==================== 12 NEW TECHNIQUES LAB ====================
  function renderTechniquesLab() {
    const pills = el('techPills');
    pills.innerHTML = state.catalog.techniques.map((t) => `
      <button class="tech-pill ${t.num === state.activeTechNum ? 'active' : ''}" data-tech-num="${t.num}">
        ${t.rom}. ${t.shortName}
      </button>
    `).join('');

    const tech = state.catalog.techniques.find((t) => t.num === state.activeTechNum) || state.catalog.techniques[0];
    const piece = state.catalog.pieces.find((p) => p.slug === tech.slug);
    const atlasPlate = state.catalog.plates.find((pl) => pl.id === (tech.num <= 6 ? 'lamina_pua_6' : 'lamina_pua_7'));

    const wb = el('techWorkbench');
    wb.innerHTML = `
      <div class="treatise-panel">
        <span class="badge badge-terra">Innovación Técnica ${tech.rom} de XII · Estudio Nº ${tech.num}</span>
        <h3 style="font-size:23px; margin-top:6px;">${tech.title}</h3>
        <p class="muted-small" style="margin-top:4px;"><strong>Dónde se prepara en los libros:</strong> ${tech.whereInBooks}</p>

        <div class="treatise-box terra">
          <h4>1. El Límite de la Técnica Antigua y Por Qué Innovar</h4>
          <p>${tech.limite}</p>
        </div>

        <div class="treatise-box">
          <h4>2. Qué Aprendimos de los Otros Métodos (Fuentes Citadas)</h4>
          <p>${tech.fuentes}</p>
        </div>

        <div class="treatise-box green">
          <h4>3. Adaptación Organológica y Acústica a la Bandola Llanera (La2–Re3–La3–Mi4)</h4>
          <p>${tech.adaptacion}</p>
        </div>

        <div class="treatise-box">
          <h4>4. Biomecánica Paso a Paso y Salud de la Mano</h4>
          <p>${tech.biomecanica}</p>
        </div>

        <div class="treatise-box terra">
          <h4>5. Vicio Frecuente y Método de Trabajo al Estilo Cortot</h4>
          <p>${tech.vicio}</p>
        </div>

        ${atlasPlate ? `
          <div style="margin-top:14px; display:flex; gap:8px; flex-wrap:wrap;">
            <button class="btn btn-sm btn-outline" data-modal-img="${atlasPlate.img}" data-modal-title="${atlasPlate.title}">📐 Ver ${atlasPlate.title}</button>
            <button class="btn btn-sm btn-ghost" data-open-book="tratado_12_estudios" data-open-page="${tech.spreadPage - 1}">📖 Abrir Doble Página en el Tratado (Págs. ${tech.spreadPage}–${tech.spreadPage + 1})</button>
          </div>
        ` : ''}
      </div>

      <div class="etude-panel">
        <div style="display:flex; justify-content:space-between; align-items:center; gap:8px; flex-wrap:wrap;">
          <span class="badge badge-primary">${piece ? piece.badge : `Op. Nº ${tech.num}`}</span>
          <span class="piece-meta-mono">${piece ? `${piece.timeSig} · ${tech.audiosLabel}` : ''}</span>
        </div>
        <h3 style="font-size:22px; margin-top:6px;">${tech.etudeTitle}</h3>
        <p style="font-size:13.5px; color:var(--ink-muted); margin:6px 0;">${tech.etudeSub}</p>
        <p style="font-size:12.5px; color:var(--terra); margin:4px 0;"><strong>Lectura y ejecución:</strong> ${tech.etudeRead}</p>
        <p style="font-size:12px; color:var(--green); margin:4px 0 10px 0;"><strong>Filiación clásica:</strong> ${tech.etudeLin}</p>

        ${piece ? `
          <div class="piece-speeds" style="margin-bottom:10px;">
            ${piece.speeds.map((sp, sIdx) => `
              <button class="btn btn-sm ${sIdx === 2 ? 'btn-primary' : 'btn-ghost'}" data-play-slug="${piece.slug}" data-speed-idx="${sIdx}">
                ▶ ${sp.icon} ${sp.label} (${sp.bpm} BPM)
              </button>
            `).join('')}
          </div>
          <div class="piece-downloads">
            <a class="dl-chip" href="${piece.scorePdf}" download>⬇️ Partitura PDF</a>
            <a class="dl-chip" href="${piece.mscz}" download>🎼 MuseScore 4 (.mscz)</a>
            <a class="dl-chip" href="${piece.musicxml}" download>🧾 MusicXML</a>
            <a class="dl-chip" href="${piece.ly}" download>🌿 LilyPond (.ly)</a>
          </div>
          <img src="${piece.scoreImg}" alt="${tech.etudeTitle}" class="etude-score-img" data-modal-slug="${piece.slug}" title="Haz clic para ampliar a pantalla completa" />
        ` : ''}
      </div>
    `;
  }

  // ==================== STUDIO (361 PIECES) ====================
  function initStudioFilters() {
    const cats = state.catalog.pieceCategories;
    const box = el('studioFilterPills');
    box.innerHTML = cats.map((c) => `
      <button class="filter-pill ${c.id === state.studioFilter ? 'active' : ''}" data-cat-id="${c.id}">
        ${c.label} (${c.count})
      </button>
    `).join('');
  }

  function renderStudioGrid() {
    const q = norm(state.studioQuery);
    const cat = state.studioFilter;

    state.filteredPieces = state.catalog.pieces.filter((p) => {
      if (cat !== 'ALL' && p.category !== cat) return false;
      if (!q) return true;
      return norm(`${p.title} ${p.badge} ${p.categoryLabel} ${p.timeSig} ${p.slug}`).includes(q);
    });

    el('studioResultsMeta').textContent = `Mostrando ${state.filteredPieces.length} de ${state.catalog.pieces.length} partituras con audio y archivos editables`;

    const grid = el('piecesGrid');
    grid.innerHTML = state.filteredPieces.map((p) => {
      const isPlaying = state.currentPiece && state.currentPiece.slug === p.slug;
      const src = getActiveSource(p);
      return `
        <article class="piece-card ${isPlaying ? 'playing-card' : ''}" data-card-slug="${p.slug}">
          <div class="piece-top">
            <span class="badge ${p.category.startsWith('CONCIERTO') ? 'badge-terra' : 'badge-primary'}">${p.categoryShort} · ${p.badge}</span>
            <span class="piece-meta-mono">${p.timeSig} · ${p.bars} comp.</span>
          </div>
          <div class="piece-title">${p.title}</div>
          ${renderVariantBarHtml(p, false)}
          <div class="piece-speeds">
            ${src.speeds.map((sp, sIdx) => `
              <button class="mini-btn ${isPlaying && state.currentSpeedIdx === sIdx ? 'playing' : ''}" data-play-slug="${p.slug}" data-speed-idx="${sIdx}">
                ▶ ${sp.icon} ${sp.label} (${sp.bpm})
              </button>
            `).join('')}
            <button class="mini-btn" data-modal-slug="${p.slug}">🎼 Ver Partitura</button>
          </div>
          <div class="piece-downloads">
            <a class="dl-chip" href="${src.scorePdf}" download>⬇️ PDF</a>
            <a class="dl-chip" href="${src.mscz}" download>🎼 .mscz</a>
            <a class="dl-chip" href="${src.musicxml}" download>🧾 XML</a>
            <a class="dl-chip" href="${src.ly}" download>🌿 .ly</a>
          </div>
        </article>
      `;
    }).join('');
  }

  // ==================== PLATES GALLERY ====================
  function renderPlatesGallery() {
    const grid = el('platesGrid');
    grid.innerHTML = state.catalog.plates.map((pl) => `
      <article class="plate-card">
        <div class="plate-img-wrap" data-modal-img="${pl.img}" data-modal-title="${pl.title}" data-modal-pdf="${pl.pdf}">
          <img src="${pl.img}" alt="${pl.title}" loading="lazy" />
        </div>
        <div class="plate-body">
          <span class="badge ${pl.group === 'Moderna' ? 'badge-primary' : 'badge-green'}">${pl.tag}</span>
          <h3 style="font-size:18px; margin:6px 0 4px 0;">${pl.title}</h3>
          <p class="muted-small" style="margin-bottom:10px;">${pl.description}</p>
          <div style="display:flex; gap:8px; flex-wrap:wrap;">
            <button class="btn btn-primary btn-sm" data-modal-img="${pl.img}" data-modal-title="${pl.title}" data-modal-pdf="${pl.pdf}">🔍 Ampliar Lámina</button>
            <a class="btn btn-secondary btn-sm" href="${pl.pdf}" download>⬇️ Descargar PDF</a>
            <a class="btn btn-sm" href="${pl.pdf}" target="_blank" rel="noopener">↗ Ver PDF</a>
          </div>
        </div>
      </article>
    `).join('');
  }

  // ==================== MODAL ====================
  function openScoreModalByPiece(slug) {
    const p = state.catalog.pieces.find((x) => x.slug === slug);
    if (!p) return;
    const src = getActiveSource(p);
    el('scoreModal').setAttribute('data-open-slug', p.slug);
    el('modalBadge').textContent = `${p.categoryShort} · ${p.badge}`;
    el('modalTitle').textContent = p.variants && p.variants.length > 1
      ? `${p.title} — [${src.label}]`
      : p.title;
    el('modalImg').src = src.scoreImg;
    const varPills = (p.variants && p.variants.length > 1)
      ? p.variants.map((vr, vIdx) => `
          <button class="variant-pill ${vIdx === getVarIdx(p) ? 'active' : ''}" data-variant-slug="${p.slug}" data-variant-idx="${vIdx}" title="${vr.desc}">
            ${vr.shortLabel}
          </button>
        `).join('')
      : '';
    el('modalActions').innerHTML = `
      ${varPills}
      ${src.speeds.map((sp, sIdx) => `
        <button class="btn btn-sm btn-ghost" data-play-slug="${p.slug}" data-speed-idx="${sIdx}">▶ ${sp.icon} ${sp.label} (${sp.bpm})</button>
      `).join('')}
      <a class="btn btn-sm btn-secondary" href="${src.scorePdf}" download>⬇️ Descargar PDF</a>
      <a class="btn btn-sm btn-primary" href="${src.mscz}" download>⬇️ .mscz</a>
    `;
    el('scoreModal').hidden = false;
  }

  function openGenericModal(imgSrc, title, pdfUrl = '') {
    el('scoreModal').removeAttribute('data-open-slug');
    el('modalBadge').textContent = 'Lámina Vectorial';
    el('modalTitle').textContent = title;
    el('modalImg').src = imgSrc;
    el('modalActions').innerHTML = pdfUrl
      ? `<a class="btn btn-sm btn-secondary" href="${pdfUrl}" download>⬇️ Descargar PDF Vectorial</a>`
      : '';
    el('scoreModal').hidden = false;
  }

  // ==================== AUDIO ENGINE & DOCK ====================
  const audio = el('audioEngine');

  function applyEffectivePlaybackRate() {
    if (!state.currentPiece) return;
    const src = getActiveSource(state.currentPiece);
    const sp = src.speeds[state.currentSpeedIdx] || src.speeds[0];
    const baseRate = sp ? (sp.baseRate || 1.0) : 1.0;
    const eff = Math.max(0.45, Math.min(1.6, baseRate * state.fineRate));
    audio.preservesPitch = true;
    audio.mozPreservesPitch = true;
    audio.webkitPreservesPitch = true;
    audio.playbackRate = eff;
    el('fineRateLbl').textContent = `${state.fineRate.toFixed(2)}×`;
  }

  function loadAndPlayPiece(slug, speedIdx = 2, autoPlay = true, preserveTime = false) {
    const piece = state.catalog.pieces.find((p) => p.slug === slug);
    if (!piece) return;
    const src = getActiveSource(piece);
    const validIdx = Math.max(0, Math.min(speedIdx, src.speeds.length - 1));
    const sp = src.speeds[validIdx];

    const prevTime = preserveTime ? (audio.currentTime || 0) : 0;
    const sameUrl = state.currentPiece && state.currentPiece.slug === slug && audio.getAttribute('data-src') === sp.url;
    state.currentPiece = piece;
    state.currentSpeedIdx = validIdx;

    if (!sameUrl) {
      audio.src = sp.url;
      audio.setAttribute('data-src', sp.url);
      if (preserveTime && prevTime > 0.08) {
        const restoreOnce = () => {
          if (audio.duration && prevTime < audio.duration - 0.1) {
            audio.currentTime = prevTime;
          }
          audio.removeEventListener('loadedmetadata', restoreOnce);
        };
        audio.addEventListener('loadedmetadata', restoreOnce);
      }
    }
    audio.loop = state.loop;
    applyEffectivePlaybackRate();

    // Update Dock UI
    el('dockBadge').textContent = `${piece.categoryShort} · ${piece.badge}`;
    el('dockTitle').textContent = piece.title;
    const varSuffix = (piece.variants && piece.variants.length > 1) ? ` · ${src.shortLabel}` : '';
    el('dockSub').textContent = `${sp.icon} Modo ${sp.label} (${sp.bpm} BPM)${varSuffix} · Compás ${piece.timeSig}`;
    el('dockViewScoreBtn').hidden = false;
    el('dockDownloadMp3').href = sp.url;
    if (el('dockDownloadPdf')) el('dockDownloadPdf').href = src.scorePdf;
    el('dockDownloadMscz').href = src.mscz;

    const dockVarBox = el('dockVariantPills');
    if (dockVarBox) {
      if (piece.variants && piece.variants.length > 1) {
        const curV = getVarIdx(piece);
        dockVarBox.hidden = false;
        dockVarBox.innerHTML = piece.variants.map((vr, idx) => `
          <button class="variant-pill ${idx === curV ? 'active' : ''}" data-variant-slug="${piece.slug}" data-variant-idx="${idx}" title="${vr.desc}">
            ${vr.shortLabel}
          </button>
        `).join('');
      } else {
        dockVarBox.hidden = true;
        dockVarBox.innerHTML = '';
      }
    }

    const pillsBox = el('dockSpeedPills');
    pillsBox.innerHTML = src.speeds.map((sItem, idx) => `
      <button class="speed-pill ${idx === validIdx ? 'active' : ''}" data-dock-speed="${idx}">
        ${sItem.icon} ${sItem.label} (${sItem.bpm})
      </button>
    `).join('');

    if (autoPlay) {
      audio.play().catch(() => {});
    }
    if (state.activeView === 'studio') {
      renderStudioGrid();
    } else if (state.activeView === 'reader') {
      renderReaderBook();
    }
  }

  function stepAdjacentPiece(delta) {
    const list = state.filteredPieces.length ? state.filteredPieces : state.catalog.pieces;
    if (!list.length) return;
    const curIdx = state.currentPiece ? list.findIndex((p) => p.slug === state.currentPiece.slug) : -1;
    const nextIdx = curIdx < 0 ? 0 : (curIdx + delta + list.length) % list.length;
    loadAndPlayPiece(list[nextIdx].slug, state.currentSpeedIdx, true);
  }

  // ==================== EVENTS ====================
  function bindEvents() {
    // Nav tabs
    document.querySelectorAll('.nav-btn').forEach((btn) => {
      btn.addEventListener('click', () => switchView(btn.dataset.view));
    });
    el('brandHome').addEventListener('click', () => switchView('home'));

    // Theme toggle
    el('themeToggle').addEventListener('click', () => {
      const root = document.documentElement;
      const next = root.getAttribute('data-theme') === 'dark' ? 'light' : 'dark';
      root.setAttribute('data-theme', next);
      el('themeToggle').textContent = next === 'dark' ? '☀️ Papel' : '🌙 Escenario';
    });

    // Global delegated clicks
    document.body.addEventListener('click', (e) => {
      const openBookBtn = e.target.closest('[data-open-book]');
      if (openBookBtn) {
        const pg = parseInt(openBookBtn.dataset.openPage || '0', 10);
        openBookInReader(openBookBtn.dataset.openBook, pg);
        return;
      }

      const jumpBookBtn = e.target.closest('[data-jump-book]');
      if (jumpBookBtn) {
        openBookInReader(jumpBookBtn.dataset.jumpBook, 0);
        return;
      }

      const goViewBtn = e.target.closest('[data-go-view]');
      if (goViewBtn) {
        switchView(goViewBtn.dataset.goView);
        return;
      }

      const filterCatBtn = e.target.closest('[data-filter-cat]');
      if (filterCatBtn) {
        state.studioFilter = filterCatBtn.dataset.filterCat;
        initStudioFilters();
        renderStudioGrid();
        switchView('studio');
        return;
      }

      const thumb = e.target.closest('[data-page-idx]');
      if (thumb) {
        state.activePageIdx = parseInt(thumb.dataset.pageIdx, 10);
        updateReaderPageDisplay();
        return;
      }

      const techBtn = e.target.closest('[data-tech-num]');
      if (techBtn) {
        state.activeTechNum = parseInt(techBtn.dataset.techNum, 10);
        renderTechniquesLab();
        return;
      }

      const catPill = e.target.closest('[data-cat-id]');
      if (catPill) {
        state.studioFilter = catPill.dataset.catId;
        initStudioFilters();
        renderStudioGrid();
        return;
      }

      const varBtn = e.target.closest('[data-variant-slug]');
      if (varBtn) {
        const vSlug = varBtn.dataset.variantSlug;
        const vIdx = parseInt(varBtn.dataset.variantIdx || '0', 10);
        state.pieceVariantIdx[vSlug] = vIdx;
        const isCur = state.currentPiece && state.currentPiece.slug === vSlug;
        const spIdx = isCur ? state.currentSpeedIdx : 1; // default to Medio (92 BPM) when starting fresh!
        loadAndPlayPiece(vSlug, spIdx, true, isCur && !audio.paused);
        if (!el('scoreModal').hidden && el('scoreModal').getAttribute('data-open-slug') === vSlug) {
          openScoreModalByPiece(vSlug);
        }
        return;
      }

      const playBtn = e.target.closest('[data-play-slug]');
      if (playBtn) {
        loadAndPlayPiece(playBtn.dataset.playSlug, parseInt(playBtn.dataset.speedIdx || '2', 10), true);
        return;
      }

      const dockSp = e.target.closest('[data-dock-speed]');
      if (dockSp && state.currentPiece) {
        const wasPlaying = !audio.paused;
        loadAndPlayPiece(state.currentPiece.slug, parseInt(dockSp.dataset.dockSpeed, 10), wasPlaying);
        return;
      }

      const modalSlugBtn = e.target.closest('[data-modal-slug]');
      if (modalSlugBtn) {
        openScoreModalByPiece(modalSlugBtn.dataset.modalSlug);
        return;
      }

      const modalImgBtn = e.target.closest('[data-modal-img]');
      if (modalImgBtn) {
        openGenericModal(modalImgBtn.dataset.modalImg, modalImgBtn.dataset.modalTitle || 'Vista ampliada', modalImgBtn.dataset.modalPdf || '');
      }
    });

    // Reader controls
    el('prevPageBtn').addEventListener('click', () => {
      state.activePageIdx = Math.max(0, state.activePageIdx - 1);
      updateReaderPageDisplay();
    });
    el('nextPageBtn').addEventListener('click', () => {
      state.activePageIdx += 1;
      updateReaderPageDisplay();
    });
    el('zoomInBtn').addEventListener('click', () => {
      state.zoomPct = Math.min(185, state.zoomPct + 15);
      el('zoomResetBtn').textContent = `${state.zoomPct}%`;
      updateReaderPageDisplay();
    });
    el('zoomOutBtn').addEventListener('click', () => {
      state.zoomPct = Math.max(60, state.zoomPct - 15);
      el('zoomResetBtn').textContent = `${state.zoomPct}%`;
      updateReaderPageDisplay();
    });
    el('zoomResetBtn').addEventListener('click', () => {
      state.zoomPct = 100;
      el('zoomResetBtn').textContent = '100%';
      updateReaderPageDisplay();
    });
    el('fullscreenReaderBtn').addEventListener('click', () => {
      const stage = el('readerStage');
      if (!document.fullscreenElement) {
        stage.requestFullscreen?.();
      } else {
        document.exitFullscreen?.();
      }
    });

    // Search input
    el('studioSearch').addEventListener('input', (e) => {
      state.studioQuery = e.target.value;
      renderStudioGrid();
    });

    // Modal close
    el('closeModalBtn').addEventListener('click', () => { el('scoreModal').hidden = true; });
    el('scoreModal').addEventListener('click', (e) => {
      if (e.target === el('scoreModal')) el('scoreModal').hidden = true;
    });

    // Dock controls
    el('playPauseBtn').addEventListener('click', () => {
      if (!state.currentPiece && state.catalog?.pieces?.length) {
        loadAndPlayPiece(state.catalog.pieces[0].slug, 2, true);
        return;
      }
      if (audio.paused) audio.play().catch(() => {});
      else audio.pause();
    });
    el('seekBackBtn').addEventListener('click', () => { audio.currentTime = Math.max(0, audio.currentTime - 5); });
    el('seekFwdBtn').addEventListener('click', () => { audio.currentTime = Math.min(audio.duration || 0, audio.currentTime + 5); });
    el('prevTrackBtn').addEventListener('click', () => stepAdjacentPiece(-1));
    el('nextTrackBtn').addEventListener('click', () => stepAdjacentPiece(1));
    el('loopToggleBtn').addEventListener('click', () => {
      state.loop = !state.loop;
      audio.loop = state.loop;
      el('loopToggleBtn').classList.toggle('active', state.loop);
    });
    el('dockViewScoreBtn').addEventListener('click', () => {
      if (state.currentPiece) openScoreModalByPiece(state.currentPiece.slug);
    });

    el('seekSlider').addEventListener('input', (e) => {
      if (audio.duration) {
        audio.currentTime = (parseFloat(e.target.value) / 1000) * audio.duration;
      }
    });
    el('fineRateSlider').addEventListener('input', (e) => {
      state.fineRate = parseInt(e.target.value, 10) / 100;
      applyEffectivePlaybackRate();
    });

    audio.addEventListener('play', () => { el('playPauseBtn').textContent = '⏸'; });
    audio.addEventListener('pause', () => { el('playPauseBtn').textContent = '▶'; });
    audio.addEventListener('loadedmetadata', () => {
      el('durTimeLbl').textContent = fmtTime(audio.duration);
      applyEffectivePlaybackRate();
    });
    audio.addEventListener('timeupdate', () => {
      el('curTimeLbl').textContent = fmtTime(audio.currentTime);
      if (audio.duration) {
        el('seekSlider').value = Math.round((audio.currentTime / audio.duration) * 1000);
      }
    });

    // Keyboard shortcuts
    document.addEventListener('keydown', (e) => {
      if (e.key === 'Escape' && !el('scoreModal').hidden) {
        el('scoreModal').hidden = true;
        return;
      }
      if (['INPUT', 'SELECT', 'TEXTAREA'].includes(document.activeElement?.tagName)) return;
      if (state.activeView === 'reader') {
        if (e.key === 'ArrowLeft') {
          state.activePageIdx = Math.max(0, state.activePageIdx - 1);
          updateReaderPageDisplay();
        } else if (e.key === 'ArrowRight') {
          state.activePageIdx += 1;
          updateReaderPageDisplay();
        }
      }
      if (e.code === 'Space' && state.currentPiece) {
        e.preventDefault();
        if (audio.paused) audio.play().catch(() => {});
        else audio.pause();
      }
    });
  }

  // ==================== BOOTSTRAP ====================
  async function init() {
    const res = await fetch(`assets/catalog.json?t=${Date.now()}`, { cache: 'no-store' });
    state.catalog = await res.json();

    el('countBooks').textContent = state.catalog.books.length;
    el('countPieces').textContent = state.catalog.pieces.length;
    el('countPlates').textContent = state.catalog.plates.length;
    if (el('statBooksTotal')) el('statBooksTotal').textContent = state.catalog.books.length;
    if (el('statPiecesTotal')) el('statPiecesTotal').textContent = state.catalog.pieces.length;
    el('statMp3Total').textContent = state.catalog.stats.totalMp3Files;

    renderHomeShelves();
    initReaderSelect();
    state.activeBookId = state.catalog.books[0].id;
    renderReaderBook();
    renderTechniquesLab();
    initStudioFilters();
    renderStudioGrid();
    renderPlatesGallery();
    bindEvents();

    // Pre-select Concert Etude No. 1 in Dock (without autoplay) so player is ready on 1st click
    const firstEtude = state.catalog.pieces.find((p) => p.slug.startsWith('Concierto_Estudio_01'));
    if (firstEtude) loadAndPlayPiece(firstEtude.slug, 2, false);
  }

  init().catch((err) => {
    console.error('Error cargando el catálogo:', err);
  });
})();
