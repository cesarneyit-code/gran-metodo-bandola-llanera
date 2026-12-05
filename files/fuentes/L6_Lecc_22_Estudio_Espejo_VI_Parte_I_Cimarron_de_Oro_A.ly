\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "22" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \minor
        \time 3/4
        d''4-4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "Dm (Llamado Pos. X)" } d''8-4\downbow(^\markup { \tiny \bold "P.O." } c''8)-2 bes'8^\markup { \tiny \bold "-1" }\downbow a'8-1\upbow | bes'8-2\downbow(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "Gm" } d''8)-4 bes'8-2\upbow g'8^\markup { \tiny \bold "-1" }\downbow d'4-3\downbow^\markup { \tiny \italic "ap." } | a'8-3\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "A7 (Zaghrouda)" } bes'16-4 a'16)-3 g'8-1\upbow e'8\downbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | d8\downbow^\markup { \sans \bold \small "Dm" } d'8-4_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "a↑!" } d''4.-4_\markup { \italic \bold "c↑>" } | \break fis8-2\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "D7 (I7 → IVm)" } c'8-1\downbow a'8-3_\markup { \italic \bold "c↑>" } c''8-4\downbow-> a'4-1\upbow | bes'8-2\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Gm" } g'8)-1 d'8-3\downbow g'8-1\upbow d''4-4_\markup { \italic \bold "c↑>" } | c''8-4\downbow^\markup { \sans \bold \small "C7 → F" } bes'8-2\upbow a'8-1\downbow c''8-4\upbow e''4-4\downbow-> | d''8-3\downbow^\markup { \sans \bold \small "Bb → A7" } bes'8-1\upbow a'8^\markup { \tiny \bold "-1" }\downbow g'8^\markup { \tiny \bold "-1" }\upbow cis''4-4\downbow-> | \break d'8-1\downbow^\markup { \sans \bold \small "Dm (Campanella)" } e'8_\markup { \italic \bold "c↑" } f'8-4\downbow e'8_\markup { \italic \bold "c↑" } a'4-1_\markup { \italic \bold "c↑>" } | <d' bes'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Gm → Bb" } <c' a'>4_\markup { \tiny \italic \bold "P+a↑" } <d' f'>4_\markup { \tiny \italic \bold "P+a↑" } | \tuplet 3/2 { a'8-4\downbow^\markup { \sans \bold \small "A7" } g'8-2\upbow f'8-1\downbow } e'4\downbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | d''4-4\downbow->^\markup { \sans \bold \small "Dm → D" } <a fis' d''>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d''\1>4 <d''\1>8( <c''\1>8) <bes'\1>8 <a'\1>8 | <bes'\1>8( <d''\1>8) <bes'\1>8 <g'\1>8 <d'\2>4 | <a'\1>8( <bes'\1>16 <a'\1>16) <g'\1>8 <e'\1>8 <cis'\2>4 | <d\3>8 <d'\2>8 <a'\1>8 <d''\1>4. | <fis\3>8 <c'\2>8 <a'\1>8 <c''\1>8 <a'\1>4 | <bes'\1>8( <g'\1>8) <d'\2>8 <g'\1>8 <d''\1>4 | <c''\1>8 <bes'\1>8 <a'\1>8 <c''\1>8 <e''\1>4 | <d''\1>8 <bes'\1>8 <a'\1>8 <g'\1>8 <cis''\1>4 | <d'\2>8 <e'\1>8 <f'\2>8 <e'\1>8 <a'\1>4 | <d'\2 bes'\1>4 <c'\2 a'\1>4 <d'\2 f'\1>4 | \tuplet 3/2 { <a'\1>8 <g'\1>8 <f'\1>8 } <e'\1>4 <cis'\2>4 | <d''\1>4 <a\3 fis'\2 d''\1>2 | \bar "|."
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
