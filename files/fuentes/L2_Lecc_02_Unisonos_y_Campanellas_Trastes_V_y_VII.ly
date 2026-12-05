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
      instrumentName = \markup { \bold \normalsize "2" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        d4-1\downbow^\markup { \sans \bold \small "Unísono 4ª(V)=3ª(0)" } d4_\markup { \italic \bold "m↑" } <d d>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | a4-3\downbow^\markup { \circle \tiny \bold "3" }^\markup { \sans \bold \small "Unísono 3ª(VII)=2ª(0)" } a4_\markup { \italic \bold "a↑" } <a a>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | e'4-3\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "Unísono 2ª(VII)=1ª(0)" } e'4_\markup { \italic \bold "c↑" } <e' e'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Campanella en V" } e'4-3\downbow^\markup { \circle \tiny \bold "2" } e'4_\markup { \italic \bold "c↑" } | \break a8-3\downbow^\markup { \circle \tiny \bold "3" }^\markup { \sans \bold \small "D (Campanella)" } a8_\markup { \italic \bold "m↑" } fis'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } e'4-2\downbow^\markup { \circle \tiny \bold "2" } | d8\downbow^\markup { \sans \bold \small "G/D" } d'8-1_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } b'8-3_\markup { \italic \bold "c↑" } e'4_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a8-3\downbow^\markup { \circle \tiny \bold "3" } a8_\markup { \italic \bold "m↑" } cis'8-1\downbow e'4_\markup { \italic \bold "a↑" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d a fis'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>4 <d\3>4 <d\4 d\3>4 | <a\3>4 <a\2>4 <a\3 a\2>4 | <e'\2>4 <e'\1>4 <e'\2 e'\1>4 | <a,\4>4 <e'\2>4 <e'\1>4 | <a\3>8 <a\2>8 <fis'\2>8 <e'\1>8 <e'\2>4 | <d\3>8 <d'\2>8 <e'\1>8 <b'\1>8 <e'\1>4 | <a,\4>8 <a\3>8 <a\2>8 <cis'\2>8 <e'\1>4 | <d\3>4 <d\3 a\2 fis'\1>2 | \bar "|."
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
