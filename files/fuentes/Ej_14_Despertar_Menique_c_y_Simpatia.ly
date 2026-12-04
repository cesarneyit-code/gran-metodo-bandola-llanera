\version "2.24.4"
#(set-global-staff-size 18.2)

\paper {
  paper-width = 174\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 13\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bandola" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 58
        \key d \major
        \time 6/8
        d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Salto 3ª (ap.) + 1ª (c↑)" } e'8_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D: 3ª (ap.) + Fa#4 (c↑)" } fis'8-1_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Par simpático a↑ ↔ c↑" } a8_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bicordio P + c↑" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } <d fis'>4._\markup { \halign #0.45 \tiny \italic \bold "P+c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <e'\1>8 <d\3>8 <e'\1>8 <d\3>8 <e'\1>8 | <d\3>8 <fis'\1>8 <d\3>8 <fis'\1>8 <d\3>8 <fis'\1>8 | <a,\4>8 <a\2>8 <e'\1>8 <a,\4>8 <cis'\2>8 <g'\1>8 | <d\3>8 <a\2>8 <fis'\1>8 <d\3 fis'\1>4. | \bar "|."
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
