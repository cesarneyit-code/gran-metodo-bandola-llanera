\version "2.24.4"
#(set-global-staff-size 17.8)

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
      instrumentName = \markup { \bold \normalsize "G.6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \minor
        \time 3/4
        d4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "Dm (Z1 Bravo)" } a8\downbow f'8-1\upbow d'4-4\downbow | d4\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "Gm/D (Z2 Concierto)" } bes8-1\downbow g'8-3\upbow bes4-1\downbow | a,4\downbow^\markup { \box \tiny \bold "Z3" }^\markup { \sans \bold \small "A7 (Z3 Boca)" } cis'8-4\downbow e'8\upbow cis'4-4\downbow | d4\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }^\markup { \sans \bold \small "Dm (Z4 Eco)" } <d a f'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2>8 <f'\1>8 <d'\2>4 | <d\3>4 <bes\2>8 <g'\1>8 <bes\2>4 | <a,\4>4 <cis'\2>8 <e'\1>8 <cis'\2>4 | <d\3>4 <d\3 a\2 f'\1>2 | \bar "|."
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
