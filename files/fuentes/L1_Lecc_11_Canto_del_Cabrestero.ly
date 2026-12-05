\version "2.24.4"
#(set-global-staff-size 16.2)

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
        \tempo 4 = 90
        \key d \major
        \time 3/4
        d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D (llamado)" } fis4-3\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } fis8\downbow g4-4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } | fis8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" }^\markup { \sans \bold \small "D" } e8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } e8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } a,4\downbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | cis8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" }^\markup { \sans \bold \small "A7 (pío-pío)" } cis4\upbow-> d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } e4-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } | fis8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" }^\markup { \sans \bold \small "A7" } e8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } cis4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } a,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | \break d8\downbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D (floreo 6/8)" } e8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } fis8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } e8-1\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } a,8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | b,8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" }^\markup { \sans \bold \small "G/B (clímax)" } d4\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } g8-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } g4\upbow-> | fis8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" }^\markup { \sans \bold \small "A7 (bordoneo)" } e8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } cis8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } a,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D (corte)" } fis8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } a,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } d4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <fis\3>4 <fis\3>8 <g\3>4 | <fis\3>8 <e\3>8 <d\3>8 <e\3>8 <a,\4>4 | <cis\4>8 <cis\4>4 <d\3>8 <e\3>4 | <fis\3>8 <e\3>8 <cis\4>4 <a,\4>4 | <d\3>8 <e\3>8 <fis\3>8 <e\3>8 <d\3>8 <a,\4>8 | <b,\4>8 <d\3>4 <g\3>8 <g\3>4 | <fis\3>8 <e\3>8 <d\3>8 <cis\4>8 <a,\4>4 | <d\3>8 <fis\3>8 <a,\4>4 <d\3>4 | \bar "|."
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
