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
      instrumentName = \markup { \bold \normalsize "42" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 3/4
        << \new Voice { \oneVoice <e'\harmonic>4-3^\markup { \tiny \italic \bold "Arm. VII" }^\markup { \sans \bold \small "Arm. VII (suena 8va + 5ª)" } <a'\harmonic>4-3 <e''\harmonic>4-3 | \oneVoice <d'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "Contraste Tr.XII vs Tr.VII" } <a'\harmonic>4-1^\markup { \tiny \italic \bold "Arm. VII" } <a'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } | \voiceOne r4^\markup { \sans \bold \small "D (Bajo real + Arm. VII)" } <a'\harmonic>4-3 <e''\harmonic>4-3 | \voiceOne <b''\harmonic>2.-3^\markup { \sans \bold \small "D" } | \bar "|." } \new Voice { s2. | s2. | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo <d fis>2._\markup { \halign #0.45 \tiny \italic \bold "P+m" } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <e\harmonic\4>4 <a\harmonic\3>4 <e'\harmonic\2>4 | <d'\harmonic\3>4 <a\harmonic\3>4 <a'\harmonic\2>4 | s4 <a\harmonic\3>4 <e'\harmonic\2>4 | <b'\harmonic\1>2. | \bar "|." } \new TabVoice { s2. | s2. | <d\3>2. | <d\4 fis\3>2. | } >>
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
