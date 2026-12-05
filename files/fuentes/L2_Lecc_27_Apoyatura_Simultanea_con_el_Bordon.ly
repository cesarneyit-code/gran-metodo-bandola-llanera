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
      instrumentName = \markup { \bold \normalsize "27" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne fis'8-1_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "D (P y 1ª nota del ligado juntas)" } g'8)-2 fis'4-1_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑" } | \voiceOne g'8-2_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "G" } a'8)-4 g'4-2_\markup { \italic \bold "a↑" } b4-1_\markup { \italic \bold "m↑" } | \voiceOne cis'8-3_\markup { \italic \bold "m↑" }(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "A7" } b8)-1 a4_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne d'2-4_\markup { \italic \bold "m↑" }^\markup { \sans \bold \small "D" } fis'4-1_\markup { \italic \bold "a↑" } | \break \voiceOne a'8-4_\markup { \italic \bold "c↑" }(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Bm (CII)" } fis'8)-1 d'4-4_\markup { \italic \bold "a↑" } b4-1_\markup { \italic \bold "m↑" } | \voiceOne b'8-4_\markup { \italic \bold "c↑" }(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Em" } a'8)-1 g'4^\markup { \tiny \bold "-1" }_\markup { \italic \bold "a↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne g'8-2_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "A7" } e'8) cis'4-3_\markup { \italic \bold "m↑" } b4-1_\markup { \italic \bold "m↑" } | \voiceOne <a fis'>2._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "D" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow | \voiceTwo g2.-3\downbow | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow a,4\downbow fis4-3\downbow | \voiceTwo b,2.-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo e4-3\downbow_\markup { \tiny \italic "ap." } g4-3\downbow e4-1\downbow | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <fis'\1>8( <g'\1>8) <fis'\1>4 <d'\2>4 | <g'\1>8( <a'\1>8) <g'\1>4 <b\2>4 | <cis'\2>8( <b\2>8) <a\2>4 <e'\1>4 | <d'\2>2 <fis'\1>4 | <a'\1>8( <fis'\1>8) <d'\2>4 <b\2>4 | <b'\1>8( <a'\1>8) <g'\1>4 <e'\1>4 | <g'\1>8( <e'\1>8) <cis'\2>4 <b\2>4 | <a\2 fis'\1>2. | \bar "|." } \new TabVoice { <d\3>2. | <g\3>2. | <a,\4>2. | <d\3>4 <a,\4>4 <fis\3>4 | <b,\4>2. | <e\4>4 <g\3>4 <e\3>4 | <a,\4>2. | <d\3>2. | } >>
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
