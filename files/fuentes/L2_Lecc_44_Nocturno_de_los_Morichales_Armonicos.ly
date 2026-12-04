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
      instrumentName = \markup { \bold \normalsize "44" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \minor
        \time 3/4
        << \new Voice { \voiceOne r4^\markup { \sans \bold \small "Dm" } <a'\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } | \voiceOne r4^\markup { \sans \bold \small "Gm/Bb" } <bes'\harmonic>4-2_\markup { \tiny \italic "m+a↑" } <g''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } | \voiceOne r4^\markup { \sans \bold \small "A7" } <cis''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } <e'\harmonic>4-3^\markup { \tiny \italic \bold "Arm. VII" } | \voiceOne <d'\harmonic>2.-4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "Dm" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo bes,2.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2.-1\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <a'\harmonic\2>4 <d'\harmonic\2>4^\markup { \tiny "[17]" } | s4 <bes\harmonic\2>4^\markup { \tiny "[13]" } <g'\harmonic\1>4^\markup { \tiny "[15]" } | s4 <cis'\harmonic\2>4^\markup { \tiny "[16]" } <e\harmonic\4>4 | <d'\harmonic\3>2. | \bar "|." } \new TabVoice { <d\3>2. | <bes,\4>2. | <a,\4>2. | <d\4>2. | } >>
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
