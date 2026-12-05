\version "2.24.4"
#(set-global-staff-size 15.4)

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
      instrumentName = \markup { \bold \normalsize "25" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key bes \major
        \time 3/4
        \mark \markup { \box \bold \small "Tema y Harp Harm." } bes,8-1\downbow^\markup { \sans \bold \small "Bb" } <d'\harmonic>8^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } c'4-3_\markup { \italic \bold "a↑>" } bes'4-4_\markup { \italic \bold "c↑>" } | <ees bes g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "Eb → F7" } a'8-3\downbow g'8-1\upbow <c f c' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb → D7" } bes'8-4_\markup { \italic \bold "a↑!" } c'4-2_\markup { \italic \bold "m↑" } <fis c' a'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <d g d' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gm (CV)" } d''4-4_\markup { \italic \bold "c↑>" } bes'4-2_\markup { \italic \bold "a↑" } | \break \mark \markup { \box \bold \small "Var. II: Campanella" } ees8-1\downbow^\markup { \sans \bold \small "Eb" } bes8-1_\markup { \italic \bold "m↑" } g'8-3_\markup { \italic \bold "c↑>" } bes'8-4\downbow-> a'8-3\upbow g'8-1\downbow | c8-2\downbow^\markup { \sans \bold \small "F7" } c'8-2_\markup { \italic \bold "m↑" } <f c' f'>8\upbow-.->^\markup { \tiny \bold "ch" } a'8-4\downbow-> g'8-2\upbow f'8-1\downbow | d'4-3\downbow^\markup { \sans \bold \small "Bb → Gm" } <bes''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } g4-3\downbow^\markup { \tiny \italic "ap." } | <c ees c' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Cm7 → F7" } a'4-4_\markup { \italic \bold "c↑>" } f'4-1_\markup { \italic \bold "a↑" } | \break \mark \markup { \box \bold \small "Coda" } bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb → Eb" } c'8-3_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } <ees bes g'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \tuplet 3/2 { a'8-4\downbow^\markup { \sans \bold \small "F7" } g'8-2\upbow f'8-1\downbow } d'4-4\downbow c'4-2\downbow^\markup { \tiny \italic "ap." } | bes4-1\downbow^\markup { \sans \bold \small "Bb → F7" } bes'4-4_\markup { \italic \bold "a↑!" } a'4-3_\markup { \italic \bold "a↑" } | bes'4-4\downbow->^\markup { \sans \bold \small "Bb" } <bes, d bes f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <bes,\4>8 <d\harmonic\3>8^\markup { \tiny "[12]" } <c'\2>4 <bes'\1>4 | <ees\3 bes\2 g'\1>4 <a'\1>8 <g'\1>8 <c\4 f\3 c'\2 a'\1>4 | <bes,\4>8 <bes'\1>8 <c'\2>4 <fis\3 c'\2 a'\1>4 | <d\4 g\3 d'\2 bes'\1>4 <d''\1>4 <bes'\1>4 | <ees\3>8 <bes\2>8 <g'\1>8 <bes'\1>8 <a'\1>8 <g'\1>8 | <c\4>8 <c'\2>8 <f\3 c'\2 f'\1>8 <a'\1>8 <g'\1>8 <f'\1>8 | <d'\2>4 <bes'\harmonic\1>4^\markup { \tiny "[18]" } <g\3>4 | <c\4 ees\3 c'\2 g'\1>4 <a'\1>4 <f'\1>4 | <bes,\4>8 <c'\2>8 <f'\1>8 <ees\3 bes\2 g'\1>4. | \tuplet 3/2 { <a'\1>8 <g'\1>8 <f'\1>8 } <d'\2>4 <c'\2>4 | <bes\2>4 <bes'\1>4 <a'\1>4 | <bes'\1>4 <bes,\4 d\3 bes\2 f'\1>2 | \bar "|."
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
