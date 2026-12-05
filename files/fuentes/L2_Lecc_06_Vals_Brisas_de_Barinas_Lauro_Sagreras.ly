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
      instrumentName = \markup { \bold \normalsize "6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne r4^\markup { \sans \bold \small "D" } fis'8-1\downbow a'8^\markup { \tiny \bold "-1" }\upbow cis''4-3\downbow-> | \voiceOne b'4.-1_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Bm" } a'8^\markup { \tiny \bold "-1" }_\markup { \italic \bold "a↑" } e'4-3_\markup { \italic \bold "m↑" } | \voiceOne r4^\markup { \sans \bold \small "Em (Pos. III)" } g'8-2\downbow a'8-4\upbow b'4^\markup { \tiny \bold "-4" }_\markup { \italic \bold "c↑>" } | \voiceOne a'4-2_\markup { \italic \bold "c↑" }(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "A7" } g'4)-1 cis'4-2_\markup { \italic \bold "m↑" } | \break \voiceOne d'4-2_\markup { \italic \bold "m↑" }^\markup { \sans \bold \small "D/F#" } <e' cis''>4_\markup { \tiny \italic \bold "m+a↑" } <d' b'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <b g'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "H" } a'8)-4 g'4-2_\markup { \italic \bold "a↑" } | \voiceOne cis'8-3_\markup { \italic \bold "m↑" }^\markup { \sans \bold \small "A7" } b8-1_\markup { \italic \bold "a↑" } a4_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne <a fis'>2._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "D" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo b4.-3\downbow d4.\downbow | \voiceTwo e2-1\downbow_\markup { \tiny \italic "ap." } g4-2\downbow | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo fis4-1\downbow d2\downbow | \voiceTwo g2.-3\downbow | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <fis'\1>8 <a'\1>8 <cis''\1>4 | <b'\1>4. <a'\1>8 <e'\2>4 | s4 <g'\1>8 <a'\1>8 <b'\1>4 | <a'\1>4( <g'\1>4) <cis'\2>4 | <d'\2>4 <e'\2 cis''\1>4 <d'\2 b'\1>4 | <b\2 g'\1>4 <g'\1>8( <a'\1>8) <g'\1>4 | <cis'\2>8 <b\2>8 <a\2>4 <e'\1>4 | <a\2 fis'\1>2. | \bar "|." } \new TabVoice { <d\3>2. | <b\3>4. <d\3>4. | <e\3>2 <g\3>4 | <a,\4>2. | <fis\3>4 <d\3>2 | <g\3>2. | <a,\4>2. | <d\3>2. | } >>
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
