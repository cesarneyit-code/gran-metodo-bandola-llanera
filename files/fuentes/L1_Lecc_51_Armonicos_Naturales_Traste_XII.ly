\version "2.24.4"
#(set-global-staff-size 17.8)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 11\mm
  short-indent = 4\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "51" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 3/4
        << \new Voice { \oneVoice <a\harmonic>4-4^\markup { \sans \bold \small "Arm. XII (roza y levanta)" } <d'\harmonic>4-4 <a'\harmonic>4-4 | \oneVoice <e''\harmonic>2-4^\markup { \sans \bold \small "Prima XII" } <a'\harmonic>4-4 | \voiceOne r4^\markup { \sans \bold \small "Bajo real + Arm." } <a'\harmonic>4-4 <e''\harmonic>4-4 | \voiceOne <d'\harmonic>2.-4^\markup { \sans \bold \small "D" } | \bar "|." } \new Voice { s2. | s2. | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2.-1\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <a\harmonic\4>4 <d'\harmonic\3>4 <a'\harmonic\2>4 | <e''\harmonic\1>2 <a'\harmonic\2>4 | s4 <a'\harmonic\2>4 <e''\harmonic\1>4 | <d'\harmonic\3>2. | \bar "|." } \new TabVoice { s2. | s2. | <d\3>2. | <d\4>2. | } >>
      }
    >>
    
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
