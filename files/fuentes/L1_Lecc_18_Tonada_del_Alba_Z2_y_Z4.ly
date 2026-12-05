\version "2.24.4"
#(set-global-staff-size 16.3)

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
      instrumentName = \markup { \bold \normalsize "18" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        d4\downbow^\markup { \box \tiny \bold "Z2" }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D — Voz (mf)" } a8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } cis'8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } fis'4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } | g'4-2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" }^\markup { \sans \bold \small "G" } fis'8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } e'8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d'4-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | d4\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D — Eco (p)" } a8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } cis'8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } fis'4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } | g'4-2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" }^\markup { \sans \bold \small "G" } fis'8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } e'8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d'4-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \break g4-4\downbow^\markup { \box \tiny \bold "Z2" }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" }^\markup { \sans \bold \small "Em — Voz (mf)" } e'8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } g'8-2\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } fis'4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } | e'4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "A7" } cis'8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } b8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | e'4\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "A7 — Eco (p)" } cis'8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } b8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | d4\downbow^\markup { \box \tiny \bold "Z2" }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D — Cierre" } fis'2-1\downbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2>8 <cis'\2>8 <fis'\1>4 | <g'\1>4 <fis'\1>8 <e'\1>8 <d'\2>4 | <d\3>4 <a\2>8 <cis'\2>8 <fis'\1>4 | <g'\1>4 <fis'\1>8 <e'\1>8 <d'\2>4 | <g\3>4 <e'\1>8 <g'\1>8 <fis'\1>4 | <e'\1>4 <cis'\2>8 <b\2>8 <a\2>4 | <e'\1>4 <cis'\2>8 <b\2>8 <a\2>4 | <d\3>4 <fis'\1>2 | \bar "|."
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
