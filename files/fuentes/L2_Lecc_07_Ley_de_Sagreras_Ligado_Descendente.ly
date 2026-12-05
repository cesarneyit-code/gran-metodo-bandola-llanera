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
      instrumentName = \markup { \bold \normalsize "7" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        c''8-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Pos. V (Firme el 1 en Tr.V)" } b'8)-3 b'8-3\downbow(^\markup { \tiny \bold "P.O." } a'8)-1 e'4-3\downbow | f'8-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "En 2ª cuerda" } e'8)-3 e'8-3\downbow(^\markup { \tiny \bold "P.O." } d'8)-1 a4-3\downbow^\markup { \tiny \italic "ap." } | a'8-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "A7 (Pos. II)" } g'8)-2 g'8-2\downbow(^\markup { \tiny \bold "P.O." } fis'8)-1 cis'4-3\downbow | d'8-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "D" } b8)-1 d2\downbow^\markup { \tiny \italic "ap." } | \break b'8-3\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "G (Pos. V)" } a'8)-1 f'8-4\downbow(^\markup { \tiny \bold "P.O." } e'8)-3 d'4-1\downbow | a'8-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "D/F#" } fis'8)-1 d'8-4\downbow(^\markup { \tiny \bold "P.O." } b8)-1 fis4-3\downbow^\markup { \tiny \italic "ap." } | g'8-2\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Em → A7" } e'8) cis'8-3\downbow(^\markup { \tiny \bold "P.O." } b8)-1 a4\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <c''\1>8( <b'\1>8) <b'\1>8( <a'\1>8) <e'\2>4 | <f'\2>8( <e'\2>8) <e'\2>8( <d'\2>8) <a\3>4 | <a'\1>8( <g'\1>8) <g'\1>8( <fis'\1>8) <cis'\2>4 | <d'\2>8( <b\2>8) <d\3>2 | <b'\1>8( <a'\1>8) <f'\2>8( <e'\2>8) <d'\2>4 | <a'\1>8( <fis'\1>8) <d'\2>8( <b\2>8) <fis\3>4 | <g'\1>8( <e'\1>8) <cis'\2>8( <b\2>8) <a\2>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
