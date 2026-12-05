\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "26" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "m↑" } fis'4-1_\markup { \italic \bold "a↑" } a4_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "Bm/D" } b8-2_\markup { \italic \bold "m↑" } fis'4-3_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "G/B" } b8-2_\markup { \italic \bold "m↑" } g'4-3_\markup { \italic \bold "a↑" } b4-2_\markup { \italic \bold "m↑" } | \voiceOne r4^\markup { \sans \bold \small "A7" } e'4_\markup { \italic \bold "a↑" } cis'4-4_\markup { \italic \bold "m↑" } | \break \voiceOne r8^\markup { \sans \bold \small "D (terraza)" } a8_\markup { \italic \bold "m↑" } fis'4-1_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Em (clímax)" } b8-2_\markup { \italic \bold "m↑" } g'4-3_\markup { \italic \bold "a↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "A7" } cis'8-4_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } a4_\markup { \italic \bold "m↑" } | \voiceOne fis'2.-1_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "D" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow | \voiceTwo d2\downbow b,4-1\downbow | \voiceTwo b,2.-1\downbow | \voiceTwo a,2\downbow cis4-3\downbow | \voiceTwo d2.\downbow | \voiceTwo e2.-1\downbow | \voiceTwo a,2\downbow cis4-3\downbow | \voiceTwo <d a>2._\markup { \halign #0.45 \tiny \italic \bold "P+m" } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a\2>8 <fis'\1>4 <a\2>4 | s8 <b\2>8 <fis'\1>4 <d'\2>4 | s8 <b\2>8 <g'\1>4 <b\2>4 | s4 <e'\1>4 <cis'\2>4 | s8 <a\2>8 <fis'\1>4 <a'\1>4 | s8 <b\2>8 <g'\1>4 <e'\1>4 | s8 <cis'\2>8 <e'\1>4 <a\2>4 | <fis'\1>2. | \bar "|." } \new TabVoice { <d\3>2. | <d\3>2 <b,\4>4 | <b,\4>2. | <a,\4>2 <cis\4>4 | <d\3>2. | <e\3>2. | <a,\4>2 <cis\4>4 | <d\3 a\2>2. | } >>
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
