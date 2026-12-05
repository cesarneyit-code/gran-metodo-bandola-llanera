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
      instrumentName = \markup { \bold \normalsize "2" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 68
        \key g \major
        \time 3/4
        << \new Voice { \oneVoice r8^\markup { \sans \bold \small "G (1ª Voz)" } a8_\markup { \italic \bold "m↑" } b8-1_\markup { \italic \bold "m↑" } c'8-2_\markup { \italic \bold "m↑" } d'4-4_\markup { \italic \bold "m↑>" } | \voiceOne r8^\markup { \sans \bold \small "D7 (2ª Voz en Tiple)" } e'8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne <b g'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "G → C (3ª Voz en Bajo)" } <c' e'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <c' fis'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "D7 → G" } <b g'>4_\markup { \tiny \italic \bold "m+a↑" } | \break \voiceOne <b g'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Em → Am" } <b e'>4_\markup { \tiny \italic \bold "m+a↑" } <c' a'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <c' fis'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "D7" } a'4-4_\markup { \italic \bold "c↑>" } <c' e'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <b g'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "G → C → D7" } <c' e'>4_\markup { \tiny \italic \bold "m+a↑" } <c' fis'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <b g'>2._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "G" } | \bar "|." } \new Voice { s2. | \voiceTwo c'2-2_\markup { \italic \bold "m↑" } a4_\markup { \italic \bold "m↑" } | \voiceTwo r8 b,8-1\downbow c8-2\upbow d8\downbow e4-1\downbow | \voiceTwo fis4-3\downbow d4\downbow g4-4\downbow | \voiceTwo b,4-1\downbow_\markup { \tiny \italic "ap." } e4-1\downbow a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow fis4-3\downbow a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo g4-4\downbow c4-2\downbow_\markup { \tiny \italic "ap." } d4\downbow | \voiceTwo g2.-4\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a\2>8 <b\2>8 <c'\2>8 <d'\2>4 | s8 <e'\1>8 <fis'\1>8 <g'\1>8 <a'\1>4 | <b\2 g'\1>2 <c'\2 e'\1>4 | <c'\2 fis'\1>2 <b\2 g'\1>4 | <b\2 g'\1>4 <b\2 e'\1>4 <c'\2 a'\1>4 | <c'\2 fis'\1>4 <a'\1>4 <c'\2 e'\1>4 | <b\2 g'\1>4 <c'\2 e'\1>4 <c'\2 fis'\1>4 | <b\2 g'\1>2. | \bar "|." } \new TabVoice { s2. | <c'\2>2 <a\2>4 | s8 <b,\4>8 <c\4>8 <d\3>8 <e\3>4 | <fis\3>4 <d\3>4 <g\3>4 | <b,\4>4 <e\3>4 <a,\4>4 | <d\3>4 <fis\3>4 <a,\4>4 | <g\3>4 <c\4>4 <d\3>4 | <g\3>2. | } >>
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
