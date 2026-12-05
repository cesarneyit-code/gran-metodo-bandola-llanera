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
        d4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "Dm (Z1 Bravo)" } a8\downbow f'8-1\upbow d'4-4\downbow | d4\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "Gm/D (Z2 Concierto)" } bes8-1\downbow g'8-3\upbow a4\downbow | a,4\downbow^\markup { \box \tiny \bold "Z3" }^\markup { \sans \bold \small "A7 (Z3 Boca)" } cis'8-4\downbow e'8\upbow a4\downbow | d4\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }^\markup { \sans \bold \small "Dm (Z4 Eco)" } a4\downbow d'4-4\downbow | \break bes,4-1\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }^\markup { \sans \bold \small "Bb (Z4 Flauta)" } d8\downbow c'8-4\upbow bes4-2\downbow | g4-4\downbow^\markup { \box \tiny \bold "Z3" }^\markup { \sans \bold \small "Gm (Z3 Cálido)" } bes8-1\downbow e'8\upbow g'4-3\downbow | a,4\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "A7 (Z2 → Z1)" } cis'8-4\downbow e'8\upbow cis4-4\downbow^\markup { \box \tiny \bold "Z1" } | d4\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "Dm (Z2 Pleno)" } <a, d a f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2>8 <f'\1>8 <d'\2>4 | <d\3>4 <bes\2>8 <g'\1>8 <a\2>4 | <a,\4>4 <cis'\2>8 <e'\1>8 <a\2>4 | <d\3>4 <a\2>4 <d'\2>4 | <bes,\4>4 <d\3>8 <c'\2>8 <bes\2>4 | <g\3>4 <bes\2>8 <e'\1>8 <g'\1>4 | <a,\4>4 <cis'\2>8 <e'\1>8 <cis\4>4 | <d\3>4 <a,\4 d\3 a\2 f'\1>2 | \bar "|."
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
