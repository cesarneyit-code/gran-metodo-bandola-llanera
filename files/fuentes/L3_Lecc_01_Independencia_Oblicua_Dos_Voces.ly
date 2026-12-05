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
      instrumentName = \markup { \bold \normalsize "1" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "G/D" } b8-1_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } g'4-2_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑>" } e'4_\markup { \italic \bold "a↑" } | \voiceOne fis'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "D" } d'4-4_\markup { \italic \bold "m↑" } a4_\markup { \italic \bold "m↑" } | \break \voiceOne r8^\markup { \sans \bold \small "Bm" } b8-1_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } b'4-4_\markup { \italic \bold "c↑>" } | \voiceOne r8^\markup { \sans \bold \small "Em" } g'8-3_\markup { \italic \bold "a↑" } fis'8-2_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "a↑" } g'4-3_\markup { \italic \bold "c↑>" } | \voiceOne fis'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "D" } <d' fis'>2_\markup { \tiny \italic \bold "m+a↑" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow | \voiceTwo d2.\downbow | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2\downbow a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo b,2-1\downbow_\markup { \tiny \italic "ap." } fis4-1\downbow | \voiceTwo e2.-1\downbow | \voiceTwo a,2\downbow_\markup { \tiny \italic "ap." } cis4-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>4 | s8 <b\2>8 <g'\1>8 <a'\1>8 <g'\1>4 | s8 <cis'\2>8 <e'\1>8 <g'\1>8 <e'\1>4 | <fis'\1>4 <d'\2>4 <a\2>4 | s8 <b\2>8 <fis'\1>8 <a'\1>8 <b'\1>4 | s8 <g'\1>8 <fis'\1>8 <e'\1>8 <d'\2>4 | s8 <cis'\2>8 <e'\1>8 <fis'\1>8 <g'\1>4 | <fis'\1>4 <d'\2 fis'\1>2 | \bar "|." } \new TabVoice { <d\3>2. | <d\3>2. | <a,\4>2. | <d\3>2 <a,\4>4 | <b,\4>2 <fis\3>4 | <e\3>2. | <a,\4>2 <cis\4>4 | <d\3>2. | } >>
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
