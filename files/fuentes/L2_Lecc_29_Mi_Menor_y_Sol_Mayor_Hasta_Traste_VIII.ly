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
      instrumentName = \markup { \bold \normalsize "29" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key e \minor
        \time 3/4
        e8-1\downbow^\markup { \sans \bold \small "Em (Pos. II→V)" } fis8-3\upbow g8-4\downbow a8\upbow b8-1\downbow d'8-4\upbow | dis'8-2\downbow^\markup { \sans \bold \small "B7 (Re# = Tr.VI en 2ª)" } e'8-3\upbow a'8-1\downbow b'8-3\upbow c''4-4\downbow-> | b'8-3\downbow^\markup { \sans \bold \small "Am → B7" } a'8-1\upbow g'8^\markup { \tiny \bold "-2" }\downbow fis'8-1\upbow dis'4-4\downbow | e'2-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } e4-1\downbow^\markup { \tiny \italic "ap." } | \break g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Relativo Mayor)" } <b g'>4_\markup { \tiny \italic \bold "P+a↑" }\glissando <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } | fis4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 → G" } a'8-2\downbow b'8-4\upbow g'4^\markup { \tiny \bold "-1" }\downbow | c'4-2\downbow^\markup { \sans \bold \small "Am → B7" } b8-1\downbow a8\upbow dis4-1\downbow^\markup { \tiny \italic "ap." } | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } <b, e b g'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <e\3>8 <fis\3>8 <g\3>8 <a\2>8 <b\2>8 <d'\2>8 | <dis'\2>8 <e'\2>8 <a'\1>8 <b'\1>8 <c''\1>4 | <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <dis'\2>4 | <e'\2>2 <e\3>4 | <g\3>4 <b\2 g'\1>4\glissando <d'\2 b'\1>4 | <fis\3>4 <a'\1>8 <b'\1>8 <g'\1>4 | <c'\2>4 <b\2>8 <a\2>8 <dis\3>4 | <e\3>4 <b,\4 e\3 b\2 g'\1>2 | \bar "|."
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
