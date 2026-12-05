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
        << \new Voice { \oneVoice <e'\harmonic>4-3^\markup { \tiny \italic \bold "Arm. VII" }^\markup { \sans \bold \small "Arm. VII (suena 8va + 5ª)" } <a'\harmonic>4-3 <e''\harmonic>4-3 | \oneVoice <b''\harmonic>4-3^\markup { \sans \bold \small "1ª en VII y regreso" } <e''\harmonic>4-3 <a'\harmonic>4-3 | \oneVoice <d'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "Contraste Tr.XII vs Tr.VII" } <a'\harmonic>4-1^\markup { \tiny \italic \bold "Arm. VII" } <a'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } | \oneVoice <a\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "A7 (Campanas)" } <e'\harmonic>2-1 | \break \voiceOne r4^\markup { \sans \bold \small "D (Bajo real + Arm. VII)" } <e''\harmonic>4-3 <b''\harmonic>4-3 | \voiceOne b4-1_\markup { \italic \bold "m↑" }^\markup { \sans \bold \small "G/B → A7" } g'4-2_\markup { \italic \bold "a↑" } cis'4-3_\markup { \italic \bold "m↑" } | \voiceOne r4^\markup { \sans \bold \small "D (Campanas XII + VII)" } <a'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } <e'\harmonic>4-1 | \voiceOne <b''\harmonic>2.-3^\markup { \sans \bold \small "D" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | \voiceTwo d2.\downbow | \voiceTwo b,2-1\downbow_\markup { \tiny \italic "ap." } a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow | \voiceTwo <d fis>2._\markup { \tiny \italic \bold "P+m↑" } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <e\harmonic\4>4 <a\harmonic\3>4 <e'\harmonic\2>4 | <b'\harmonic\1>4 <e'\harmonic\2>4 <a\harmonic\3>4 | <d'\harmonic\3>4 <a\harmonic\3>4 <a'\harmonic\2>4 | <a\harmonic\4>4 <e\harmonic\4>2 | s4 <e'\harmonic\2>4 <b'\harmonic\1>4 | <b\2>4 <g'\1>4 <cis'\2>4 | s4 <a'\harmonic\2>4 <e\harmonic\4>4 | <b'\harmonic\1>2. | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | <d\3>2. | <b,\4>2 <a,\4>4 | <d\3>2. | <d\4 fis\3>2. | } >>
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
