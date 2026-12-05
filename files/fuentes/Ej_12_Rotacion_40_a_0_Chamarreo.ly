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
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>4\downbow^\markup { \tiny \bold "0°/90°" } <d a fis'>4\upbow | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/B" } <b, d b g'>4\downbow^\markup { \tiny \bold "0°/90°" } <d b g'>4\upbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (con Do#4)" } <a, e cis' g'>4\downbow^\markup { \tiny \bold "0°/90°" } <e cis' g'>4\upbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2\downbow^\markup { \tiny \bold "0°/90°" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a,\4 d\3 a\2 fis'\1>4 <d\3 a\2 fis'\1>4 | <b,\4>4 <b,\4 d\3 b\2 g'\1>4 <d\3 b\2 g'\1>4 | <a,\4>4 <a,\4 e\3 cis'\2 g'\1>4 <e\3 cis'\2 g'\1>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
