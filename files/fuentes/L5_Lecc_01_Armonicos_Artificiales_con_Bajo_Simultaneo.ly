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
      instrumentName = \markup { \bold \normalsize "1" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 64
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne r4^\markup { \sans \bold \small "D" } <fis''\harmonic>4-1^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } <d''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } | \voiceOne r4^\markup { \sans \bold \small "G" } <g''\harmonic>4-2_\markup { \tiny \italic "m+a↑" } <a'\harmonic>4_\markup { \tiny \italic "m+a↑" } | \voiceOne r4^\markup { \sans \bold \small "A7" } <e''\harmonic>4_\markup { \tiny \italic "m+a↑" } <cis''\harmonic>4-3_\markup { \tiny \italic "m+a↑" } | \voiceOne <d''\harmonic>2-4_\markup { \tiny \italic "m+a↑" }^\markup { \sans \bold \small "D" } fis'4-1_\markup { \italic \bold "a↑" } | \break \voiceOne r4^\markup { \sans \bold \small "Bm" } <fis''\harmonic>4-1_\markup { \tiny \italic "m+a↑" } <b'\harmonic>4-1_\markup { \tiny \italic "m+a↑" } | \voiceOne r4^\markup { \sans \bold \small "Em" } <g''\harmonic>4-2_\markup { \tiny \italic "m+a↑" } <e''\harmonic>4_\markup { \tiny \italic "m+a↑" } | \voiceOne r4^\markup { \sans \bold \small "A7" } <g''\harmonic>4-2_\markup { \tiny \italic "m+a↑" } <cis''\harmonic>4-3_\markup { \tiny \italic "m+a↑" } | \voiceOne <fis''\harmonic>4-1_\markup { \tiny \italic "m+a↑" }^\markup { \sans \bold \small "D" } <a fis'>2_\markup { \tiny \italic \bold "m+a↑" } | \bar "|." } \new Voice { \voiceTwo d2\downbow d4-3\downbow_\markup { \tiny \italic "ap." } | \voiceTwo g2-4\downbow d4\downbow | \voiceTwo a,2\downbow_\markup { \tiny \italic "ap." } e4-1\downbow | \voiceTwo d2.\downbow | \voiceTwo b,2-1\downbow_\markup { \tiny \italic "ap." } fis4-3\downbow | \voiceTwo e2-1\downbow b,4-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,2\downbow_\markup { \tiny \italic "ap." } cis4-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <fis'\harmonic\1>4^\markup { \tiny "[14]" } <d'\harmonic\2>4^\markup { \tiny "[17]" } | s4 <g'\harmonic\1>4^\markup { \tiny "[15]" } <a\harmonic\2>4^\markup { \tiny "[12]" } | s4 <e'\harmonic\1>4^\markup { \tiny "[12]" } <cis'\harmonic\2>4^\markup { \tiny "[16]" } | <d'\harmonic\2>2^\markup { \tiny "[17]" } <fis'\1>4 | s4 <fis'\harmonic\1>4^\markup { \tiny "[14]" } <b\harmonic\2>4^\markup { \tiny "[14]" } | s4 <g'\harmonic\1>4^\markup { \tiny "[15]" } <e'\harmonic\1>4^\markup { \tiny "[12]" } | s4 <g'\harmonic\1>4^\markup { \tiny "[15]" } <cis'\harmonic\2>4^\markup { \tiny "[16]" } | <fis'\harmonic\1>4^\markup { \tiny "[14]" } <a\2 fis'\1>2 | \bar "|." } \new TabVoice { <d\3>2 <d\4>4 | <g\3>2 <d\3>4 | <a,\4>2 <e\3>4 | <d\3>2. | <b,\4>2 <fis\3>4 | <e\3>2 <b,\4>4 | <a,\4>2 <cis\4>4 | <d\3>2. | } >>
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
