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
      instrumentName = \markup { \bold \normalsize "17" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 58
        \key d \major
        \time 6/8
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "D (Arriba 3+3 | Bajo 2+2+2)" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑" } fis'8-1_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "G" } b8-2_\markup { \italic \bold "m↑" } g'8-3_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑" } g'8-3_\markup { \italic \bold "a↑" } b8-2_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } e'8_\markup { \italic \bold "a↑" } cis'8-3_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "D → D7" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } c'8-2_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } | \break \voiceOne r8^\markup { \sans \bold \small "G (Pos. V)" } d'8-1_\markup { \italic \bold "m↑" } b'8-3_\markup { \italic \bold "a↑" } cis''8-4_\markup { \italic \bold "c↑" } b'8-3_\markup { \italic \bold "a↑" } d'8-1_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "D/F#" } d'8-2_\markup { \italic \bold "m↑" } a'8-3_\markup { \italic \bold "a↑" } b'8-4_\markup { \italic \bold "c↑" } a'8-3_\markup { \italic \bold "a↑" } d'8-2_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "Em → A7" } b8-2_\markup { \italic \bold "m↑" } g'8-3_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } | \voiceOne <a fis'>2._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "D" } | \bar "|." } \new Voice { \voiceTwo d4\downbow a,4\downbow fis4-3\downbow | \voiceTwo g4-4\downbow d4\downbow b,4-1\downbow | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } e4-1\downbow cis4-4\downbow | \voiceTwo d4\downbow a,4\downbow fis4-3\downbow | \voiceTwo d4-1\downbow_\markup { \tiny \italic "ap." } g4-1\downbow d4\downbow | \voiceTwo fis4-1\downbow_\markup { \tiny \italic "ap." } d4\downbow d4-1\downbow | \voiceTwo e4-1\downbow_\markup { \tiny \italic "ap." } a,4\downbow cis4-4\downbow | \voiceTwo d2.\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        << \new TabVoice { s8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>8 <a\2>8 | s8 <b\2>8 <g'\1>8 <a'\1>8 <g'\1>8 <b\2>8 | s8 <cis'\2>8 <e'\1>8 <g'\1>8 <e'\1>8 <cis'\2>8 | s8 <a\2>8 <fis'\1>8 <c'\2>8 <fis'\1>8 <a\2>8 | s8 <d'\2>8 <b'\1>8 <cis''\1>8 <b'\1>8 <d'\2>8 | s8 <d'\2>8 <a'\1>8 <b'\1>8 <a'\1>8 <d'\2>8 | s8 <b\2>8 <g'\1>8 <e'\1>8 <cis'\2>8 <e'\1>8 | <a\2 fis'\1>2. | \bar "|." } \new TabVoice { <d\3>4 <a,\4>4 <fis\3>4 | <g\3>4 <d\3>4 <b,\4>4 | <a,\4>4 <e\3>4 <cis\4>4 | <d\3>4 <a,\4>4 <fis\3>4 | <d\4>4 <g\3>4 <d\3>4 | <fis\3>4 <d\3>4 <d\4>4 | <e\3>4 <a,\4>4 <cis\4>4 | <d\3>2. | } >>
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
