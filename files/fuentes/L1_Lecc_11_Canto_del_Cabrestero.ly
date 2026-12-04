\version "2.24.4"
#(set-global-staff-size 16.5)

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
      instrumentName = \markup { \bold \normalsize "11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \major
        \time 3/4
        d4\downbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D (libre en 3ª)" } e4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } fis4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } | g2-4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" }^\markup { \sans \bold \small "G (blanca ap.)" } fis4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } | e4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "A7" } d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } cis4-3\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } | d2\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D" } a,4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | \break a,4\downbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "A7 (libre → corcheas)" } b,8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } cis8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | b,4-1\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" }^\markup { \sans \bold \small "G/B (arpegio 4ª→3ª)" } d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } g4-4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } | fis8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" }^\markup { \sans \bold \small "A7" } e8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } cis4-3\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } | a,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "D (bajo V–I)" } d2\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <e\3>4 <fis\3>4 | <g\3>2 <fis\3>4 | <e\3>4 <d\3>4 <cis\4>4 | <d\3>2 <a,\4>4 | <a,\4>4 <b,\4>8 <cis\4>8 <d\3>4 | <b,\4>4 <d\3>4 <g\3>4 | <fis\3>8 <e\3>8 <d\3>4 <cis\4>4 | <a,\4>4 <d\3>2 | \bar "|."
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
