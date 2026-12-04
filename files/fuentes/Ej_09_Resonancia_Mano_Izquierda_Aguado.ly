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
        \tempo 4 = 76
        \key d \major
        \time 4/4
        a,4\downbow^\markup { \sans \bold \small "4ª cuerda (Pos. II: II–V)" } b,4-1\upbow cis4-3\downbow d4-4\upbow | d4\downbow^\markup { \sans \bold \small "3ª cuerda" } e4-1\upbow fis4-3\downbow g4-4\upbow | a4\downbow^\markup { \sans \bold \small "2ª cuerda (puente La3)" } b4-1\upbow cis'4-3\downbow d'4-4\upbow | e'4\downbow^\markup { \sans \bold \small "1ª cuerda" } fis'4-1\upbow g'4-2\downbow a'4-4\upbow | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>4 <b,\4>4 <cis\4>4 <d\4>4 | <d\3>4 <e\3>4 <fis\3>4 <g\3>4 | <a\2>4 <b\2>4 <cis'\2>4 <d'\2>4 | <e'\1>4 <fis'\1>4 <g'\1>4 <a'\1>4 | \bar "|."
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
