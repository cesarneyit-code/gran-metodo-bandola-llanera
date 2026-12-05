\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "XI" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 64
        \key e \minor
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "Misterioso" } \oneVoice b,8-1\downbow^\markup { \sans \bold \small "Em" } <e'\harmonic>8-1^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } a8_\markup { \italic \bold "c↑" } <e''\harmonic>8_\markup { \tiny \italic "m+a↑" } g'4-2_\markup { \italic \bold "c↑>" } | \oneVoice a,8\downbow^\markup { \sans \bold \small "Am" } <e'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } c'8-2_\markup { \italic \bold "c↑" } <a''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } e'8_\markup { \italic \bold "a↑" } | \oneVoice b,8-2\downbow^\markup { \sans \bold \small "B7" } dis8-1_\markup { \italic \bold "m↑" } <b'\harmonic>4-2_\markup { \tiny \italic "m+a↑" } <fis''\harmonic>4-3^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } | \oneVoice <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "Em" } <a'\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } e4-1\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "Duo Style" } \voiceOne b'8-4_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Em" } b'8-4\upbow b'8-4\downbow b'8-4\upbow g'4-2_\markup { \italic \bold "a↑" } | \voiceOne a'8-4_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Am → D7" } a'8-4\upbow g'8-2\downbow g'8-2\upbow fis'4-1_\markup { \italic \bold "a↑>" } | \oneVoice g8-4\downbow^\markup { \sans \bold \small "G → C" } <a'\harmonic>8_\markup { \tiny \italic "m+a↑" } g'8-2_\markup { \italic \bold "c↑" } <c e c' g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \oneVoice <a, fis c' e'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "F#m7b5 → B7" } <b, dis b fis'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \break \mark \markup { \box \bold \small "Campanella" } \oneVoice e'8-1\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "Em" } e'8_\markup { \italic \bold "c↑" } fis'8-3\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } g'4-4\downbow^\markup { \tiny \italic "ap." } | \oneVoice c''8-4\downbow->^\markup { \sans \bold \small "Am → B7" } a'8-1\upbow fis'4-1\trill cis'4-3_\markup { \italic \bold "m↑" } | \oneVoice e8-1\downbow^\markup { \sans \bold \small "Em → B7" } <b'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } e'8_\markup { \italic \bold "c↑" } b,8-2\downbow^\markup { \tiny \italic "ap." } fis'4-3_\markup { \italic \bold "a↑>" } | \oneVoice <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "Em (Z4)" } <b, e a e'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | \voiceTwo e4-3\downbow_\markup { \tiny \italic "ap." } g4-1_\markup { \tiny \bold "H izq." } b,4-1_\markup { \tiny \bold "H izq." } | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } fis2-3_\markup { \tiny \bold "H izq." } | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <b,\4>8 <e\harmonic\3>8^\markup { \tiny "[14]" } <a\2>8 <e'\harmonic\1>8^\markup { \tiny "[12]" } <g'\1>4 | <a,\4>8 <e\harmonic\3>8^\markup { \tiny "[14]" } <c'\2>8 <a'\harmonic\1>4^\markup { \tiny "[17]" } <e'\1>8 | <b,\4>8 <dis\3>8 <b\harmonic\2>4^\markup { \tiny "[14]" } <fis'\harmonic\1>4^\markup { \tiny "[14]" } | <e''\harmonic\1>4 <a'\harmonic\2>4 <e\3>4 | <b'\1>8 <b'\1>8 <b'\1>8 <b'\1>8 <g'\1>4 | <a'\1>8 <a'\1>8 <g'\1>8 <g'\1>8 <fis'\1>4 | <g\3>8 <a\harmonic\2>8^\markup { \tiny "[12]" } <g'\1>8 <c\4 e\3 c'\2 g'\1>4. | <a,\4 fis\3 c'\2 e'\1>4. <b,\4 dis\3 b\2 fis'\1>4. | <e'\2>8 <e'\1>8 <fis'\2>8 <e'\1>8 <g'\2>4 | <c''\1>8 <a'\1>8 <fis'\1>4 <cis'\2>4 | <e\3>8 <b\harmonic\2>8^\markup { \tiny "[14]" } <e'\1>8 <b,\4>8 <fis'\1>4 | <e''\harmonic\1>4 <b,\4 e\3 a\2 e'\1>2 | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | <e\4>4 <g\3>4 <b,\4>4 | <a,\4>4 <fis\3>2 | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
