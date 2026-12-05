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
      instrumentName = \markup { \bold \normalsize "33" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 86
        \key g \major
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "A (Tema Brillante)" } \voiceOne b'8-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G" } a'8-3_\markup { \italic \bold "a↑" } g'8-1_\markup { \italic \bold "a↑" } d'8-4_\markup { \italic \bold "m↑" } b8-1_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "m↑" } | \voiceOne c'4-2_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "D7" } fis'4-1_\markup { \italic \bold "a↑>" } a'4-4_\markup { \italic \bold "c↑>" } | \oneVoice a'8-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "D7" } g'8-2_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "a↑" } c'8-2_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "m↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } | \oneVoice g8-4\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "a↑" } b'4.-4_\markup { \italic \bold "c↑>" } | \break \oneVoice <b, f b f'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G7 → C" } g'8-3_\markup { \italic \bold "c↑" } a'8-4_\markup { \italic \bold "c↑>" } <c e c' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \oneVoice a'8-4\downbow^\markup { \sans \bold \small "Am7 → D7" } g'8-2\upbow e'8\downbow c'8-2\upbow fis'4-1\downbow-> | \oneVoice <a g'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → E7" } b'4-4_\markup { \italic \bold "c↑>" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } | \oneVoice a'8-4\downbow^\markup { \sans \bold \small "Am7 → D7 → G" } fis'8-1\upbow g'4-2\downbow-> <b, d b g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \break \mark \markup { \box \bold \small "B (Menor y Bravura)" } \oneVoice b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } b'8-4_\markup { \italic \bold "a↑!" } b8-1_\markup { \italic \bold "m↑" } g'8-1_\markup { \italic \bold "a↑" } e'4_\markup { \italic \bold "a↑" } | \oneVoice <b, dis b fis'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "B7 → Em" } g'8-2\downbow fis'8-1\upbow e'4\downbow | \oneVoice c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → D7" } c'8-3_\markup { \italic \bold "m↑" } g'8-4_\markup { \italic \bold "c↑>" } \tuplet 3/2 { a'8-4\downbow g'8-2\upbow fis'8-1\downbow } a8\downbow^\markup { \tiny \italic "ap." } | \oneVoice b'4-4\downbow->^\markup { \sans \bold \small "G" } <b, d b g'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \bar "|." } \new Voice { \voiceTwo g2-2\downbow b,4\downbow_\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } | \voiceTwo d4\downbow fis4-3\downbow_\markup { \tiny \italic "ap." } a,4\downbow_\markup { \tiny \italic "ap." } | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <b'\1>8 <a'\1>8 <g'\1>8 <d'\2>8 <b\2>8 <a\2>8 | <c'\2>4 <fis'\1>4 <a'\1>4 | <a'\1>8 <g'\1>8 <fis'\1>8 <c'\2>8 <a\2>8 <fis\3>8 | <g\3>8 <a\2>8 <g'\1>8 <b'\1>4. | <b,\4 f\3 b\2 f'\1>4 <g'\1>8 <a'\1>8 <c\4 e\3 c'\2 g'\1>4 | <a'\1>8 <g'\1>8 <e'\1>8 <c'\2>8 <fis'\1>4 | <a\2 g'\1>4 <b'\1>4 <b\2 gis'\1>4 | <a'\1>8 <fis'\1>8 <g'\1>4 <b,\4 d\3 b\2 g'\1>4 | <b,\4>8 <b'\1>8 <b\2>8 <g'\1>8 <e'\1>4 | <b,\4 dis\3 b\2 fis'\1>4 <g'\1>8 <fis'\1>8 <e'\1>4 | <c\4>8 <c'\2>8 <g'\1>8 \tuplet 3/2 { <a'\1>8 <g'\1>8 <fis'\1>8 } <a\2>8 | <b'\1>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|." } \new TabVoice { <g\3>2 <b,\4>4 | <d\3>4 <fis\3>4 <a,\4>4 | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
