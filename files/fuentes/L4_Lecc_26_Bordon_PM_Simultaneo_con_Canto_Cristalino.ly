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
      instrumentName = \markup { \bold \normalsize "26" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key e \minor
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "Em" } e'8_\markup { \italic \bold "a↑" } g'4-2_\markup { \italic \bold "c↑>" } b'4-4_\markup { \italic \bold "c↑>" } | \voiceOne a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Am" } g'4-2_\markup { \italic \bold "a↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "B7" } fis'8-3_\markup { \italic \bold "a↑" } g'4-4_\markup { \italic \bold "c↑>" } fis'4-3_\markup { \italic \bold "a↑" } | \voiceOne e'2_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Em" } b4-2_\markup { \italic \bold "m↑" } | \break \voiceOne g'4-2_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G → D7" } fis'4-1_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne g'4-3_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "C → B7" } e'4_\markup { \italic \bold "a↑" } fis'4-3_\markup { \italic \bold "a↑>" } | \voiceOne r8^\markup { \sans \bold \small "Am → B7" } e'8_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } fis'4-2_\markup { \italic \bold "a↑>" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Em" } <a e'>2_\markup { \tiny \italic \bold "m+a↑" } | \bar "|." } \new Voice { \voiceTwo b,4-1\downbow_\markup { \tiny \italic "P.M." } e4-1\downbow_\markup { \tiny \italic "P.M." } g4-1\downbow_\markup { \tiny \italic "P.M." } | \voiceTwo a,4\downbow_\markup { \tiny \italic "P.M." } e4-1\downbow_\markup { \tiny \italic "P.M." } c4-2\downbow_\markup { \tiny \italic "P.M." } | \voiceTwo b,4-2\downbow_\markup { \tiny \italic "P.M." } dis4-1\downbow_\markup { \tiny \italic "P.M." } b,4-2\downbow_\markup { \tiny \italic "P.M." } | \voiceTwo e4-1\downbow_\markup { \tiny \italic "P.M." } b,4-1\downbow_\markup { \tiny \italic "P.M." } e4-1\downbow | \voiceTwo g4-4\downbow_\markup { \tiny \italic "P.M." } d4\downbow_\markup { \tiny \italic "P.M." } fis4-3\downbow_\markup { \tiny \italic "P.M." } | \voiceTwo c4-2\downbow_\markup { \tiny \italic "P.M." } e4-1\downbow_\markup { \tiny \italic "P.M." } b,4-2\downbow_\markup { \tiny \italic "P.M." } | \voiceTwo a,4\downbow_\markup { \tiny \italic "P.M." } e4-1\downbow_\markup { \tiny \italic "P.M." } b,4-1\downbow_\markup { \tiny \italic "P.M." } | \voiceTwo e4-1\downbow b,2-1\downbow_\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <e'\1>8 <g'\1>4 <b'\1>4 | <a'\1>4 <g'\1>4 <e'\1>4 | s8 <fis'\1>8 <g'\1>4 <fis'\1>4 | <e'\1>2 <b\2>4 | <g'\1>4 <fis'\1>4 <a'\1>4 | <g'\1>4 <e'\1>4 <fis'\1>4 | s8 <e'\1>8 <a'\1>4 <fis'\1>4 | <e'\1>4 <a\2 e'\1>2 | \bar "|." } \new TabVoice { <b,\4>4 <e\3>4 <g\3>4 | <a,\4>4 <e\3>4 <c\4>4 | <b,\4>4 <dis\3>4 <b,\4>4 | <e\3>4 <b,\4>4 <e\3>4 | <g\3>4 <d\3>4 <fis\3>4 | <c\4>4 <e\3>4 <b,\4>4 | <a,\4>4 <e\3>4 <b,\4>4 | <e\3>4 <b,\4>2 | } >>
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
