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
        \tempo 4 = 74
        \key c \minor
        \time 3/4
        <c ees c' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Cm" } aes'8-4\downbow g'8-3\upbow c'4-3\downbow^\markup { \tiny \italic "ap." } | <c f c' f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Fm (CI)" } aes'4-4_\markup { \italic \bold "c↑>" } f'4-1_\markup { \italic \bold "a↑" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G7" } f8-2\downbow b8-1\upbow g'4-3\downbow-> | aes'8-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Cm" } g'8)-3 c'4-3\downbow^\markup { \tiny \italic "ap." } ees4-1\downbow^\markup { \tiny \italic "ap." } | \break bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb7 → Eb" } c'4-3_\markup { \italic \bold "m↑" } <ees bes g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <c aes c' aes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Ab" } g'4-2_\markup { \italic \bold "a↑" } ees'4-4_\markup { \italic \bold "m↑" } | f4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Fm → G7" } f'8-1\downbow g'8-3\upbow b4-1\downbow^\markup { \tiny \italic "ap." } | c'4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Cm" } <c ees c' g'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <c\4 ees\3 c'\2 g'\1>4 <aes'\1>8 <g'\1>8 <c'\2>4 | <c\4 f\3 c'\2 f'\1>4 <aes'\1>4 <f'\1>4 | <b,\4>4 <f\3>8 <b\2>8 <g'\1>4 | <aes'\1>8( <g'\1>8) <c'\2>4 <ees\3>4 | <bes,\4>4 <c'\2>4 <ees\3 bes\2 g'\1>4 | <c\4 aes\3 c'\2 aes'\1>4 <g'\1>4 <ees'\2>4 | <f\3>4 <f'\1>8 <g'\1>8 <b\2>4 | <c'\2>4 <c\4 ees\3 c'\2 g'\1>2 | \bar "|."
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
