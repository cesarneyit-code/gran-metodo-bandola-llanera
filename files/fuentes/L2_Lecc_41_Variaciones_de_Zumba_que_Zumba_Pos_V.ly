\version "2.24.4"
#(set-global-staff-size 17.6)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 12\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "41" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 98
        \key d \minor
        \time 3/4
        <d a f' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm (CV)" } c''8-4\downbow(^\markup { \tiny \bold "P.O." } a'8)-1 f'4-4\downbow | <c e c' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C (Pos. III)" } \tuplet 3/2 { a'8-3\downbow g'8-1\upbow e'8\downbow } c'4-3\downbow | <bes, d bes f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Bb" } g'8-3\downbow f'8-1\upbow d'4-4\downbow | cis'8-3\downbow^\markup { \sans \bold \small "A7 → Dm" } bes8-1\upbow a,4\downbow^\markup { \tiny \italic "ap." } <d d a f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 a\3 f'\2 a'\1>4 <c''\1>8( <a'\1>8) <f'\2>4 | <c\4 e\3 c'\2 g'\1>4 \tuplet 3/2 { <a'\1>8 <g'\1>8 <e'\1>8 } <c'\2>4 | <bes,\4 d\3 bes\2 f'\1>4 <g'\1>8 <f'\1>8 <d'\2>4 | <cis'\2>8 <bes\2>8 <a,\4>4 <d\4 d\3 a\2 f'\1>4 | \bar "|."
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
