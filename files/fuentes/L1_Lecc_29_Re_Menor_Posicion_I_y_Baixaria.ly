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
        \tempo 4 = 88
        \key d \minor
        \time 3/4
        \mark \markup { \box \bold \small "A" } d8\downbow^\markup { \sans \bold \small "Dm (Zumba)" } d'4-4\upbow-> f'8-1\downbow d'4-4\upbow | c8-2\downbow^\markup { \sans \bold \small "C" } c'4-3\upbow-> e'8\downbow c'4-3\upbow | bes,8-1\downbow^\markup { \sans \bold \small "Bb" } bes4-2\upbow-> c'8-3\downbow bes4-2\upbow | a8\downbow^\markup { \sans \bold \small "A7" } cis'8-4\upbow e4-2\downbow a,4\downbow^\markup { \tiny \italic "ap." } | \break d8\downbow^\markup { \sans \bold \small "Dm (baixaria)" } f8-3\upbow e8-2\downbow d8\upbow c4-3\downbow | d8\downbow^\markup { \sans \bold \small "D7 (I7 → IVm)" } c4-3\upbow-> fis8-4\downbow fis4\upbow-> | g8-4\downbow^\markup { \sans \bold \small "Gm" } bes4-1\upbow-> e'8\downbow g'4-3\upbow-> | f'8-1\downbow^\markup { \sans \bold \small "A7" } e'8\upbow cis'8-4\downbow a8\upbow a,4\downbow-> | \break \mark \markup { \box \bold \small "B" } c8-3\downbow^\markup { \sans \bold \small "C7 (→ Relativo F)" } e4-2\upbow-> bes8-1\downbow e'4\upbow | f8-3\downbow^\markup { \sans \bold \small "F (San Rafael)" } a4\upbow-> f'8-1\downbow a'4-4\upbow-> | bes,8-1\downbow^\markup { \sans \bold \small "Bb" } g'4-3\upbow-> f'8-1\downbow e'4\upbow | cis'8-4\downbow^\markup { \sans \bold \small "A7" } a8\upbow e4-2\downbow a,4\downbow^\markup { \tiny \italic "ap." } | \break g8-4\downbow^\markup { \sans \bold \small "Gm" } bes4-1\upbow-> c'8-3\downbow d'4-4\upbow | f'8-1\downbow^\markup { \sans \bold \small "Dm" } e'4\upbow-> d'8-4\downbow a4\upbow | a,8\downbow^\markup { \sans \bold \small "A7 (baixaria)" } bes,8-1\upbow cis8-4\downbow d8\upbow e8-2\downbow cis8-4\upbow | d4\downbow->^\markup { \sans \bold \small "Dm" } <a, d a f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <d'\2>4 <f'\1>8 <d'\2>4 | <c\4>8 <c'\2>4 <e'\1>8 <c'\2>4 | <bes,\4>8 <bes\2>4 <c'\2>8 <bes\2>4 | <a\2>8 <cis'\2>8 <e\3>4 <a,\4>4 | <d\3>8 <f\3>8 <e\3>8 <d\3>8 <c\4>4 | <d\3>8 <c\4>4 <fis\3>8 <fis\3>4 | <g\3>8 <bes\2>4 <e'\1>8 <g'\1>4 | <f'\1>8 <e'\1>8 <cis'\2>8 <a\2>8 <a,\4>4 | <c\4>8 <e\3>4 <bes\2>8 <e'\1>4 | <f\3>8 <a\2>4 <f'\1>8 <a'\1>4 | <bes,\4>8 <g'\1>4 <f'\1>8 <e'\1>4 | <cis'\2>8 <a\2>8 <e\3>4 <a,\4>4 | <g\3>8 <bes\2>4 <c'\2>8 <d'\2>4 | <f'\1>8 <e'\1>4 <d'\2>8 <a\2>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <d\3>8 <e\3>8 <cis\4>8 | <d\3>4 <a,\4 d\3 a\2 f'\1>2 | \bar "|."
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
