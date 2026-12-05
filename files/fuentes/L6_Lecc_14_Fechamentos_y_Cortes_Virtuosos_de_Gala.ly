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
      instrumentName = \markup { \bold \normalsize "14" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → A7 → D" } \tuplet 3/2 { a'8-4\downbow g'8-2\upbow fis'8-1\downbow } d'4-4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "D (Corte I)" } cis8-3\upbow d8\downbow <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | a,8\downbow^\markup { \sans \bold \small "Am7 → D7" } e8-1\upbow c'8-2\downbow a'8-4\upbow-> fis'4-1\downbow | g'8-2\downbow->^\markup { \sans \bold \small "G (Corte II)" } a8\upbow g8-4\downbow^\markup { \tiny \italic "ap." } <b, d b g'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \break <b fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Bm7 → E7" } gis'8-3\downbow fis'8-1\upbow e'4\downbow | cis'8-3\downbow^\markup { \sans \bold \small "A (Corte III)" } a,8\downbow <a, e cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | g8-4\downbow^\markup { \sans \bold \small "Gm → A7" } f8-2\upbow a,8\downbow cis8-3\upbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | d''4-4\downbow->^\markup { \sans \bold \small "D (Gran Fechamento)" } <a fis' d''>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d'\2 b'\1>4 \tuplet 3/2 { <a'\1>8 <g'\1>8 <fis'\1>8 } <d'\2>4 | <a,\4>8 <cis\4>8 <d\3>8 <d\4 fis\3 d'\2 a'\1>4. | <a,\4>8 <e\3>8 <c'\2>8 <a'\1>8 <fis'\1>4 | <g'\1>8 <a\2>8 <g\3>8 <b,\4 d\3 b\2 g'\1>4. | <b\2 fis'\1>4 <gis'\1>8 <fis'\1>8 <e'\1>4 | <cis'\2>8 <a,\4>8 <a,\4 e\3 cis'\2 a'\1>2 | <g\3>8 <f\3>8 <a,\4>8 <cis\4>8 <cis'\2>4 | <d''\1>4 <a\3 fis'\2 d''\1>2 | \bar "|."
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
