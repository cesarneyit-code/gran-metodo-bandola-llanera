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
      instrumentName = \markup { \bold \normalsize "6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D5" } a4\downbow e'4\downbow^\markup { \tiny \italic "ap. aire" } | a2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7sus4" } a,4\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \sans \bold \small "Em7/A" } d8\downbow a8\upbow e'4\downbow | a2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7sus4" } d4\downbow^\markup { \tiny \italic "ap." } | d8\downbow^\markup { \sans \bold \small "D5" } a8\upbow d8\downbow e'8\upbow a4\downbow | a,8\downbow^\markup { \sans \bold \small "A7sus4" } d8\upbow a4\downbow e'4\downbow | a8\downbow^\markup { \sans \bold \small "Em7/A" } e'8\upbow a4\downbow a,4\downbow^\markup { \tiny \italic "ap." } | a4\downbow^\markup { \sans \bold \small "D5" } d2\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2>4 <e'\1>4 | <a\2>2 <a,\4>4 | <a,\4>4 <d\3>8 <a\2>8 <e'\1>4 | <a\2>2 <d\3>4 | <d\3>8 <a\2>8 <d\3>8 <e'\1>8 <a\2>4 | <a,\4>8 <d\3>8 <a\2>4 <e'\1>4 | <a\2>8 <e'\1>8 <a\2>4 <a,\4>4 | <a\2>4 <d\3>2 | \bar "|."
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
