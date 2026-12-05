\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "5" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key f \major
        \time 3/4
        f4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F (Pos. III: 1 en Tr.III)" } c'8-1\downbow d'8-3\upbow a'4-3\downbow | bes'4-4\downbow->^\markup { \sans \bold \small "Bb (Pos. III)" } a'8-3\downbow g'8-1\upbow d'4-3\downbow | c4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C7" } c'8-1\downbow g'8-1\upbow a'4-3\downbow | a'4-3\downbow^\markup { \sans \bold \small "F" } <c f d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Relativo en Pos. III)" } d'8-3\downbow c'8-1\upbow g4-3\downbow | g4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm (Pos. III)" } c'8-1\downbow g'8-1\upbow bes'4-4\downbow-> | a'8-3\downbow^\markup { \sans \bold \small "C7" } g'8-1\upbow d'4-3\downbow c'4-1\downbow | f4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F" } <c f d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <f\3>4 <c'\2>8 <d'\2>8 <a'\1>4 | <bes'\1>4 <a'\1>8 <g'\1>8 <d'\2>4 | <c\4>4 <c'\2>8 <g'\1>8 <a'\1>4 | <a'\1>4 <c\4 f\3 d'\2 a'\1>2 | <d\3>4 <d'\2>8 <c'\2>8 <g\3>4 | <g\3>4 <c'\2>8 <g'\1>8 <bes'\1>4 | <a'\1>8 <g'\1>8 <d'\2>4 <c'\2>4 | <f\3>4 <c\4 f\3 d'\2 a'\1>2 | \bar "|."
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
