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
      instrumentName = \markup { \bold \normalsize "21" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } cis''4-4_\markup { \italic \bold "c↑>" } a'4-1_\markup { \italic \bold "a↑" } | <fis c' a'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "D7/F#" } c''4-4_\markup { \italic \bold "c↑>" } a'4-1_\markup { \italic \bold "a↑" } | <d g d' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G → G#dim7" } <gis d' b'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D/A → B7" } d'8-4_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } <b, dis b fis'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \break b,8-1\downbow^\markup { \sans \bold \small "E7" } e8-1_\markup { \italic \bold "m↑" } gis'8-3_\markup { \italic \bold "a↑!" } b'4-4_\markup { \italic \bold "c↑>" } gis'8-1_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-1_\markup { \italic \bold "m↑" } a'8-2_\markup { \italic \bold "a↑" } cis''8-4\downbow-> b'8-2\upbow a'8-1\downbow | <d' fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → G → A7" } <e' g'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' e'>4_\markup { \tiny \italic \bold "P+a↑" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 fis\3 d'\2 a'\1>4 <cis''\1>4 <a'\1>4 | <fis\3 c'\2 a'\1>4 <c''\1>4 <a'\1>4 | <d\4 g\3 d'\2 b'\1>4. <gis\3 d'\2 b'\1>4. | <a,\4>8 <d'\2>8 <a'\1>8 <b,\4 dis\3 b\2 fis'\1>4. | <b,\4>8 <e\3>8 <gis'\1>8 <b'\1>4 <gis'\1>8 | <a,\4>8 <cis'\2>8 <a'\1>8 <cis''\1>8 <b'\1>8 <a'\1>8 | <d'\2 fis'\1>4 <e'\2 g'\1>4 <cis'\2 e'\1>4 | <d\3>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
