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
      instrumentName = \markup { \bold \normalsize "29" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \major
        \time 3/4
        d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "D (Bordoneo + P.M.)" } fis8-3\upbow d8-4\downbow_\markup { \tiny \italic "P.M." } d8\upbow fis4-3\downbow^\markup { \tiny \italic "ap." } | g8-4\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "G" } e8-1\upbow d8-4\downbow_\markup { \tiny \italic "P.M." } d8\upbow g4-4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "A7" } cis8-3\upbow e8-1\downbow_\markup { \tiny \italic "P.M." } g8-4\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d4-4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \break d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "D7" } c8-2\upbow fis4-3\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | b,8-1\downbow^\markup { \sans \bold \small "G" } d8-4\upbow e8-1\downbow g8-4\upbow d4\downbow^\markup { \tiny \italic "ap." } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7" } d8\downbow e8-1\upbow e4-4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7" } b,8-1\upbow cis4-3\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \break d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis4-3\downbow^\markup { \tiny \italic "ap." } d4-4\downbow^\markup { \tiny \italic "ap." } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → Em" } fis4-3\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7" } cis8-3\upbow e8-1\downbow g8-4\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis>2_\markup { \tiny \italic \bold "P+m↑" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <fis\3>8 <d\4>8 <d\3>8 <fis\3>4 | <g\3>8 <e\3>8 <d\4>8 <d\3>8 <g\3>4 | <a,\4>8 <cis\4>8 <e\3>8 <g\3>8 <a,\4>4 | <d\3>4 <d\4>4 <fis\3>4 | <d\3>8 <c\4>8 <fis\3>4 <d\3>4 | <b,\4>8 <d\4>8 <e\3>8 <g\3>8 <d\3>4 | <b,\4>4 <d\3>8 <e\3>8 <e\4>4 | <a,\4>8 <b,\4>8 <cis\4>4 <a,\4>4 | <d\3>4 <fis\3>4 <d\4>4 | <g\3>4 <fis\3>4 <e\3>4 | <a,\4>8 <cis\4>8 <e\3>8 <g\3>8 <a,\4>4 | <d\3>4 <d\4 fis\3>2 | \bar "|."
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
