\version "2.24.4"
#(set-global-staff-size 16.0)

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
      instrumentName = \markup { \bold \normalsize "E.14" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 76
        \key e \major
        \time 6/8
        \mark \markup { \box \bold \small "Mi Mayor" } b,8-1\downbow^\markup { \sans \bold \small "E" } cis8-3\upbow dis8-4\downbow^\markup { \tiny \bold "DSX↘" } e8-1\downbow fis8-2\upbow gis8-4\downbow^\markup { \tiny \bold "DSX↘" } | b8-1\downbow^\markup { \sans \bold \small "A → B7" } cis'8-2\upbow dis'8-4\downbow^\markup { \tiny \bold "DSX↘" } fis'8-1\downbow gis'8-2\upbow b'8-4\downbow-> | a'8-2\upbow^\markup { \sans \bold \small "B7" } gis'8-1\downbow fis'8^\markup { \tiny \bold "-1" }\upbow^\markup { \tiny \bold "USX↗" } dis'8-4\upbow cis'8-2\downbow b8-1\upbow^\markup { \tiny \bold "USX↗" } | gis8-4\upbow^\markup { \sans \bold \small "E" } fis8-2\downbow e8-1\downbow^\markup { \tiny \italic "ap." } <b, e b gis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \key c \minor \mark \markup { \box \bold \small "Do Menor" } c8-1\downbow^\markup { \sans \bold \small "Cm" } d8-2\upbow dis8-3\downbow^\markup { \tiny \bold "DSX↘" } f8-1\downbow g8-2\upbow gis8-3\downbow^\markup { \tiny \bold "DSX↘" } | c'8-1\downbow^\markup { \sans \bold \small "Fm → G7" } d'8-3\upbow dis'8-4\downbow^\markup { \tiny \bold "DSX↘" } g'8-1\downbow gis'8-2\upbow b'8-4\downbow-> | c''8-4\upbow->^\markup { \sans \bold \small "G7" } b'8-3\downbow gis'8-1\upbow^\markup { \tiny \bold "USX↗" } dis'8-4\upbow d'8-3\downbow c'8-1\upbow | g8-3\downbow^\markup { \sans \bold \small "Cm" } dis8-1\upbow c8-2\downbow^\markup { \tiny \italic "ap." } <c dis c' g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <cis\4>8 <dis\4>8 <e\3>8 <fis\3>8 <gis\3>8 | <b\2>8 <cis'\2>8 <dis'\2>8 <fis'\1>8 <gis'\1>8 <b'\1>8 | <a'\1>8 <gis'\1>8 <fis'\1>8 <dis'\2>8 <cis'\2>8 <b\2>8 | <gis\3>8 <fis\3>8 <e\3>8 <b,\4 e\3 b\2 gis'\1>4. | <c\4>8 <d\4>8 <dis\4>8 <f\3>8 <g\3>8 <gis\3>8 | <c'\2>8 <d'\2>8 <dis'\2>8 <g'\1>8 <gis'\1>8 <b'\1>8 | <c''\1>8 <b'\1>8 <gis'\1>8 <dis'\2>8 <d'\2>8 <c'\2>8 | <g\3>8 <dis\3>8 <c\4>8 <c\4 dis\3 c'\2 g'\1>4. | \bar "|."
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
