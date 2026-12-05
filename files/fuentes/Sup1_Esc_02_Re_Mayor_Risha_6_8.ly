\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "E.2" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 62
        \key d \major
        \time 6/8
        d8\downbow->^\markup { \sans \bold \small "Motor 3+3" } e8-1\upbow fis8-3\downbow g8-4\downbow-> a8\upbow b8-1\downbow | cis'8-3\downbow-> d'8-4\upbow e'8\downbow fis'8-1\downbow-> g'8-2\upbow a'8-4\downbow | g'8-2\downbow-> fis'8-1\upbow e'8\downbow d'8-4\downbow-> cis'8-3\upbow b8-1\downbow | a8\downbow-> g8-4\upbow fis8-3\downbow d4.\downbow^\markup { \tiny \italic "ap." } | \break a,8\downbow->^\markup { \sans \bold \small "Desde 4ª (Seis)" } b,8-1\upbow cis8-3\downbow d8\downbow-> e8-1\upbow fis8-3\downbow | g8-4\downbow-> a8\upbow b8-1\downbow cis'8-3\downbow-> d'8-4\upbow a8\downbow | g8-4\downbow-> fis8-3\upbow e8-1\downbow d8\downbow-> cis8-3\upbow a,8\downbow | d4.\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Cierre" } d'4.-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <e\3>8 <fis\3>8 <g\3>8 <a\2>8 <b\2>8 | <cis'\2>8 <d'\2>8 <e'\1>8 <fis'\1>8 <g'\1>8 <a'\1>8 | <g'\1>8 <fis'\1>8 <e'\1>8 <d'\2>8 <cis'\2>8 <b\2>8 | <a\2>8 <g\3>8 <fis\3>8 <d\3>4. | <a,\4>8 <b,\4>8 <cis\4>8 <d\3>8 <e\3>8 <fis\3>8 | <g\3>8 <a\2>8 <b\2>8 <cis'\2>8 <d'\2>8 <a\2>8 | <g\3>8 <fis\3>8 <e\3>8 <d\3>8 <cis\4>8 <a,\4>8 | <d\3>4. <d'\2>4. | \bar "|."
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
