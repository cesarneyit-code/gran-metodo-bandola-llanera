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
      instrumentName = \markup { \bold \normalsize "17" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key g \major
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "c↑>" } <b a'>4_\markup { \tiny \italic \bold "P+a↑" } g'4-2_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Am7" } e'8_\markup { \italic \bold "a↑" } <c' a'>4_\markup { \tiny \italic \bold "P+a↑" } g'4-2_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "D7" } fis'8-1_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne <a g'>2_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G" } a4_\markup { \italic \bold "m↑" } | \break \voiceOne <c' g'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "C → C#dim7" } e'4_\markup { \italic \bold "a↑" } <cis' g'>4_\markup { \tiny \italic \bold "P+a↑" } | \voiceOne <a g'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G/D → E7" } fis'4-1_\markup { \italic \bold "a↑" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } | \voiceOne a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Am7 → D7" } g'4-2_\markup { \italic \bold "a↑" } fis'4-1_\markup { \italic \bold "a↑>" } | \voiceOne g'4-2_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G" } <b g'>2_\markup { \tiny \italic \bold "P+a↑" } | \bar "|." } \new Voice { \voiceTwo b,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } c4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } d4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,4\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } c4-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g4-4\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } b,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } | \voiceTwo c2-2\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2\downbow^\markup { \tiny \italic "ap." } b,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } | \voiceTwo a,4\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g4-4\downbow^\markup { \tiny \italic "ap." } b,2\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <g'\1>8 <b\2 a'\1>4 <g'\1>4 | s8 <e'\1>8 <c'\2 a'\1>4 <g'\1>4 | s8 <fis'\1>8 <a'\1>4 <fis'\1>4 | <a\2 g'\1>2 <a\2>4 | <c'\2 g'\1>4 <e'\1>4 <cis'\2 g'\1>4 | <a\2 g'\1>4 <fis'\1>4 <b\2 gis'\1>4 | <a'\1>4 <g'\1>4 <fis'\1>4 | <g'\1>4 <b\2 g'\1>2 | \bar "|." } \new TabVoice { <b,\4>4 <c\4>4 <d\3>4 | <a,\4>4 <b,\4>4 <c\4>4 | <d\3>4 <e\3>4 <fis\3>4 | <g\3>4 <d\3>4 <b,\4>4 | <c\4>2 <cis\4>4 | <d\3>2 <b,\4>4 | <a,\4>4 <d\3>4 <fis\3>4 | <g\3>4 <b,\4>2 | } >>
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
