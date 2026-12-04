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
      instrumentName = \markup { \bold \normalsize "23" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 60
        \key d \major
        \time 6/8
        d8\downbow->^\markup { \sans \bold \small "D (3+3)" } a8\upbow fis'8-1\downbow a'8-4\downbow-> fis'8-1\upbow a8\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (2+2+2)" } <d d a fis'>4\downbow^\markup { \tiny \bold "0°/90°" } <d a fis'>4\upbow | a,8\downbow->^\markup { \sans \bold \small "A7 (3+3)" } e8-1\upbow cis'8-3\downbow g'8-2\downbow-> e'8\upbow cis'8-3\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d d a fis'>2\downbow^\markup { \tiny \bold "0°/90°" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>8 <a\2>8 | <d\3>4 <d\4 d\3 a\2 fis'\1>4 <d\3 a\2 fis'\1>4 | <a,\4>8 <e\3>8 <cis'\2>8 <g'\1>8 <e'\1>8 <cis'\2>8 | <d'\2>4 <d\4 d\3 a\2 fis'\1>2 | \bar "|."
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
