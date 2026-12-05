\version "2.24.4"
#(set-global-staff-size 15.8)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 11\mm
  short-indent = 4\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "E.4" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \minor
        \time 3/4
        d8\downbow^\markup { \sans \bold \small "Dm armónica (ascenso)" } e8-2\upbow f8-3\downbow g8-4\upbow a8\downbow bes8-1\upbow | cis'8-3\downbow^\markup { \sans \bold \small "Extensión 1–3–4 en 2ª" } d'8-4\upbow e'8\downbow f'8-1\upbow g'8-3\downbow a'8-4\upbow | g'8-3\downbow^\markup { \sans \bold \small "Descenso limpio" } f'8-1\upbow e'8\downbow d'8-4\upbow cis'8-3\downbow bes8-1\upbow | a8\downbow g8-4\upbow f8-3\downbow e8-2\upbow d4\downbow^\markup { \tiny \italic "ap." } | \break d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Cadencia Andaluza: Dm" } f'8-1\downbow e'8\upbow d'4-4\downbow | c'4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } e'8\downbow d'8-4\upbow c'4-3\downbow | bes4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb" } d'8-4\downbow c'8-3\upbow bes4-1\downbow | a8\downbow^\markup { \sans \bold \small "A7 → Dm" } cis'8-3\upbow d'2-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <e\3>8 <f\3>8 <g\3>8 <a\2>8 <bes\2>8 | <cis'\2>8 <d'\2>8 <e'\1>8 <f'\1>8 <g'\1>8 <a'\1>8 | <g'\1>8 <f'\1>8 <e'\1>8 <d'\2>8 <cis'\2>8 <bes\2>8 | <a\2>8 <g\3>8 <f\3>8 <e\3>8 <d\3>4 | <d'\2>4 <f'\1>8 <e'\1>8 <d'\2>4 | <c'\2>4 <e'\1>8 <d'\2>8 <c'\2>4 | <bes\2>4 <d'\2>8 <c'\2>8 <bes\2>4 | <a\2>8 <cis'\2>8 <d'\2>2 | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
