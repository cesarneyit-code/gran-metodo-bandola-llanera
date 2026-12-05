\version "2.24.4"
#(set-global-staff-size 16.0)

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
        \tempo 4 = 72
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d' fis'>4_\markup { \tiny \italic \bold "P+a↑" }\glissando <e' g'>4_\markup { \tiny \italic \bold "P+a↑" } | <fis' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → D" } <e' g'>4_\markup { \tiny \italic \bold "P+a↑" } <d' fis'>4_\markup { \tiny \italic \bold "P+a↑" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } g'8-2\downbow(^\markup { \tiny \bold "Mord." } a'16-4 g'16)-2 <cis' e'>4_\markup { \tiny \italic \bold "P+a↑" } | <d' fis'>2_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D" } d4\downbow^\markup { \tiny \italic "ap." } | \break <fis b>4_\markup { \tiny \italic \bold "P+m↑" }^\markup { \sans \bold \small "Bm → Em" }\glissando <g c'>4_\markup { \tiny \italic \bold "P+m↑" } <e a>4_\markup { \tiny \italic \bold "P+m↑" } | <e cis'>4_\markup { \tiny \italic \bold "P+m↑" }^\markup { \sans \bold \small "A7" } cis'8-3\downbow(^\markup { \tiny \bold "Mord." } d'16-4 cis'16)-3 a4\downbow | <d' fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → G → A7" } <e' g'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' e'>4_\markup { \tiny \italic \bold "P+a↑" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <d'\2 fis'\1>4\glissando <e'\2 g'\1>4 | <fis'\2 a'\1>4 <e'\2 g'\1>4 <d'\2 fis'\1>4 | <a,\4>4 <g'\1>8( <a'\1>16 <g'\1>16) <cis'\2 e'\1>4 | <d'\2 fis'\1>2 <d\3>4 | <fis\3 b\2>4\glissando <g\3 c'\2>4 <e\3 a\2>4 | <e\3 cis'\2>4 <cis'\2>8( <d'\2>16 <cis'\2>16) <a\2>4 | <d'\2 fis'\1>4 <e'\2 g'\1>4 <cis'\2 e'\1>4 | <d\3>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
