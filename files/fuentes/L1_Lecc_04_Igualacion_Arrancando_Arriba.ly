\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "4" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 68
        \key d \major
        \time 4/4
        a,8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "Normal (∏ ∨): 4ª" } a,8\upbow a,8\downbow a,8\upbow a,8\downbow a,8\upbow a,8\downbow a,8\upbow | d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "3ª cuerda" } d8\upbow d8\downbow d8\upbow d8\downbow d8\upbow d8\downbow d8\upbow | a8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "2ª cuerda" } a8\upbow a8\downbow a8\upbow a8\downbow a8\upbow a8\downbow a8\upbow | e'8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "1ª cuerda" } e'8\upbow e'8\downbow e'8\upbow e'8\downbow e'8\upbow e'8\downbow e'8\upbow | \break a,8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "Inverso (∨ ∏): 4ª" } a,8\downbow a,8\upbow a,8\downbow a,8\upbow a,8\downbow a,8\upbow a,8\downbow | d8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "3ª (iguala sonido)" } d8\downbow d8\upbow d8\downbow d8\upbow d8\downbow d8\upbow d8\downbow | a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "2ª (abanico suelto)" } a8\downbow a8\upbow a8\downbow a8\upbow a8\downbow a8\upbow a8\downbow | d8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "Cierre simétrico" } d8\downbow d8\upbow d8\downbow d2\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 | <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 | <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 | <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 | <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 | <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 | <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 | <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>2 | \bar "|."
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
