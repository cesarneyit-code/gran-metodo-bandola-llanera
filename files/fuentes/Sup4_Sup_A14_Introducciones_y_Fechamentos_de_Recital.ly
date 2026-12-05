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
      instrumentName = \markup { \bold \normalsize "A.14" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key g \major
        \time 3/4
        \mark \markup { \box \bold \small "Intro Pasaje" } g8-4\downbow^\markup { \sans \bold \small "G → E7" } <a'\harmonic>8^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } g'8-2_\markup { \italic \bold "c↑>" } <b, e b gis'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am7 → D7 → G" } a'8-4_\markup { \italic \bold "c↑>" } d8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑>" } <b, d b g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \mark \markup { \box \bold \small "Fechamento I" } <c e c' g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C → C#dim7" } <cis g cis' bes'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/D → D7 → G" } b'8-4_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "a↑" } <b, d b g'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \break \key e \minor \mark \markup { \box \bold \small "Fechamento II" } a,8\downbow^\markup { \sans \bold \small "Am → B7" } e8-1\upbow c'8-2\downbow <b, dis b fis'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "Em" } <b, e a e'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \key g \major \mark \markup { \box \bold \small "Fechamento III" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → C → D7" } <e' c''>4_\markup { \tiny \italic \bold "P+a↑" } <fis' c''>4_\markup { \tiny \italic \bold "P+a↑" } | d''4-4\downbow->^\markup { \sans \bold \small "G" } <g d' b'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <g\3>8 <a\harmonic\2>8^\markup { \tiny "[12]" } <g'\1>8 <b,\4 e\3 b\2 gis'\1>4. | <a,\4>8 <a'\1>8 <d\3>8 <fis'\1>8 <b,\4 d\3 b\2 g'\1>4 | <c\4 e\3 c'\2 g'\1>4. <cis\4 g\3 cis'\2 bes'\1>4. | <d\3>8 <b'\1>8 <fis'\1>8 <b,\4 d\3 b\2 g'\1>4. | <a,\4>8 <e\3>8 <c'\2>8 <b,\4 dis\3 b\2 fis'\1>4. | <e''\harmonic\1>4 <b,\4 e\3 a\2 e'\1>2 | <d'\2 b'\1>4 <e'\2 c''\1>4 <fis'\2 c''\1>4 | <d''\1>4 <g\3 d'\2 b'\1>2 | \bar "|."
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
