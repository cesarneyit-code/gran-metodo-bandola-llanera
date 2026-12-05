\version "2.24.4"
#(set-global-staff-size 17.6)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 12\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "35" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \major
        \time 3/4
        d4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis8-3\downbow a8\upbow fis4-3\downbow | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm" } fis4-3\downbow b4-1\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } fis4-3\downbow b,4-1\downbow | a,4\downbow^\markup { \sans \bold \small "A7" } b,8-1\downbow cis8-3\upbow e4-1\downbow | \break fis4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D/F#" } d4\downbow d4-2\downbow | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } d4\downbow g4-4\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } e4-1\downbow cis4-3\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis>2_\markup { \tiny \italic \bold "P+m↑" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>4 <fis\3>8 <a\2>8 <fis\3>4 | <b,\4>4 <fis\3>4 <b\2>4 | <g\3>4 <fis\3>4 <b,\4>4 | <a,\4>4 <b,\4>8 <cis\4>8 <e\3>4 | <fis\3>4 <d\3>4 <d\4>4 | <b,\4>4 <d\3>4 <g\3>4 | <a,\4>4 <e\3>4 <cis\4>4 | <d\3>4 <d\4 fis\3>2 | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \Voice
      \override TupletBracket.direction = #DOWN
    }
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
    \context {
      \TabVoice
      \override TextScript.stencil = #ly:text-interface::print
      \override TextScript.direction = #UP
      \override TextScript.staff-padding = #0.9
    }
  }
}
