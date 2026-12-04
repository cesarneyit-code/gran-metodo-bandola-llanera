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
      instrumentName = \markup { \bold \normalsize "45" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 66
        \key d \minor
        \time 6/8
        d8-1\downbow^\markup { \sans \bold \small "Dm (Sweep CV)" } a8-3\downbow f'8-4\downbow d''8-4\upbow c''8-2\downbow(^\markup { \tiny \bold "P.O." } a'8)-1 | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm (Jala'o CV)" } bes'8-2_\markup { \italic \bold "c↑" } g8-1\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } bes8-4\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } | cis''8-4\downbow->^\markup { \sans \bold \small "A7 (Escala veloz)" } bes'8-2\upbow a'8-1\downbow f'8-4\downbow-> d'8-1\upbow cis'8^\markup { \tiny \bold "-1" }\downbow | \tuplet 3/2 { d'16-2\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "Dm" } f'16-4 d'16)-2 } a8-3\upbow d8-1\downbow <d a f' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\4>8 <a\3>8 <f'\2>8 <d''\1>8 <c''\1>8( <a'\1>8) | <d\4>8 <bes'\1>8 <g\3>8 <bes'\1>8 <bes\3>8 <bes'\1>8 | <cis''\1>8 <bes'\1>8 <a'\1>8 <f'\2>8 <d'\2>8 <cis'\2>8 | \tuplet 3/2 { <d'\2>16( <f'\2>16 <d'\2>16) } <a\3>8 <d\4>8 <d\4 a\3 f'\2 a'\1>4. | \bar "|."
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
