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
      instrumentName = \markup { \bold \normalsize "37" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key a \major
        \time 3/4
        a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } e4-1\downbow^\markup { \tiny \italic "ap." } cis'4-3\downbow | cis4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F#m" } fis4-3\downbow a4\downbow | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm7" } fis4-3\downbow d4\downbow^\markup { \tiny \italic "ap." } | e4-1\downbow^\markup { \sans \bold \small "E7" } b,4-1\downbow e4-4\downbow^\markup { \tiny \italic "ap." } | \break a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A → A7" } cis4-3\downbow g4-4\downbow^\markup { \tiny \italic "ap." } | fis4-3\downbow^\markup { \sans \bold \small "D" } d4\downbow d4-4\downbow^\markup { \tiny \italic "ap." } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7" } e4-1\downbow gis4-3\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <a, e>2_\markup { \tiny \italic \bold "P+m↑" } | \break cis4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F#m → C#7" } fis4-3\downbow f4-2\downbow^\markup { \tiny \italic "ap." } | fis4-3\downbow^\markup { \sans \bold \small "D → B7" } b,4-2\downbow^\markup { \tiny \italic "ap." } dis4-1\downbow | e4-1\downbow^\markup { \sans \bold \small "A/E → E7" } cis4-3\downbow b,4-1\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <a, e cis'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a,\4>4 <e\3>4 <cis'\2>4 | <cis\4>4 <fis\3>4 <a\2>4 | <b,\4>4 <fis\3>4 <d\3>4 | <e\3>4 <b,\4>4 <e\4>4 | <a,\4>4 <cis\4>4 <g\3>4 | <fis\3>4 <d\3>4 <d\4>4 | <b,\4>4 <e\3>4 <gis\3>4 | <a,\4>4 <a,\4 e\3>2 | <cis\4>4 <fis\3>4 <f\3>4 | <fis\3>4 <b,\4>4 <dis\3>4 | <e\3>4 <cis\4>4 <b,\4>4 | <a,\4>4 <a,\4 e\3 cis'\2>2 | \bar "|."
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
