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
      instrumentName = \markup { \bold \normalsize "22" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 70
        \key g \major
        \time 3/4
        g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'4-2\turn b'4-4\downbow-> | a'8-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "C → Am" } g'8)-2 e'4\turn c'4-2\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } fis'4-1\turn a'4-4\downbow-> | g'8-2\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "G" } a'16-4 g'16)-2 fis'4-1\downbow a4\downbow^\markup { \tiny \italic "ap." } | \break b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } e'4\turn g'4-2\downbow-> | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 → D7" } cis'4-3\turn d4\downbow^\markup { \tiny \italic "ap." } | g'4-2\turn^\markup { \sans \bold \small "G → C → D7" } e'4\downbow fis'4-1\downbow-> | g'4-2\downbow->^\markup { \sans \bold \small "G" } <b, d b g'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <g\3>4 <g'\1>4 <b'\1>4 | <a'\1>8( <g'\1>8) <e'\1>4 <c'\2>4 | <d\3>4 <fis'\1>4 <a'\1>4 | <g'\1>8( <a'\1>16 <g'\1>16) <fis'\1>4 <a\2>4 | <b,\4>4 <e'\1>4 <g'\1>4 | <a,\4>4 <cis'\2>4 <d\3>4 | <g'\1>4 <e'\1>4 <fis'\1>4 | <g'\1>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|."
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
