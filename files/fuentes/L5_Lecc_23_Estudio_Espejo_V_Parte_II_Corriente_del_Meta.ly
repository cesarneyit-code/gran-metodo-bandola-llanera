\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "23" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key g \major
        \time 3/4
        b,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" }^\markup { \sans \bold \small "G ([T] Walking)" } d4\downbow^\markup { \tiny \italic "ap." } g4-4\downbow^\markup { \tiny \italic "ap." } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em7" } e4-1\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \sans \bold \small "Am7 (Frenao)" } <e c'>8\upbow-.->^\markup { \tiny \bold "ch" } e8-1\downbow c4-2\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } fis4-3\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \break g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → G7" } f4-2\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } | c4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } e4-1\downbow^\markup { \tiny \italic "ap." } g4-4\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis4-3\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } b,4-1\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \break b,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" }^\markup { \sans \bold \small "G" } d4\downbow^\markup { \tiny \italic "ap." } g4-4\downbow^\markup { \tiny \italic "ap." } | c4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → Am7" } e4-1\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \sans \bold \small "G/D → D7" } <fis c'>8\upbow-.->^\markup { \tiny \bold "ch" } d8\downbow a,4\downbow^\markup { \tiny \italic "ap." } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <b, d b>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4>4 <d\3>4 <g\3>4 | <b,\4>4 <e\3>4 <d\3>4 | <a,\4>4 <e\3 c'\2>8 <e\3>8 <c\4>4 | <d\3>4 <fis\3>4 <a,\4>4 | <g\3>4 <f\3>4 <b,\4>4 | <c\4>4 <e\3>4 <g\3>4 | <a,\4>4 <cis\4>4 <e\3>4 | <d\3>4 <b,\4>4 <fis\3>4 | <b,\4>4 <d\3>4 <g\3>4 | <c\4>4 <e\3>4 <a,\4>4 | <d\3>4 <fis\3 c'\2>8 <d\3>8 <a,\4>4 | <g\3>4 <b,\4 d\3 b\2>2 | \bar "|."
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
