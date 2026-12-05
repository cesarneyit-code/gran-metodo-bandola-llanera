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
      instrumentName = \markup { \bold \normalsize "6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } g'4-2_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Em → A7" } a8_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "m↑" } fis'4-1_\markup { \italic \bold "a↑" } a4_\markup { \italic \bold "m↑" } | \break \voiceOne r8^\markup { \sans \bold \small "Bm" } b8-1_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } b8-1_\markup { \italic \bold "m↑" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "G → E7" } a8_\markup { \italic \bold "m↑" } gis'4-3_\markup { \italic \bold "c↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "m↑" } g'4-2_\markup { \italic \bold "a↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne a4_\markup { \italic \bold "m↑" }^\markup { \sans \bold \small "D" } <a fis'>2_\markup { \tiny \italic \bold "P+a↑" } | \bar "|." } \new Voice { \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } e4-2\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g2-4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e4-1\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2\downbow^\markup { \tiny \italic "ap." } d4-4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,4-1\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g4-4\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,4\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a\2>8 <fis'\1>8 <a\2>8 <fis'\1>4 | s8 <a\2>8 <g'\1>8 <a\2>8 <g'\1>4 | s8 <a\2>8 <e'\1>8 <a\2>8 <e'\1>4 | s8 <a\2>8 <fis'\1>4 <a\2>4 | s8 <b\2>8 <fis'\1>8 <b\2>8 <fis'\1>4 | s8 <a\2>8 <gis'\1>4 <e'\1>4 | s8 <cis'\2>8 <g'\1>4 <e'\1>4 | <a\2>4 <a\2 fis'\1>2 | \bar "|." } \new TabVoice { <d\3>4 <e\3>4 <fis\3>4 | <g\3>2 <fis\3>4 | <e\3>4 <cis\4>4 <a,\4>4 | <d\3>2 <d\4>4 | <b,\4>4 <cis\4>4 <d\3>4 | <g\3>4 <b,\4>4 <e\3>4 | <a,\4>4 <b,\4>4 <cis\4>4 | <d\3>2. | } >>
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
