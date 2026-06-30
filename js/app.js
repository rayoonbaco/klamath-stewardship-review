
const heroImages = {
  outcome: 'assets/hero_outcome.png',
  imagery: 'assets/hero_imagery.png',
  hydrology: 'assets/hero_hydrology.png',
  terrain: 'assets/hero_terrain.png',
  ndvi: 'assets/hero_ndvi.png',
  annotations: 'assets/hero_annotations.png'
};

const modeContent = {
  outcome: {
    captionTitle: 'Outcome mode',
    caption: 'Major footprint change is supported; channel review is partial; vegetation needs more evidence.',
    summary: 'Outcome mode ties the whole review together: visible change, confidence verdicts, and next human action.',
    lensName: 'Outcome synthesis',
    lensSupports: 'The overall stewardship review packet',
    lensBoundary: 'Keeps weak claims gated',
    lensAction: 'Compare, inspect, verify'
  },
  imagery: {
    captionTitle: 'Imagery focus',
    caption: 'The primary visual lane compares reservoir-era footprint against post-removal review condition.',
    summary: 'Imagery mode highlights the broad before/after footprint: the strongest supported finding.',
    lensName: 'Imagery',
    lensSupports: 'Visible reservoir-footprint transition',
    lensBoundary: 'Does not prove ecology or habitat recovery',
    lensAction: 'Compare clear pre/post dates'
  },
  hydrology: {
    captionTitle: 'Hydrography focus',
    caption: 'The channel line is emphasized while other visual layers are quieted.',
    summary: 'Hydrography mode focuses the channel question: useful context, still pending official geometry.',
    lensName: 'Hydrography',
    lensSupports: 'River/channel context and review line',
    lensBoundary: 'Needs official geometry before stronger claim',
    lensAction: 'Overlay hydrography / restoration maps'
  },
  terrain: {
    captionTitle: 'Terrain focus',
    caption: 'Exposed bank and former reservoir-bed zones are emphasized for field-review prioritization.',
    summary: 'Terrain / 3DEP mode explains why exposed bank zones may deserve review without making ecological claims.',
    lensName: 'Terrain / 3DEP',
    lensSupports: 'Bank, slope, and exposed-bed context',
    lensBoundary: 'Not a safety or erosion determination',
    lensAction: 'Prioritize field review zones'
  },
  ndvi: {
    captionTitle: 'Vegetation focus',
    caption: 'Vegetation response remains a control-gated question until NDVI or monitoring data supports it.',
    summary: 'Vegetation mode is deliberately conservative: NDVI or monitoring data is required before stronger claims.',
    lensName: 'NDVI / vegetation',
    lensSupports: 'Possible vegetation signal only',
    lensBoundary: 'Low-med until index or monitoring data exists',
    lensAction: 'Add NDVI or official monitoring'
  },
  annotations: {
    captionTitle: 'Annotation focus',
    caption: 'Review pins turn the visual into a human stewardship workflow.',
    summary: 'Annotation mode turns the image into a work queue: inspect here, verify this, do not overclaim.',
    lensName: 'Annotations',
    lensSupports: 'Human review queue and stewardship actions',
    lensBoundary: 'Pins mean inspect, not conclusion reached',
    lensAction: 'Inspect marked review zones'
  }
};

function setMode(mode) {
  const content = modeContent[mode] || modeContent.outcome;
  document.body.dataset.mode = mode;
  document.body.dataset.heroState = mode;
  document.querySelectorAll('.layer-tab').forEach(btn => btn.classList.toggle('active', btn.dataset.mode === mode));
  const hero = document.getElementById('heroSurfaceImage');
  if (hero && heroImages[mode]) {
    hero.src = heroImages[mode];
    hero.alt = `${content.captionTitle}: mode-specific controlled review surface for Iron Gate.`;
  }
  const caption = document.getElementById('visualCaption');
  caption.innerHTML = `<strong>${content.captionTitle}</strong><span>${content.caption}</span>`;
  document.getElementById('layerSummary').textContent = content.summary;
  const fields = {lensName:'lensName', lensSupports:'lensSupports', lensBoundary:'lensBoundary', lensAction:'lensAction'};
  Object.entries(fields).forEach(([key,id]) => {
    const el = document.getElementById(id);
    if (el) el.textContent = content[key] || '';
  });
  document.querySelectorAll('.verdict').forEach(v => v.classList.remove('mode-active'));
  const verdictMap = {outcome:'imagery', imagery:'imagery', hydrology:'hydrology', terrain:'hydrology', ndvi:'ndvi', annotations:'imagery'};
  const activeVerdict = document.querySelector(`.verdict[data-verdict="${verdictMap[mode] || 'imagery'}"]`);
  if (activeVerdict) activeVerdict.classList.add('mode-active');
}

function init() {
  Object.values(heroImages).forEach(src => { const img = new Image(); img.src = src; });
  document.querySelectorAll('.layer-tab').forEach(btn => btn.addEventListener('click', () => setMode(btn.dataset.mode)));
  const dialog = document.getElementById('detailsDialog');
  document.getElementById('openDetails').addEventListener('click', () => dialog.showModal());
}

document.addEventListener('DOMContentLoaded', init);
