\version "2.24.4"
#(set-global-staff-size 15.8)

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
        << \new Voice { \oneVoice <a\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "Arm. XII (roza y levanta)" } <d'\harmonic>4-4 <a'\harmonic>4-4 | \oneVoice <e''\harmonic>2-4^\markup { \sans \bold \small "Prima XII" } <a'\harmonic>4-4 | \voiceOne r4^\markup { \sans \bold \small "Bajo abierto + Arm." } <a'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } <e''\harmonic>4-4 | \voiceOne r4^\markup { \sans \bold \small "A7sus4 (Arm.)" } <d'\harmonic>4-4 <a'\harmonic>4-4 | \break \oneVoice d4\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "D (Canto real Z2)" } cis'8-3\downbow fis'8-1\upbow a4\downbow | \voiceOne r4^\markup { \sans \bold \small "Eco en Arm. XII" } <a'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } <e''\harmonic>4-4 | \oneVoice a,4\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "A7 (Canto real)" } cis'8-3\downbow b8-1\upbow a4\downbow | \voiceOne r4^\markup { \sans \bold \small "D (Campana final)" } <d'\harmonic>2-4^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|." } \new Voice { s2. | s2. | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow^\markup { \tiny \italic "ap." } | s2. | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | s2. | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <a\harmonic\4>4 <d'\harmonic\3>4 <a'\harmonic\2>4 | <e''\harmonic\1>2 <a'\harmonic\2>4 | s4 <a'\harmonic\2>4 <e''\harmonic\1>4 | s4 <d'\harmonic\3>4 <a'\harmonic\2>4 | <d\3>4 <cis'\2>8 <fis'\1>8 <a\2>4 | s4 <a'\harmonic\2>4 <e''\harmonic\1>4 | <a,\4>4 <cis'\2>8 <b\2>8 <a\2>4 | s4 <d'\harmonic\3>2 | \bar "|." } \new TabVoice { s2. | s2. | <d\3>2. | <a,\4>2. | s2. | <d\3>2. | s2. | <d\3>2. | } >>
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
