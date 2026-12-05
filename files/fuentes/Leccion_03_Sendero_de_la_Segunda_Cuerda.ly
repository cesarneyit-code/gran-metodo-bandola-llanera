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
        \tempo 4 = 80
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } a4\downbow cis'4-3\downbow | b4-1\downbow^\markup { \sans \bold \small "Bm" } d'4-4\downbow b4-1\downbow | b8-1\downbow^\markup { \sans \bold \small "G" } a8\upbow g4-4\downbow fis4-3\downbow | e4-1\downbow^\markup { \sans \bold \small "A7" } cis'2-3\downbow^\markup { \tiny \italic "ap." } | \mark \markup { \box \bold \small "B" } d'4-4\downbow^\markup { \sans \bold \small "D" } cis'8-3\downbow b8-1\upbow a4\downbow | g4-4\downbow^\markup { \sans \bold \small "Em" } e4-1\downbow b4-2\downbow | cis'8-3\downbow^\markup { \sans \bold \small "A7" } b8-1\upbow a4\downbow cis4-3\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d'2-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2>4 <cis'\2>4 | <b\2>4 <d'\2>4 <b\2>4 | <b\2>8 <a\2>8 <g\3>4 <fis\3>4 | <e\3>4 <cis'\2>2 | <d'\2>4 <cis'\2>8 <b\2>8 <a\2>4 | <g\3>4 <e\3>4 <b\2>4 | <cis'\2>8 <b\2>8 <a\2>4 <cis\4>4 | <d\3>4 <d'\2>2 | \bar "|."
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
