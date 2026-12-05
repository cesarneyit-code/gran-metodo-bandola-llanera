\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne r4^\markup { \sans \bold \small "D (Canta en ② Pos. V)" } d'4-1\downbow^\markup { \circle \tiny \bold "2" } e'4-3\downbow | \voiceOne fis'2-4_\markup { \italic \bold "m↑" \circle \tiny \bold "2" }^\markup { \sans \bold \small "D/F#" } e'4-1_\markup { \italic \bold "m↑" } | \voiceOne g'4-4_\markup { \italic \bold "m↑" \circle \tiny \bold "2" }^\markup { \sans \bold \small "G (Pos. V)" } fis'8-2_\markup { \italic \bold "a↑" } e'8-1_\markup { \italic \bold "m↑" } d'4-2_\markup { \italic \bold "m↑" } | \voiceOne cis'2-3_\markup { \italic \bold "m↑" \circle \tiny \bold "2" }^\markup { \sans \bold \small "A7" } a4_\markup { \italic \bold "m↑" } | \break \voiceOne r4^\markup { \sans \bold \small "Bm" } d'4-4_\markup { \italic \bold "m↑" \circle \tiny \bold "2" } e'4^\markup { \tiny \bold "-4" }_\markup { \italic \bold "m↑" } | \voiceOne e'2-4_\markup { \italic \bold "m↑" \circle \tiny \bold "2" }^\markup { \sans \bold \small "Em7" } d'4-1_\markup { \italic \bold "m↑" } | \voiceOne d'8-2_\markup { \italic \bold "m↑" \circle \tiny \bold "2" }^\markup { \sans \bold \small "A7" } cis'8-1_\markup { \italic \bold "a↑" } b4^\markup { \tiny \bold "-1" }_\markup { \italic \bold "m↑" } cis'4-3_\markup { \italic \bold "a↑" } | \voiceOne d'2.-4_\markup { \italic \bold "m↑" \circle \tiny \bold "2" }^\markup { \sans \bold \small "D" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow | \voiceTwo fis2.-3\downbow_\markup { \tiny \italic "ap." } | \voiceTwo g2-3\downbow_\markup { \tiny \italic "ap." } g4-1\downbow | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo b,2-1\downbow_\markup { \tiny \italic "ap." } fis4-1\downbow | \voiceTwo e2.-3\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <d'\2>4 <e'\2>4 | <fis'\2>2 <e'\2>4 | <g'\2>4 <fis'\2>8 <e'\2>8 <d'\2>4 | <cis'\2>2 <a\2>4 | s4 <d'\2>4 <e'\2>4 | <e'\2>2 <d'\2>4 | <d'\2>8 <cis'\2>8 <b\2>4 <cis'\2>4 | <d'\2>2. | \bar "|." } \new TabVoice { <d\3>2. | <fis\4>2. | <g\4>2 <g\3>4 | <a,\4>2. | <b,\4>2 <fis\3>4 | <e\4>2. | <a,\4>2. | <d\3>2. | } >>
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
