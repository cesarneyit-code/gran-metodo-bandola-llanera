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
      instrumentName = \markup { \bold \normalsize "31" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        <b, d>4_\markup { \tiny \italic \bold "P+m↑" }^\markup { \sans \bold \small "D (Corre suave el par de dedos)" } <cis e>4_\markup { \tiny \italic \bold "P+m↑" }\glissando <d fis>4_\markup { \tiny \italic \bold "P+m↑" } | <e g>4_\markup { \tiny \italic \bold "P+m↑" }^\markup { \sans \bold \small "G" }\glissando <d fis>2_\markup { \tiny \italic \bold "P+m↑" } | e8-1\downbow(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "A7 (Terceras quebradas ligadas)" } fis8)-3 a4_\markup { \italic \bold "m↑" } cis4-3\downbow^\markup { \tiny \italic "ap." } | <cis e>4_\markup { \tiny \italic \bold "P+m↑" }^\markup { \sans \bold \small "D" }\glissando <d fis>4_\markup { \tiny \italic \bold "P+m↑" } d4\downbow^\markup { \tiny \italic "ap." } | \break <fis b>4_\markup { \tiny \italic \bold "P+m↑" }^\markup { \sans \bold \small "Bm → G (Terceras altas)" }\glissando <g c'>4_\markup { \tiny \italic \bold "P+m↑" }\glissando <a d'>4_\markup { \tiny \italic \bold "P+m↑" } | d'8-1\downbow(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "D/F#" } e'8)-3 a'4-1_\markup { \italic \bold "a↑" } <fis b>4_\markup { \tiny \italic \bold "P+m↑" } | <e a>4_\markup { \tiny \italic \bold "P+m↑" }^\markup { \sans \bold \small "Em → A7" } <cis e>4_\markup { \tiny \italic \bold "P+m↑" } a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis>2_\markup { \tiny \italic \bold "P+m↑" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4 d\3>4 <cis\4 e\3>4\glissando <d\4 fis\3>4 | <e\4 g\3>4\glissando <d\4 fis\3>2 | <e\3>8( <fis\3>8) <a\2>4 <cis\4>4 | <cis\4 e\3>4\glissando <d\4 fis\3>4 <d\3>4 | <fis\3 b\2>4\glissando <g\3 c'\2>4\glissando <a\3 d'\2>4 | <d'\2>8( <e'\2>8) <a'\1>4 <fis\3 b\2>4 | <e\3 a\2>4 <cis\4 e\3>4 <a,\4>4 | <d\3>4 <d\4 fis\3>2 | \bar "|."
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
