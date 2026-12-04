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
      instrumentName = \markup { \bold \normalsize "17" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \major
        \time 4/4
        e'4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "1ª (=1ª Guit.)" } fis'4-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } g'4-2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } a'4-4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | a'8-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } g'8-2\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } fis'8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } e'8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d'4-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } a4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "Ascenso a La4" } fis8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } a8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } d'8-4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } fis'8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } g'8-2\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } a'4-4\downbow^\markup { \tiny \italic "ap. aire" }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | fis'8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" }^\markup { \sans \bold \small "Cierre en D" } e'8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d'4-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } d2\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <e'\1>4 <fis'\1>4 <g'\1>4 <a'\1>4 | <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 <d'\2>4 <a\2>4 | <d\3>8 <fis\3>8 <a\2>8 <d'\2>8 <fis'\1>8 <g'\1>8 <a'\1>4 | <fis'\1>8 <e'\1>8 <d'\2>4 <d\3>2 | \bar "|."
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
