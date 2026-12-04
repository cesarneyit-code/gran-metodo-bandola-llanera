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
        \tempo 4. = 60
        \key d \major
        \time 6/8
        a,8\downbow^\markup { \sans \bold \small "Contiguas (D libre + m↑)" } d8_\markup { \italic \bold "m↑" } a,8\downbow d8_\markup { \italic \bold "m↑" } a,8\downbow d8_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \sans \bold \small "Contiguas (D libre + a↑)" } a8_\markup { \italic \bold "a↑" } d8\downbow a8_\markup { \italic \bold "a↑" } d8\downbow a8_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Saltos no adyacentes (ap.)" } a8_\markup { \italic \bold "a↑" } a,8\downbow^\markup { \tiny \italic "ap." } a8_\markup { \italic \bold "a↑" } d8\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \sans \bold \small "Díada y tríada híbrida" } <d a>8_\markup { \halign #0.45 \tiny \italic \bold "P+m" } d8\downbow <d a fis'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a,\4>8 <d\3>8 <a,\4>8 <d\3>8 <a,\4>8 <d\3>8 | <d\3>8 <a\2>8 <d\3>8 <a\2>8 <d\3>8 <a\2>8 | <a,\4>8 <a\2>8 <a,\4>8 <a\2>8 <d\3>8 <e'\1>8 | <a,\4>8 <d\3 a\2>8 <d\3>8 <d\3 a\2 fis'\1>4. | \bar "|."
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
