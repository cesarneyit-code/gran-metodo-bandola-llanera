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
        \tempo 4 = 72
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne r4^\markup { \sans \bold \small "D" } a4_\markup { \italic \bold "m↑" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne r4^\markup { \sans \bold \small "Bm/D" } d'8-4_\markup { \italic \bold "m↑" } b8-1_\markup { \italic \bold "m↑" } fis'4-2_\markup { \italic \bold "a↑" } | \voiceOne r4^\markup { \sans \bold \small "G/B" } b4-2_\markup { \italic \bold "m↑" } g'4-3_\markup { \italic \bold "a↑" } | \voiceOne r4^\markup { \sans \bold \small "A7" } e'4_\markup { \italic \bold "a↑" } cis'4-3_\markup { \italic \bold "m↑" } | \break \voiceOne r4^\markup { \sans \bold \small "D/F#" } d'4-4_\markup { \italic \bold "m↑" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne r4^\markup { \sans \bold \small "G/B (Clímax)" } g'8-3_\markup { \italic \bold "a↑" } d'8-4_\markup { \italic \bold "m↑" } b4-2_\markup { \italic \bold "m↑" } | \voiceOne r4^\markup { \sans \bold \small "A7" } cis'4-3_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne fis'2.-1_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "D" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,2.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo fis2.-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,2.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo <d a>2._\markup { \halign #0.45 \tiny \italic \bold "P+m" } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <a\2>4 <fis'\1>4 | s4 <d'\2>8 <b\2>8 <fis'\1>4 | s4 <b\2>4 <g'\1>4 | s4 <e'\1>4 <cis'\2>4 | s4 <d'\2>4 <fis'\1>4 | s4 <g'\1>8 <d'\2>8 <b\2>4 | s4 <cis'\2>4 <e'\1>4 | <fis'\1>2. | \bar "|." } \new TabVoice { <d\3>2. | <d\3>2. | <b,\4>2. | <a,\4>2. | <fis\3>2. | <b,\4>2. | <a,\4>2. | <d\3 a\2>2. | } >>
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
