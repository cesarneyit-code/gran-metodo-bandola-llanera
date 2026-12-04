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
        \mark \markup { \box \bold \small "A" } a,2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7sus4" } d2\downbow^\markup { \tiny \italic "ap." } | a2\downbow^\markup { \tiny \italic "ap." } d2\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em7/A" } d4\downbow^\markup { \tiny \italic "ap." } a4\downbow^\markup { \tiny \italic "ap." } e'4\downbow^\markup { \tiny \italic "ap. aire" } | a4\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } a,2\downbow^\markup { \tiny \italic "ap." } | \mark \markup { \box \bold \small "B" } d4\downbow^\markup { \sans \bold \small "D5 (Presses)" } a4\upbow d4\downbow a4\upbow | a4\downbow e'4\upbow a2\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7sus4" } a4\upbow d4\downbow^\markup { \tiny \italic "ap." } e'4\upbow | a4\downbow^\markup { \sans \bold \small "D5" } a,4\upbow d2\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>2 <d\3>2 | <a\2>2 <d\3>2 | <a,\4>4 <d\3>4 <a\2>4 <e'\1>4 | <a\2>4 <d\3>4 <a,\4>2 | <d\3>4 <a\2>4 <d\3>4 <a\2>4 | <a\2>4 <e'\1>4 <a\2>2 | <a,\4>4 <a\2>4 <d\3>4 <e'\1>4 | <a\2>4 <a,\4>4 <d\3>2 | \bar "|."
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
