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
      instrumentName = \markup { \bold \normalsize "4" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key g \major
        \time 3/4
        << \new Voice { \voiceOne g'4-2_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } g'4-2_\markup { \italic \bold "c↑>" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "C → Am" } c'8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne fis'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "D7" } c'8-2_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "m↑" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne g'4-2_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G" } b4-1_\markup { \italic \bold "m↑" } a4_\markup { \italic \bold "m↑" } | \break \voiceOne g'4-2_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Em" } fis'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } b4-1_\markup { \italic \bold "m↑" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "C → A7" } c'4-2_\markup { \italic \bold "m↑" } cis'4-3_\markup { \italic \bold "m↑>" } | \voiceOne r8^\markup { \sans \bold \small "D7" } a8_\markup { \italic \bold "m↑" } c'8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } fis'4-1_\markup { \italic \bold "a↑>" } | \voiceOne g'4-2_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G" } <b g'>2_\markup { \tiny \italic \bold "P+a↑" } | \bar "|." } \new Voice { \voiceTwo g4-3\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo c4-2\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g2-3\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e2-1\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo c4-2\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g4-3\downbow^\markup { \tiny \italic "ap." } b,2-1\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <g'\1>4 <a\2>8 <fis'\1>8 <g'\1>4 | <e'\1>4 <c'\2>8 <e'\1>8 <a'\1>4 | <fis'\1>4 <c'\2>8 <a\2>8 <fis'\1>4 | <g'\1>4 <b\2>4 <a\2>4 | <g'\1>4 <fis'\1>8 <e'\1>8 <b\2>4 | <e'\1>4 <c'\2>4 <cis'\2>4 | s8 <a\2>8 <c'\2>8 <e'\1>8 <fis'\1>4 | <g'\1>4 <b\2 g'\1>2 | \bar "|." } \new TabVoice { <g\3>4 <fis\3>4 <e\3>4 | <c\4>4 <e\3>4 <a,\4>4 | <d\3>4 <fis\3>4 <a,\4>4 | <g\3>2 <b,\4>4 | <e\3>2 <b,\4>4 | <c\4>4 <e\3>4 <a,\4>4 | <d\3>4 <a,\4>4 <fis\3>4 | <g\3>4 <b,\4>2 | } >>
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
