(() => {
  'use strict';

  const ENSEMBLE_MODES = [
    {
      id: 'bdla',
      withBdla: true,
      acc: 'sola',
      shortLabel: '🪕 Sola',
      dockLabel: '🪕 Bandola sola',
      desc: 'Escuchar únicamente la Bandola solista',
      gains: [1.0, 0.0, 0.0],
      scoreKey: 'sola',
    },
    {
      id: 'bdla_mrc',
      withBdla: true,
      acc: 'mrc',
      shortLabel: '🪇 +Maracas',
      dockLabel: '🪇 Bandola + Maracas',
      desc: 'Bandola acompañada por Maracas llaneras (Macho y Hembra)',
      gains: [1.0, 0.0, 1.0],
      scoreKey: 'maracas',
    },
    {
      id: 'bdla_ctro',
      withBdla: true,
      acc: 'ctro',
      shortLabel: '🎸 +Cuatro',
      dockLabel: '🎸 Bandola + Cuatro',
      desc: 'Bandola acompañada por Cuatro llanero (y Bajo en piezas de trío)',
      gains: [1.0, 0.88, 0.0],
      scoreKey: 'cuatro',
    },
    {
      id: 'bdla_all',
      withBdla: true,
      acc: 'all',
      shortLabel: '🎶 +Conjunto',
      dockLabel: '🎶 Conjunto con Bandola',
      desc: 'Conjunto completo: Bandola + Cuatro y Maracas llaneras',
      gains: [1.0, 0.84, 0.96],
      scoreKey: 'conjunto',
    },
    {
      id: 'no_bdla_mrc',
      withBdla: false,
      acc: 'mrc',
      shortLabel: '🪇 Solo Maracas',
      dockLabel: '🎯 SIN Bandola · Solo Maracas',
      desc: 'Modo Práctica SIN Bandola: claqueta previa + Maracas solas para que toques tú la Bandola',
      gains: [0.0, 0.0, 1.18],
      scoreKey: 'maracas',
    },
    {
      id: 'no_bdla_ctro',
      withBdla: false,
      acc: 'ctro',
      shortLabel: '🎸 Solo Cuatro',
      dockLabel: '🎯 SIN Bandola · Solo Cuatro',
      desc: 'Modo Práctica SIN Bandola: claqueta previa + Cuatro solo (y Bajo en tríos) para que toques tú la Bandola',
      gains: [0.0, 1.12, 0.0],
      scoreKey: 'cuatro',
    },
    {
      id: 'no_bdla_all',
      withBdla: false,
      acc: 'all',
      shortLabel: '🎶 Cuatro y Maracas',
      dockLabel: '🎯 SIN Bandola · Cuatro y Maracas',
      desc: 'Modo Práctica SIN Bandola: pista completa de Cuatro y Maracas con claqueta previa para tocar encima',
      gains: [0.0, 1.06, 1.08],
      scoreKey: 'conjunto',
    },
  ];

  const MODE_BY_ID = Object.fromEntries(ENSEMBLE_MODES.map((m) => [m.id, m]));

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
    pieceModeMap: {}, // slug -> mode id in ENSEMBLE_MODES
    fineRate: 1.0,
    loop: false,
  };

  function getPieceModeId(piece) {
    if (!piece || !piece.hasEnsemble) return 'bdla';
    const saved = state.pieceModeMap[piece.slug];
    if (saved && MODE_BY_ID[saved]) return saved;
    return piece.isTrio ? 'bdla_ctro' : 'bdla';
  }

  function getPieceMode(piece) {
    return MODE_BY_ID[getPieceModeId(piece)] || ENSEMBLE_MODES[0];
  }

  function getActiveScoreAssets(piece) {
    if (!piece) return null;
    if (piece.scoreVariants) {
      const m = getPieceMode(piece);
      if (piece.scoreVariants[m.scoreKey]) {
        return { ...piece, ...piece.scoreVariants[m.scoreKey] };
      }
    }
    return piece;
  }

  function renderVariantBarHtml(piece, compact = false) {
    if (!piece || !piece.hasEnsemble) return '';
    const curId = getPieceModeId(piece);
    const ctroSuffix = piece.isTrio ? '+Bajo' : '';
    const withBdlaModes = ENSEMBLE_MODES.filter((m) => m.withBdla);
    const noBdlaModes = ENSEMBLE_MODES.filter((m) => !m.withBdla);

    const fmtLbl = (m) => {
      if (!piece.isTrio) return m.shortLabel;
      if (m.id === 'bdla_ctro') return `🎸 +Cuatro${ctroSuffix}`;
      if (m.id === 'no_bdla_ctro') return `🎸 Cuatro${ctroSuffix}`;
      return m.shortLabel;
    };

    return `
      <div class="variant-bar" data-ensemble-bar="${piece.slug}">
        <div class="variant-row">
          <span class="variant-lbl">${compact ? '🔊 Con Bandola:' : '🔊 Escuchar con Bandola:'}</span>
          ${withBdlaModes.map((m) => `
            <button class="variant-pill ${m.id === curId ? 'active' : ''}" data-mode-slug="${piece.slug}" data-mode-id="${m.id}" title="${m.desc}">
              ${fmtLbl(m)}
            </button>
          `).join('')}
        </div>
        <div class="variant-row variant-row-practice">
          <span class="variant-lbl practice-lbl">${compact ? '🎯 Sin Bandola:' : '🎯 Practicar SIN Bandola (tú tocas):'}</span>
          ${noBdlaModes.map((m) => `
            <button class="variant-pill practice-pill ${m.id === curId ? 'active' : ''}" data-mode-slug="${piece.slug}" data-mode-id="${m.id}" title="${m.desc}">
              ${fmtLbl(m)}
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
        const src = getActiveScoreAssets(p);
        const isCurrent = state.currentPiece && state.currentPiece.slug === p.slug;
        return `
        <div class="reader-audio-item" data-piece-slug="${p.slug}">
          <span class="reader-audio-title"><span class="badge badge-terra">${p.badge}</span> ${p.shortTitle}</span>
          ${renderVariantBarHtml(p, true)}
          <div class="mini-speed-row">
            ${p.speeds.map((sp, sIdx) => `
              <button class="mini-btn ${isCurrent && state.currentSpeedIdx === sIdx ? 'playing' : ''}" data-play-slug="${p.slug}" data-speed-idx="${sIdx}">▶ ${sp.label}</button>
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
          ${renderVariantBarHtml(piece, false)}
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
      if (cat === 'ENSEMBLE') {
        if (!p.hasEnsemble) return false;
      } else if (cat !== 'ALL' && p.category !== cat) {
        return false;
      }
      if (!q) return true;
      return norm(`${p.title} ${p.badge} ${p.categoryLabel} ${p.timeSig} ${p.slug}`).includes(q);
    });

    el('studioResultsMeta').textContent = `Mostrando ${state.filteredPieces.length} de ${state.catalog.pieces.length} partituras (${state.catalog.stats.totalEnsemblePieces || 194} con Conjunto Llanero interactivo y modo Sin Bandola)`;

    const grid = el('piecesGrid');
    grid.innerHTML = state.filteredPieces.map((p) => {
      const isPlaying = state.currentPiece && state.currentPiece.slug === p.slug;
      const src = getActiveScoreAssets(p);
      return `
        <article class="piece-card ${isPlaying ? 'playing-card' : ''}" data-card-slug="${p.slug}">
          <div class="piece-top">
            <span class="badge ${p.category.startsWith('CONCIERTO') ? 'badge-terra' : 'badge-primary'}">${p.categoryShort} · ${p.badge}</span>
            <span class="piece-meta-mono">${p.timeSig} · ${p.bars} comp.${p.hasEnsemble ? ' · 🎶 Conjunto' : ''}</span>
          </div>
          <div class="piece-title">${p.title}</div>
          ${renderVariantBarHtml(p, false)}
          <div class="piece-speeds">
            ${p.speeds.map((sp, sIdx) => `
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
    const src = getActiveScoreAssets(p);
    const curMode = getPieceMode(p);
    el('scoreModal').setAttribute('data-open-slug', p.slug);
    el('modalBadge').textContent = `${p.categoryShort} · ${p.badge}`;
    el('modalTitle').textContent = p.hasEnsemble
      ? `${p.title} — [${curMode.dockLabel}]`
      : p.title;
    el('modalImg').src = src.scoreImg;

    const modalModesHtml = p.hasEnsemble
      ? ENSEMBLE_MODES.map((m) => `
          <button class="variant-pill ${!m.withBdla ? 'practice-pill' : ''} ${m.id === curMode.id ? 'active' : ''}" data-mode-slug="${p.slug}" data-mode-id="${m.id}" title="${m.desc}">
            ${m.withBdla ? m.shortLabel : `🎯 ${m.shortLabel}`}
          </button>
        `).join('')
      : '';

    el('modalActions').innerHTML = `
      ${modalModesHtml}
      ${p.speeds.map((sp, sIdx) => `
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

  // ==================== DUAL AUDIO ENGINE (HTML5 <audio> + WEB AUDIO MULTI-STEM MIXER) ====================
  const audio = el('audioEngine');

  const stemEngine = {
    ctx: null,
    comp: null,
    gains: null, // [gainBdla, gainCtro, gainMrc]
    sources: null, // [srcBdla, srcCtro, srcMrc]
    cache: new Map(), // key `${slug}::${speedIdx}` -> { bdla: AudioBuffer, ctro: AudioBuffer, mrc: AudioBuffer, duration: number }
    maxCacheEntries: 6,
    activeKey: null,
    buffers: null,
    duration: 0,
    offsetSec: 0,
    startedAtCtxTime: 0,
    effRate: 1.0,
    isPlaying: false,
    isLoading: false,
    loadToken: 0,
    genId: 0,
    rafId: null,
  };

  function ensureAudioContext() {
    if (!stemEngine.ctx) {
      const AC = window.AudioContext || window.webkitAudioContext;
      const ctx = new AC();
      const comp = ctx.createDynamicsCompressor();
      comp.threshold.value = -1.5;
      comp.knee.value = 6;
      comp.ratio.value = 12;
      comp.attack.value = 0.003;
      comp.release.value = 0.08;
      comp.connect(ctx.destination);

      const gB = ctx.createGain();
      const gC = ctx.createGain();
      const gM = ctx.createGain();
      gB.connect(comp);
      gC.connect(comp);
      gM.connect(comp);

      stemEngine.ctx = ctx;
      stemEngine.comp = comp;
      stemEngine.gains = [gB, gC, gM];
    }
    if (stemEngine.ctx.state === 'suspended') {
      stemEngine.ctx.resume().catch(() => {});
    }
    return stemEngine.ctx;
  }

  function isUsingStems() {
    return Boolean(state.currentPiece && state.currentPiece.hasEnsemble);
  }

  function isPlayerPaused() {
    if (isUsingStems()) return !stemEngine.isPlaying;
    return audio.paused;
  }

  function getStemCurrentTime() {
    if (!stemEngine.buffers) return stemEngine.offsetSec || 0;
    if (!stemEngine.isPlaying || !stemEngine.ctx) {
      return Math.max(0, Math.min(stemEngine.offsetSec, stemEngine.duration || 0));
    }
    const elapsed = Math.max(0, stemEngine.ctx.currentTime - stemEngine.startedAtCtxTime) * stemEngine.effRate;
    const raw = stemEngine.offsetSec + elapsed;
    if (state.loop && stemEngine.duration > 0) {
      return raw % stemEngine.duration;
    }
    return Math.min(raw, stemEngine.duration);
  }

  function stopStemSourcesOnly() {
    stemEngine.genId += 1;
    if (stemEngine.sources) {
      stemEngine.sources.forEach((s) => {
        if (s) {
          try { s.onended = null; s.stop(); } catch (_) {}
          try { s.disconnect(); } catch (_) {}
        }
      });
      stemEngine.sources = null;
    }
    stemEngine.isPlaying = false;
    if (stemEngine.rafId) {
      cancelAnimationFrame(stemEngine.rafId);
      stemEngine.rafId = null;
    }
  }

  function applyStemGains(piece, immediate = false) {
    if (!stemEngine.gains || !stemEngine.ctx) return;
    const mode = getPieceMode(piece);
    const now = stemEngine.ctx.currentTime;
    mode.gains.forEach((gVal, idx) => {
      const param = stemEngine.gains[idx].gain;
      param.cancelScheduledValues(now);
      if (immediate) {
        param.setValueAtTime(gVal, now);
      } else {
        param.setTargetAtTime(gVal, now, 0.015);
      }
    });
  }

  function updateScrubberUi(curSec, durSec) {
    el('curTimeLbl').textContent = fmtTime(curSec);
    el('durTimeLbl').textContent = fmtTime(durSec);
    if (durSec > 0) {
      el('seekSlider').value = Math.round((curSec / durSec) * 1000);
    } else {
      el('seekSlider').value = 0;
    }
  }

  function tickStemProgress() {
    if (!stemEngine.isPlaying) return;
    const cur = getStemCurrentTime();
    updateScrubberUi(cur, stemEngine.duration);
    if (!state.loop && stemEngine.duration > 0 && cur >= stemEngine.duration - 0.02) {
      stopStemSourcesOnly();
      stemEngine.offsetSec = 0;
      el('playPauseBtn').textContent = '▶';
      updateScrubberUi(0, stemEngine.duration);
      return;
    }
    stemEngine.rafId = requestAnimationFrame(tickStemProgress);
  }

  function startStemPlaybackFromOffset(offsetSec) {
    if (!stemEngine.buffers || !state.currentPiece) return;
    const ctx = ensureAudioContext();
    stopStemSourcesOnly();

    const dur = stemEngine.duration;
    const safeOffset = Math.max(0, Math.min(offsetSec, Math.max(0, dur - 0.05)));
    stemEngine.offsetSec = safeOffset;

    const sp = state.currentPiece.speeds[state.currentSpeedIdx] || state.currentPiece.speeds[0];
    const baseRate = sp ? (sp.baseRate || 1.0) : 1.0;
    const eff = Math.max(0.45, Math.min(1.6, baseRate * state.fineRate));
    stemEngine.effRate = eff;

    applyStemGains(state.currentPiece, true);

    const myGen = stemEngine.genId;
    const bufs = [stemEngine.buffers.bdla, stemEngine.buffers.ctro, stemEngine.buffers.mrc];
    const srcs = bufs.map((buf, idx) => {
      const src = ctx.createBufferSource();
      src.buffer = buf;
      src.loop = state.loop;
      src.playbackRate.value = eff;
      src.connect(stemEngine.gains[idx]);
      return src;
    });

    srcs[0].onended = () => {
      if (stemEngine.genId !== myGen) return;
      if (!state.loop) {
        stopStemSourcesOnly();
        stemEngine.offsetSec = 0;
        el('playPauseBtn').textContent = '▶';
        updateScrubberUi(0, stemEngine.duration);
      }
    };

    const tStart = ctx.currentTime + 0.012;
    srcs.forEach((s) => s.start(tStart, safeOffset));
    stemEngine.sources = srcs;
    stemEngine.startedAtCtxTime = tStart;
    stemEngine.isPlaying = true;
    el('playPauseBtn').textContent = '⏸';
    stemEngine.rafId = requestAnimationFrame(tickStemProgress);
  }

  function pauseStemPlayback() {
    if (!stemEngine.isPlaying) return;
    stemEngine.offsetSec = getStemCurrentTime();
    stopStemSourcesOnly();
    el('playPauseBtn').textContent = '▶';
  }

  function seekPlayerTo(targetSec) {
    if (isUsingStems()) {
      const clamped = Math.max(0, Math.min(targetSec, stemEngine.duration || 0));
      if (stemEngine.isPlaying) {
        startStemPlaybackFromOffset(clamped);
      } else {
        stemEngine.offsetSec = clamped;
        updateScrubberUi(clamped, stemEngine.duration || 0);
      }
    } else if (audio.duration) {
      audio.currentTime = Math.max(0, Math.min(targetSec, audio.duration));
    }
  }

  async function fetchAndDecodeStemSet(piece, speedIdx) {
    const cacheKey = `${piece.slug}::${speedIdx}`;
    if (stemEngine.cache.has(cacheKey)) {
      const hit = stemEngine.cache.get(cacheKey);
      stemEngine.cache.delete(cacheKey);
      stemEngine.cache.set(cacheKey, hit);
      return hit;
    }

    const ctx = ensureAudioContext();
    const sp = piece.speeds[speedIdx];
    const urls = [sp.stems.bdla, sp.stems.ctro, sp.stems.mrc];
    const decoded = await Promise.all(
      urls.map(async (u) => {
        const r = await fetch(u);
        if (!r.ok) throw new Error(`HTTP ${r.status} loading ${u}`);
        const ab = await r.arrayBuffer();
        return ctx.decodeAudioData(ab);
      })
    );

    const entry = {
      bdla: decoded[0],
      ctro: decoded[1],
      mrc: decoded[2],
      duration: Math.max(decoded[0].duration, decoded[1].duration, decoded[2].duration),
    };

    if (stemEngine.cache.size >= stemEngine.maxCacheEntries) {
      const oldestKey = stemEngine.cache.keys().next().value;
      stemEngine.cache.delete(oldestKey);
    }
    stemEngine.cache.set(cacheKey, entry);
    return entry;
  }

  function applyEffectivePlaybackRate() {
    if (!state.currentPiece) return;
    const sp = state.currentPiece.speeds[state.currentSpeedIdx] || state.currentPiece.speeds[0];
    const baseRate = sp ? (sp.baseRate || 1.0) : 1.0;
    const eff = Math.max(0.45, Math.min(1.6, baseRate * state.fineRate));
    el('fineRateLbl').textContent = `${state.fineRate.toFixed(2)}×`;

    if (isUsingStems()) {
      if (stemEngine.isPlaying && stemEngine.ctx && stemEngine.sources) {
        stemEngine.offsetSec = getStemCurrentTime();
        stemEngine.startedAtCtxTime = stemEngine.ctx.currentTime;
        stemEngine.effRate = eff;
        stemEngine.sources.forEach((s) => {
          if (s) s.playbackRate.value = eff;
        });
      } else {
        stemEngine.effRate = eff;
      }
    } else {
      audio.preservesPitch = true;
      audio.mozPreservesPitch = true;
      audio.webkitPreservesPitch = true;
      audio.playbackRate = eff;
    }
  }

  function updateDockMetadataAndControls() {
    const piece = state.currentPiece;
    if (!piece) return;
    const src = getActiveScoreAssets(piece);
    const sp = piece.speeds[state.currentSpeedIdx] || piece.speeds[0];
    const mode = getPieceMode(piece);

    el('dockBadge').textContent = `${piece.categoryShort} · ${piece.badge}`;
    el('dockTitle').textContent = piece.title;
    const ensLabel = piece.hasEnsemble ? ` · ${mode.dockLabel}` : '';
    el('dockSub').textContent = `${sp.icon} ${sp.label} (${sp.bpm} BPM)${ensLabel} · Compás ${piece.timeSig}`;
    el('dockViewScoreBtn').hidden = false;
    el('dockDownloadMp3').href = sp.url;
    if (el('dockDownloadPdf')) el('dockDownloadPdf').href = src.scorePdf;
    el('dockDownloadMscz').href = src.mscz;

    const dockVarBox = el('dockVariantPills');
    if (dockVarBox) {
      if (piece.hasEnsemble) {
        dockVarBox.hidden = false;
        const flipTargetId = mode.withBdla
          ? (mode.acc === 'sola' ? 'no_bdla_all' : `no_bdla_${mode.acc}`)
          : `bdla_${mode.acc}`;
        dockVarBox.innerHTML = `
          ${ENSEMBLE_MODES.filter((m) => m.withBdla).map((m) => {
            const targetId = (!mode.withBdla && m.acc !== 'sola') ? `no_bdla_${m.acc}` : m.id;
            const targetMode = MODE_BY_ID[targetId];
            const isActive = (targetId === mode.id);
            const extraCls = (!mode.withBdla && m.acc !== 'sola') ? 'practice-pill' : '';
            return `<button class="variant-pill ${extraCls} ${isActive ? 'active' : ''}" data-mode-slug="${piece.slug}" data-mode-id="${targetId}" title="${targetMode.desc}">${targetMode.shortLabel}</button>`;
          }).join('')}
          <button class="variant-pill mute-toggle-pill ${!mode.withBdla ? 'active' : ''}" data-mode-slug="${piece.slug}" data-mode-id="${flipTargetId}" title="Alternar al instante Con Bandola / SIN Bandola (pista para tocar tú encima)">
            ${mode.withBdla ? '🎯 Practicar SIN Bandola' : '🔊 Volver CON Bandola'}
          </button>
        `;
      } else {
        dockVarBox.hidden = true;
        dockVarBox.innerHTML = '';
      }
    }

    const pillsBox = el('dockSpeedPills');
    pillsBox.innerHTML = piece.speeds.map((sItem, idx) => `
      <button class="speed-pill ${idx === state.currentSpeedIdx ? 'active' : ''}" data-dock-speed="${idx}">
        ${sItem.icon} ${sItem.label} (${sItem.bpm})
      </button>
    `).join('');
  }

  function refreshActiveViewsForModeChange(slug) {
    updateDockMetadataAndControls();
    // Update active state of any visible mode buttons for this slug without full scroll jump!
    const piece = state.catalog.pieces.find((x) => x.slug === slug);
    if (!piece) return;
    const curId = getPieceModeId(piece);
    document.querySelectorAll(`[data-ensemble-bar="${slug}"] [data-mode-id]`).forEach((btn) => {
      btn.classList.toggle('active', btn.dataset.modeId === curId);
    });
    if (!el('scoreModal').hidden && el('scoreModal').getAttribute('data-open-slug') === slug) {
      openScoreModalByPiece(slug);
    }
  }

  async function loadAndPlayPiece(slug, speedIdx = 2, autoPlay = true, preserveTime = false) {
    const piece = state.catalog.pieces.find((p) => p.slug === slug);
    if (!piece) return;
    const validIdx = Math.max(0, Math.min(speedIdx, piece.speeds.length - 1));
    const sp = piece.speeds[validIdx];

    const prevTime = preserveTime
      ? (isUsingStems() ? getStemCurrentTime() : (audio.currentTime || 0))
      : 0;

    state.currentPiece = piece;
    state.currentSpeedIdx = validIdx;
    updateDockMetadataAndControls();

    if (state.activeView === 'studio') {
      renderStudioGrid();
    } else if (state.activeView === 'reader') {
      renderReaderBook();
    }

    // ---- BRANCH A: MULTI-STEM ENSEMBLE ENGINE (194 MUSICAL PIECES) ----
    if (piece.hasEnsemble && sp.stems) {
      if (!audio.paused) audio.pause();
      const targetKey = `${slug}::${validIdx}`;
      const myToken = ++stemEngine.loadToken;

      if (stemEngine.activeKey === targetKey && stemEngine.buffers) {
        applyStemGains(piece, false);
        if (autoPlay && !stemEngine.isPlaying) {
          startStemPlaybackFromOffset(preserveTime ? prevTime : stemEngine.offsetSec);
        } else if (!autoPlay) {
          updateScrubberUi(stemEngine.offsetSec, stemEngine.duration);
        }
        return;
      }

      stopStemSourcesOnly();
      stemEngine.isLoading = true;
      el('dockSub').textContent = `⏳ Cargando pistas de conjunto (${sp.label} ${sp.bpm} BPM)...`;

      try {
        const entry = await fetchAndDecodeStemSet(piece, validIdx);
        if (myToken !== stemEngine.loadToken) return;
        stemEngine.isLoading = false;
        stemEngine.activeKey = targetKey;
        stemEngine.buffers = entry;
        stemEngine.duration = entry.duration;
        stemEngine.offsetSec = (preserveTime && prevTime < entry.duration - 0.2) ? prevTime : 0;
        updateDockMetadataAndControls();
        updateScrubberUi(stemEngine.offsetSec, entry.duration);
        if (autoPlay) {
          startStemPlaybackFromOffset(stemEngine.offsetSec);
        } else {
          el('playPauseBtn').textContent = '▶';
        }
      } catch (err) {
        console.error('Fallback a MP3 simple por error en stems:', err);
        stemEngine.isLoading = false;
        audio.src = sp.url;
        audio.loop = state.loop;
        applyEffectivePlaybackRate();
        if (autoPlay) audio.play().catch(() => {});
      }
      return;
    }

    // ---- BRANCH B: STANDARD HTML5 <audio> ENGINE (MECHANICAL EXERCISES) ----
    stopStemSourcesOnly();
    stemEngine.activeKey = null;
    stemEngine.buffers = null;
    el('playPauseBtn').textContent = '▶';

    const sameUrl = audio.getAttribute('data-src') === sp.url;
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
    if (autoPlay) {
      audio.play().catch(() => {});
    }
  }

  function selectEnsembleMode(slug, modeId) {
    if (!MODE_BY_ID[modeId]) return;
    state.pieceModeMap[slug] = modeId;
    const isCur = state.currentPiece && state.currentPiece.slug === slug;

    if (isCur && stemEngine.buffers && stemEngine.activeKey === `${slug}::${state.currentSpeedIdx}`) {
      applyStemGains(state.currentPiece, false);
      refreshActiveViewsForModeChange(slug);
      if (!stemEngine.isPlaying) {
        startStemPlaybackFromOffset(stemEngine.offsetSec);
      }
      return;
    }

    const spIdx = isCur ? state.currentSpeedIdx : 1; // Medio por defecto al iniciar práctica de conjunto
    loadAndPlayPiece(slug, spIdx, true, false);
    if (!el('scoreModal').hidden && el('scoreModal').getAttribute('data-open-slug') === slug) {
      openScoreModalByPiece(slug);
    }
  }

  // Client-side stereo WAV mix exporter so students can download any `Sin Bandola` or `Conjunto` mix!
  async function downloadCurrentActiveTrack(e) {
    const piece = state.currentPiece;
    if (!piece || !piece.hasEnsemble) return; // let native <a download> handle plain MP3
    const mode = getPieceMode(piece);
    if (mode.id === 'bdla' && !piece.isTrio) return; // plain solo MP3 already matches!

    e.preventDefault();
    const origText = el('dockDownloadMp3').textContent;
    el('dockDownloadMp3').textContent = '⏳ Mezclando...';
    try {
      const entry = await fetchAndDecodeStemSet(piece, state.currentSpeedIdx);
      const sr = entry.bdla.sampleRate;
      const len = Math.max(entry.bdla.length, entry.ctro.length, entry.mrc.length);
      const [gB, gC, gM] = mode.gains;

      const getCh = (buf, ch) => buf.getChannelData(Math.min(ch, buf.numberOfChannels - 1));
      const bL = getCh(entry.bdla, 0), bR = getCh(entry.bdla, 1);
      const cL = getCh(entry.ctro, 0), cR = getCh(entry.ctro, 1);
      const mL = getCh(entry.mrc, 0), mR = getCh(entry.mrc, 1);

      const wavBytes = 44 + len * 4;
      const ab = new ArrayBuffer(wavBytes);
      const dv = new DataView(ab);
      const writeStr = (off, s) => { for (let i = 0; i < s.length; i++) dv.setUint8(off + i, s.charCodeAt(i)); };

      writeStr(0, 'RIFF');
      dv.setUint32(4, wavBytes - 8, true);
      writeStr(8, 'WAVE');
      writeStr(12, 'fmt ');
      dv.setUint32(16, 16, true);
      dv.setUint16(20, 1, true); // PCM
      dv.setUint16(22, 2, true); // Stereo
      dv.setUint32(24, sr, true);
      dv.setUint32(28, sr * 4, true);
      dv.setUint16(32, 4, true);
      dv.setUint16(34, 16, true);
      writeStr(36, 'data');
      dv.setUint32(40, len * 4, true);

      let pos = 44;
      for (let i = 0; i < len; i++) {
        let sL = (i < bL.length ? bL[i] * gB : 0) + (i < cL.length ? cL[i] * gC : 0) + (i < mL.length ? mL[i] * gM : 0);
        let sR = (i < bR.length ? bR[i] * gB : 0) + (i < cR.length ? cR[i] * gC : 0) + (i < mR.length ? mR[i] * gM : 0);
        if (sL > 0.96) sL = 0.96; else if (sL < -0.96) sL = -0.96;
        if (sR > 0.96) sR = 0.96; else if (sR < -0.96) sR = -0.96;
        dv.setInt16(pos, sL < 0 ? sL * 0x8000 : sL * 0x7FFF, true);
        dv.setInt16(pos + 2, sR < 0 ? sR * 0x8000 : sR * 0x7FFF, true);
        pos += 4;
      }

      const sp = piece.speeds[state.currentSpeedIdx];
      const blob = new Blob([ab], { type: 'audio/wav' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = `${piece.slug}_${mode.id}_${sp.label.toLowerCase()}_${sp.bpm}bpm.wav`;
      document.body.appendChild(a);
      a.click();
      a.remove();
      setTimeout(() => URL.revokeObjectURL(url), 4000);
    } catch (err) {
      console.error('Error exportando mezcla WAV:', err);
    } finally {
      el('dockDownloadMp3').textContent = origText;
    }
  }

  function togglePlayPause() {
    if (!state.currentPiece && state.catalog?.pieces?.length) {
      loadAndPlayPiece(state.catalog.pieces[0].slug, 2, true);
      return;
    }
    if (isUsingStems()) {
      if (stemEngine.isPlaying) {
        pauseStemPlayback();
      } else if (stemEngine.buffers && stemEngine.activeKey === `${state.currentPiece.slug}::${state.currentSpeedIdx}`) {
        startStemPlaybackFromOffset(stemEngine.offsetSec);
      } else {
        loadAndPlayPiece(state.currentPiece.slug, state.currentSpeedIdx, true);
      }
    } else {
      if (audio.paused) audio.play().catch(() => {});
      else audio.pause();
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

      const modeBtn = e.target.closest('[data-mode-slug]');
      if (modeBtn) {
        selectEnsembleMode(modeBtn.dataset.modeSlug, modeBtn.dataset.modeId);
        return;
      }

      const playBtn = e.target.closest('[data-play-slug]');
      if (playBtn) {
        loadAndPlayPiece(playBtn.dataset.playSlug, parseInt(playBtn.dataset.speedIdx || '2', 10), true);
        return;
      }

      const dockSp = e.target.closest('[data-dock-speed]');
      if (dockSp && state.currentPiece) {
        const wasPlaying = !isPlayerPaused();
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
    el('playPauseBtn').addEventListener('click', togglePlayPause);
    el('seekBackBtn').addEventListener('click', () => {
      const cur = isUsingStems() ? getStemCurrentTime() : (audio.currentTime || 0);
      seekPlayerTo(cur - 5);
    });
    el('seekFwdBtn').addEventListener('click', () => {
      const cur = isUsingStems() ? getStemCurrentTime() : (audio.currentTime || 0);
      seekPlayerTo(cur + 5);
    });
    el('prevTrackBtn').addEventListener('click', () => stepAdjacentPiece(-1));
    el('nextTrackBtn').addEventListener('click', () => stepAdjacentPiece(1));
    el('loopToggleBtn').addEventListener('click', () => {
      state.loop = !state.loop;
      audio.loop = state.loop;
      if (stemEngine.sources) {
        if (stemEngine.isPlaying) {
          // Capture modular offset before toggling loop flag on active buffer sources
          const cur = getStemCurrentTime();
          stemEngine.offsetSec = cur;
          if (stemEngine.ctx) stemEngine.startedAtCtxTime = stemEngine.ctx.currentTime;
        }
        stemEngine.sources.forEach((s) => { if (s) s.loop = state.loop; });
      }
      el('loopToggleBtn').classList.toggle('active', state.loop);
    });
    el('dockViewScoreBtn').addEventListener('click', () => {
      if (state.currentPiece) openScoreModalByPiece(state.currentPiece.slug);
    });
    el('dockDownloadMp3').addEventListener('click', downloadCurrentActiveTrack);

    el('seekSlider').addEventListener('input', (e) => {
      const dur = isUsingStems() ? stemEngine.duration : audio.duration;
      if (dur) {
        seekPlayerTo((parseFloat(e.target.value) / 1000) * dur);
      }
    });
    el('fineRateSlider').addEventListener('input', (e) => {
      state.fineRate = parseInt(e.target.value, 10) / 100;
      applyEffectivePlaybackRate();
    });

    audio.addEventListener('play', () => { if (!isUsingStems()) el('playPauseBtn').textContent = '⏸'; });
    audio.addEventListener('pause', () => { if (!isUsingStems()) el('playPauseBtn').textContent = '▶'; });
    audio.addEventListener('loadedmetadata', () => {
      if (!isUsingStems()) {
        el('durTimeLbl').textContent = fmtTime(audio.duration);
        applyEffectivePlaybackRate();
      }
    });
    audio.addEventListener('timeupdate', () => {
      if (!isUsingStems()) {
        updateScrubberUi(audio.currentTime, audio.duration || 0);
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
        togglePlayPause();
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

    // Pre-select Concert Etude No. 1 metadata in Dock without network fetch until user clicks Play!
    const firstEtude = state.catalog.pieces.find((p) => p.slug.startsWith('Concierto_Estudio_01'));
    if (firstEtude) {
      state.currentPiece = firstEtude;
      state.currentSpeedIdx = 2;
      updateDockMetadataAndControls();
    }
  }

  init().catch((err) => {
    console.error('Error cargando el catálogo:', err);
  });
})();
