\version "2.24.4"
#(set-global-staff-size 15.4)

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
      instrumentName = \markup { \bold \normalsize "29" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key g \major
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "I. Harp Harm. + [T]" } \oneVoice <b, d b g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G" } <a'\harmonic>4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } <g''\harmonic>4-2_\markup { \tiny \italic "m+a↑" } | \oneVoice c8-2\downbow^\markup { \sans \bold \small "C → Am7" } <e'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } e'8_\markup { \italic \bold "c↑" } a,8\downbow <a''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } | \oneVoice d8\downbow^\markup { \sans \bold \small "D7" } fis'8-1_\markup { \italic \bold "a↑!" } <fis c' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } a'4-4_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "a↑" } | \oneVoice g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <a'\harmonic>2^\markup { \tiny \italic \bold "Arm. XII" } | \break \mark \markup { \box \bold \small "II. Campanella" } \oneVoice b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } e'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } fis'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } b'8-1_\markup { \italic \bold "a↑>" } | \oneVoice b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm7 → E7" } d'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } <b, e b gis'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \oneVoice a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am7 → D7" } a'8-4_\markup { \italic \bold "a↑!" } c'8-2_\markup { \italic \bold "m↑" } d8\downbow^\markup { \tiny \italic "ap." } fis'4-1_\markup { \italic \bold "a↑>" } | \oneVoice g8-4\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } g4.-4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "III. Duo Style" } \voiceOne g'8-3_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "C" } g'8-3\upbow g'8-3\downbow g'8-3\upbow e'4_\markup { \italic \bold "a↑" } | \voiceOne g'8-2_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "G/D" } g'8-2\upbow b'8-4\downbow-> b'8-4\upbow g'4-1_\markup { \italic \bold "a↑" } | \oneVoice a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 → D7" } cis'8-3_\markup { \italic \bold "m↑!" } g'8-2_\markup { \italic \bold "c↑>" } \tuplet 3/2 { a'8-4\downbow g'8-2\upbow fis'8-1\downbow } a8\downbow^\markup { \tiny \italic "ap." } | \oneVoice g'4-2\downbow->^\markup { \sans \bold \small "G" } <b, d b g'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | \voiceTwo c4-2\downbow_\markup { \tiny \italic "ap." } e4-1_\markup { \tiny \bold "H izq." } c4-2_\markup { \tiny \bold "H izq." } | \voiceTwo d4\downbow fis4-3_\markup { \tiny \bold "H izq." } d4-2_\markup { \tiny \bold "H izq." } | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <b,\4 d\3 b\2 g'\1>4 <a\harmonic\2>4^\markup { \tiny "[12]" } <g'\harmonic\1>4^\markup { \tiny "[15]" } | <c\4>8 <e\harmonic\3>8^\markup { \tiny "[14]" } <e'\1>8 <a,\4>8 <a'\harmonic\1>4^\markup { \tiny "[17]" } | <d\3>8 <fis'\1>8 <fis\3 c'\2 fis'\1>8 <a'\1>4 <fis'\1>8 | <g\3>4 <a'\harmonic\2>2 | <b,\4>8 <e'\2>8 <e'\1>8 <fis'\2>8 <e'\1>8 <b'\1>8 | <b,\4>8 <d'\2>8 <e'\1>8 <b,\4 e\3 b\2 gis'\1>4. | <a,\4>8 <a'\1>8 <c'\2>8 <d\3>8 <fis'\1>4 | <g\3>8 <a\2>8 <g'\1>8 <g\3>4. | <g'\1>8 <g'\1>8 <g'\1>8 <g'\1>8 <e'\1>4 | <g'\1>8 <g'\1>8 <b'\1>8 <b'\1>8 <g'\1>4 | <a,\4>8 <cis'\2>8 <g'\1>8 \tuplet 3/2 { <a'\1>8 <g'\1>8 <fis'\1>8 } <a\2>8 | <g'\1>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | <c\4>4 <e\3>4 <c\4>4 | <d\3>4 <fis\3>4 <d\4>4 | s2. | s2. | } >>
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
