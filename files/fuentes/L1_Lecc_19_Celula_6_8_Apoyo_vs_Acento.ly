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
      instrumentName = \markup { \bold \normalsize "19" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 58
        \key d \major
        \time 6/8
        d8\downbow->^\markup { \sans \bold \small "3+3 en un orden" } d8\upbow d8\downbow a8\downbow-> a8\upbow a8\downbow | a,8\downbow->^\markup { \sans \bold \small "Vecina (>) vs Salto (ap.)" } d8\upbow d8\downbow a,8\downbow^\markup { \tiny \italic "ap." } a8\upbow a8\downbow | d8\downbow->^\markup { \sans \bold \small "En D Mayor" } a8\upbow fis'8-1\downbow a'8-4\downbow-> fis'8-1\upbow a8\downbow | a,8\downbow->^\markup { \sans \bold \small "Cadencia" } e8-1\upbow cis'8-3\downbow d'4.-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <d\3>8 <d\3>8 <a\2>8 <a\2>8 <a\2>8 | <a,\4>8 <d\3>8 <d\3>8 <a,\4>8 <a\2>8 <a\2>8 | <d\3>8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>8 <a\2>8 | <a,\4>8 <e\3>8 <cis'\2>8 <d'\2>4. | \bar "|."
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
