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
      instrumentName = \markup { \bold \normalsize "33" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 80
        \key d \major
        \time 6/8
        <d' b'>8\downbow^\markup { \sans \bold \small "D (Escobillao)" } <d' b'>8\upbow <d' b'>8\downbow-> <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <d' b'>8_\markup { \tiny \italic \bold "P+a↑" } | <fis' d''>8\downbow^\markup { \sans \bold \small "G" } <fis' d''>8\upbow <fis' d''>8\downbow-> <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <d' b'>8_\markup { \tiny \italic \bold "P+a↑" } | <cis' a'>8\downbow^\markup { \sans \bold \small "A7" } <cis' a'>8\upbow <cis' a'>8\downbow-> cis''8-4\downbow b'8-2\upbow a'8-1\downbow | <d' b'>4._\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D" } d4.\downbow^\markup { \tiny \italic "ap." } | \break <c' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D7 → G" } <d' c''>8_\markup { \tiny \italic \bold "P+a↑" } <d' b'>4._\markup { \tiny \italic \bold "P+a↑" } | <b gis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "E7 → A7" } <d' b'>8_\markup { \tiny \italic \bold "P+a↑" } <cis' a'>4._\markup { \tiny \italic \bold "P+a↑" } | <b g'>8\downbow^\markup { \sans \bold \small "G → A7" } <b g'>8\upbow <b g'>8\downbow-> cis'8-3\downbow b8-1\upbow a8\downbow | d'8-4\downbow^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d'\2 b'\1>8 <d'\2 b'\1>8 <d'\2 b'\1>8 <e'\2 cis''\1>4 <d'\2 b'\1>8 | <fis'\2 d''\1>8 <fis'\2 d''\1>8 <fis'\2 d''\1>8 <e'\2 cis''\1>4 <d'\2 b'\1>8 | <cis'\2 a'\1>8 <cis'\2 a'\1>8 <cis'\2 a'\1>8 <cis''\1>8 <b'\1>8 <a'\1>8 | <d'\2 b'\1>4. <d\3>4. | <c'\2 a'\1>4 <d'\2 c''\1>8 <d'\2 b'\1>4. | <b\2 gis'\1>4 <d'\2 b'\1>8 <cis'\2 a'\1>4. | <b\2 g'\1>8 <b\2 g'\1>8 <b\2 g'\1>8 <cis'\2>8 <b\2>8 <a\2>8 | <d'\2>8 <fis'\1>8 <a'\1>8 <d\4 fis\3 d'\2 a'\1>4. | \bar "|."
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
