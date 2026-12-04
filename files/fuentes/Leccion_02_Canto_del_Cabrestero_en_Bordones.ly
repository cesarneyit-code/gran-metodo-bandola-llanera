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
        \tempo 4 = 84
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } e4-1\downbow fis4-3\downbow | g2-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } fis4-3\downbow | e4-1\downbow^\markup { \sans \bold \small "A7" } d4\downbow cis4-3\downbow | d2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } a,4\downbow | \mark \markup { \box \bold \small "B" } a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } b,8-1\downbow cis8-3\upbow d4\downbow | b,4-1\downbow^\markup { \sans \bold \small "G/B" } d4\downbow g4-4\downbow | fis8-3\downbow^\markup { \sans \bold \small "A7" } e8-1\upbow d4\downbow cis4-3\downbow | d4-4\downbow^\markup { \sans \bold \small "D" } d2\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <e\3>4 <fis\3>4 | <g\3>2 <fis\3>4 | <e\3>4 <d\3>4 <cis\4>4 | <d\3>2 <a,\4>4 | <a,\4>4 <b,\4>8 <cis\4>8 <d\3>4 | <b,\4>4 <d\3>4 <g\3>4 | <fis\3>8 <e\3>8 <d\3>4 <cis\4>4 | <d\4>4 <d\3>2 | \bar "|."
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
