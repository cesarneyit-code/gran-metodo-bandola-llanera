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
      instrumentName = \markup { \bold \normalsize "25" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 78
        \key a \minor
        \time 6/8
        a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Am" } c8-2\upbow e8-1\downbow-> a,8\downbow_\markup { \tiny \italic "P.M." } e8-1\upbow c'8-2\downbow-> | b,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "G" } d8\upbow g8-4\downbow-> d8\downbow_\markup { \tiny \italic "P.M." } a8\upbow g'8-2\downbow-> | c8-2\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "F" } f8-2\upbow c'8-2\downbow-> f8-2\downbow_\markup { \tiny \italic "P.M." } c'8-2\upbow f'8-1\downbow-> | b,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "E7" } e8-1\upbow gis'8-3\downbow-> a,4.\downbow^\markup { \tiny \italic "ap." } | \break d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm" } f8-2\upbow c'8-2\downbow-> d8\downbow_\markup { \tiny \italic "P.M." } c'8-2\upbow a'8-4\downbow-> | a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Am" } e8-1\upbow a'8-4\downbow-> g'8-2\upbow e'8\downbow c'8-2\upbow | b,8-2\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "E7" } dis8-1\upbow e8-2\downbow-> b8-2\upbow e'8\downbow gis'8-4\upbow-> | a'8-4\downbow->^\markup { \sans \bold \small "Am" } a,4\downbow->_\markup { \tiny \italic "P.M." } <a, e c' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a,\4>8 <c\4>8 <e\3>8 <a,\4>8 <e\3>8 <c'\2>8 | <b,\4>8 <d\3>8 <g\3>8 <d\3>8 <a\2>8 <g'\1>8 | <c\4>8 <f\3>8 <c'\2>8 <f\3>8 <c'\2>8 <f'\1>8 | <b,\4>8 <e\3>8 <gis'\1>8 <a,\4>4. | <d\3>8 <f\3>8 <c'\2>8 <d\3>8 <c'\2>8 <a'\1>8 | <a,\4>8 <e\3>8 <a'\1>8 <g'\1>8 <e'\1>8 <c'\2>8 | <b,\4>8 <dis\3>8 <e\3>8 <b\2>8 <e'\1>8 <gis'\1>8 | <a'\1>8 <a,\4>4 <a,\4 e\3 c'\2 a'\1>4. | \bar "|."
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
