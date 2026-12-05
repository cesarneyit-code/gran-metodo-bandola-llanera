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
      instrumentName = \markup { \bold \normalsize "G.17" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 60
        \key e \minor
        \time 2/4
        << \new Voice { \oneVoice b,16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em (Trémolo)" } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } e16-1\downbow^\markup { \tiny \italic "ap." } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } | \oneVoice a,16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } e16-1\downbow^\markup { \tiny \italic "ap." } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } | \oneVoice b,16-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "B7" } fis'16-3_\markup { \italic \bold "c↑" } fis'16-3_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "m↑" } dis16-1\downbow^\markup { \tiny \italic "ap." } fis'16-3_\markup { \italic \bold "c↑" } fis'16-3_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "m↑" } | \oneVoice e16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } b,4-1\downbow^\markup { \tiny \italic "ap." } | \break \voiceOne b'16-4_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Em (Duo Style)" } b'16-4\upbow b'16-4\downbow b'16-4\upbow g'16-2\downbow g'16-2\upbow g'16-2\downbow g'16-2\upbow | \voiceOne a'16-4_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Am → B7" } a'16-4\upbow g'16-2\downbow g'16-2\upbow fis'16-3\downbow fis'16-3\upbow fis'8-3\downbow-> | \oneVoice e16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em → B7" } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } b,16-2\downbow^\markup { \tiny \italic "ap." } fis'16-3_\markup { \italic \bold "c↑" } fis'16-3_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "m↑" } | \oneVoice e8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } e'8_\markup { \italic \bold "a↑" } <b, e a e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { s2 | s2 | s2 | s2 | \voiceTwo e4-3\downbow_\markup { \tiny \italic "ap." } e4-1_\markup { \tiny \bold "H izq." } | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } b,4-2_\markup { \tiny \bold "H izq." } | s2 | s2 | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        << \new TabVoice { <b,\4>16 <e'\1>16 <e'\1>16 <e'\1>16 <e\3>16 <g'\1>16 <g'\1>16 <g'\1>16 | <a,\4>16 <a'\1>16 <a'\1>16 <a'\1>16 <e\3>16 <g'\1>16 <g'\1>16 <g'\1>16 | <b,\4>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <dis\3>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 | <e\3>16 <e'\1>16 <e'\1>16 <e'\1>16 <b,\4>4 | <b'\1>16 <b'\1>16 <b'\1>16 <b'\1>16 <g'\1>16 <g'\1>16 <g'\1>16 <g'\1>16 | <a'\1>16 <a'\1>16 <g'\1>16 <g'\1>16 <fis'\1>16 <fis'\1>16 <fis'\1>8 | <e\3>16 <e'\1>16 <e'\1>16 <e'\1>16 <b,\4>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 | <e\3>8 <e'\1>8 <b,\4 e\3 a\2 e'\1>4 | \bar "|." } \new TabVoice { s2 | s2 | s2 | s2 | <e\4>4 <e\3>4 | <a,\4>4 <b,\4>4 | s2 | s2 | } >>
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
