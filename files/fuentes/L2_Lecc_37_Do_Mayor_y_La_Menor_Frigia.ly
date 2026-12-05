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
      instrumentName = \markup { \bold \normalsize "37" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key a \minor
        \time 3/4
        c4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C (Relativo Mayor)" } e8-1\downbow a8\upbow c'4-2\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G7 → C" } f'8-1\downbow e'8\upbow c'4-3\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → E7" } c'8-3\downbow bes8-1\upbow e4-1\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } a4\downbow e'4_\markup { \italic \bold "a↑" } | \break a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am (Pos. II-V)" } a8\downbow c'8-2\upbow a'4-4\downbow-> | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'8-3\downbow f'8-1\upbow e'4\downbow | f4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F → E7" } c'8-3\downbow b8-2\upbow gis'4-4\downbow | a4\downbow^\markup { \sans \bold \small "Am" } <a, e c' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <c\4>4 <e\3>8 <a\2>8 <c'\2>4 | <g\3>4 <f'\1>8 <e'\1>8 <c'\2>4 | <d\3>4 <c'\2>8 <bes\2>8 <e\3>4 | <a,\4>4 <a\2>4 <e'\1>4 | <a,\4>4 <a\2>8 <c'\2>8 <a'\1>4 | <g\3>4 <g'\1>8 <f'\1>8 <e'\1>4 | <f\3>4 <c'\2>8 <b\2>8 <gis'\1>4 | <a\2>4 <a,\4 e\3 c'\2 a'\1>2 | \bar "|."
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
