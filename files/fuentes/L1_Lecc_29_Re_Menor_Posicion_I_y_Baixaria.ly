\version "2.24.4"
#(set-global-staff-size 16.0)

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
      instrumentName = \markup { \bold \normalsize "29" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \minor
        \time 3/4
        \mark \markup { \box \bold \small "A" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f4-3\downbow a4\downbow | cis'4-4\downbow^\markup { \sans \bold \small "A7" } e'4\downbow cis'4-4\downbow | d8\downbow^\markup { \sans \bold \small "Dm (Enlace→Gm)" } f8-3\upbow e8-2\downbow d8\upbow c4-3\downbow | bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm/Bb" } d4\downbow g4-4\downbow | \break d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 (Baixaria 7ª)" } c4-3\downbow fis4-4\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } bes8-1\downbow e'8\upbow g'4-3\downbow | e'8\downbow^\markup { \sans \bold \small "A7" } cis'8-4\upbow a8\downbow e8-2\upbow cis4-4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } d'2-4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "B" } c4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C7 (→ Relativo F)" } e8-2\downbow a8\upbow c'4-3\downbow | f4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F" } a8\downbow f'8-1\upbow a'4-4\downbow-> | bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb" } g'8-3\downbow f'8-1\upbow e'4\downbow | cis'2-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a,4\downbow^\markup { \tiny \italic "ap." } | \break g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } bes8-1\downbow c'8-3\upbow d'4-4\downbow | f'8-1\downbow^\markup { \sans \bold \small "Dm" } e'8\upbow d'4-4\downbow a4\downbow | a,8\downbow^\markup { \sans \bold \small "A7 (Baixaria)" } bes,8-1\upbow cis8-4\downbow d8\upbow e8-2\downbow cis8-4\upbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <a, d a f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <f\3>4 <a\2>4 | <cis'\2>4 <e'\1>4 <cis'\2>4 | <d\3>8 <f\3>8 <e\3>8 <d\3>8 <c\4>4 | <bes,\4>4 <d\3>4 <g\3>4 | <d\3>4 <c\4>4 <fis\3>4 | <g\3>4 <bes\2>8 <e'\1>8 <g'\1>4 | <e'\1>8 <cis'\2>8 <a\2>8 <e\3>8 <cis\4>4 | <d\3>4 <d'\2>2 | <c\4>4 <e\3>8 <a\2>8 <c'\2>4 | <f\3>4 <a\2>8 <f'\1>8 <a'\1>4 | <bes,\4>4 <g'\1>8 <f'\1>8 <e'\1>4 | <cis'\2>2 <a,\4>4 | <g\3>4 <bes\2>8 <c'\2>8 <d'\2>4 | <f'\1>8 <e'\1>8 <d'\2>4 <a\2>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <d\3>8 <e\3>8 <cis\4>8 | <d\3>4 <a,\4 d\3 a\2 f'\1>2 | \bar "|."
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
