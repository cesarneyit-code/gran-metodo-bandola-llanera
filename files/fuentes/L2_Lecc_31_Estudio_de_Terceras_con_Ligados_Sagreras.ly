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
      instrumentName = \markup { \bold \normalsize "31" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        <b, d>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "D (Corre suave el par de dedos)" } <cis e>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }\glissando <d fis>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | <e g>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "G" }\glissando <d fis>2_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | e8-1\downbow(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "A7 (Terceras quebradas ligadas)" } fis8)-3 a4_\markup { \italic \bold "m↑" } cis4-3\downbow^\markup { \tiny \italic "ap." } | <cis e>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "D" }\glissando <d fis>2_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4 d\3>4 <cis\4 e\3>4\glissando <d\4 fis\3>4 | <e\4 g\3>4\glissando <d\4 fis\3>2 | <e\3>8( <fis\3>8) <a\2>4 <cis\4>4 | <cis\4 e\3>4\glissando <d\4 fis\3>2 | \bar "|."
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
