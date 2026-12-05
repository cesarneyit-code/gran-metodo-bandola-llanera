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
      instrumentName = \markup { \bold \normalsize "E.10" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "Ascenso I→IX" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }\glissando <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }\glissando <e' cis''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <fis' d''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <e' cis''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "Descenso" } <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } a,4\downbow^\markup { \tiny \italic "ap." } | \break r8^\markup { \column { \sans \bold \small "Frase sabanera en sextas (D → G)" \vspace #0.15 \tiny \italic "(∏)" } } <d' b'>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <e' cis''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <fis' d''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <e' cis''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G → D/F#" } <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "Em → A7" } <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <fis g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d' fis'>2_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a\2 fis'\1>4 <b\2 g'\1>4\glissando <cis'\2 a'\1>4 | <d'\2 b'\1>4\glissando <e'\2 cis''\1>4 <fis'\2 d''\1>4 | <e'\2 cis''\1>4 <d'\2 b'\1>4 <cis'\2 a'\1>4 | <b\2 g'\1>4 <a\2 fis'\1>4 <a,\4>4 | s8 <d'\2 b'\1>8 <e'\2 cis''\1>4 <fis'\2 d''\1>4 | <e'\2 cis''\1>4 <d'\2 b'\1>4 <cis'\2 a'\1>4 | <b\2 g'\1>4 <a\2 fis'\1>4 <fis\3 g'\1>4 | <d\3>4 <d'\2 fis'\1>2 | \bar "|."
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
