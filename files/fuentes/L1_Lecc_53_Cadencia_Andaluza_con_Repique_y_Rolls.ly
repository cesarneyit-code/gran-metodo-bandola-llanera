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
      instrumentName = \markup { \bold \normalsize "53" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 58
        \key d \minor
        \time 6/8
        d8\downbow^\markup { \sans \bold \small "Dm" } a8_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑" } f'8-1_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } | c8-2\downbow^\markup { \sans \bold \small "C" } e8-1_\markup { \italic \bold "m↑" } c'8-3_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } c'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } | bes,8-1\downbow^\markup { \sans \bold \small "Bb" } d8_\markup { \italic \bold "m↑" } bes8-2_\markup { \italic \bold "a↑" } f'8-3_\markup { \italic \bold "c↑" } bes8-2_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 → Dm" } cis'16-4\downbow cis'16-4\upbow cis'8-4\downbow <d d a f'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <f'\1>8 <a'\1>8 <f'\1>8 <a\2>8 | <c\4>8 <e\3>8 <c'\2>8 <e'\1>8 <c'\2>8 <e\3>8 | <bes,\4>8 <d\3>8 <bes\2>8 <f'\1>8 <bes\2>8 <d\3>8 | <a,\4>8 <cis'\2>16 <cis'\2>16 <cis'\2>8 <d\4 d\3 a\2 f'\1>4. | \bar "|."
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
