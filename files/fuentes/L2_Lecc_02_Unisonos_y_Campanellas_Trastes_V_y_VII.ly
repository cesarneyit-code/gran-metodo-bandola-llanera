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
      instrumentName = \markup { \bold \normalsize "2" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        d4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Unísono 4ª(V)=3ª(0)" } d4_\markup { \italic \bold "m↑" } <d d>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | a4-3\downbow^\markup { \tiny \italic "ap." \circle \tiny \bold "3" }^\markup { \sans \bold \small "Unísono 3ª(VII)=2ª(0)" } a4_\markup { \italic \bold "a↑" } <a a>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | e'4-3\downbow^\markup { \tiny \italic "ap." \circle \tiny \bold "2" }^\markup { \sans \bold \small "Unísono 2ª(VII)=1ª(0)" } e'4_\markup { \italic \bold "c↑" } <e' e'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } | a8-3\downbow^\markup { \circle \tiny \bold "3" }^\markup { \sans \bold \small "Campanella D" } a8_\markup { \italic \bold "m↑" } fis'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } <d e' fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>4 <d\3>4 <d\4 d\3>4 | <a\3>4 <a\2>4 <a\3 a\2>4 | <e'\2>4 <e'\1>4 <e'\2 e'\1>4 | <a\3>8 <a\2>8 <fis'\2>8 <e'\1>8 <d\3 e'\2 fis'\1>4 | \bar "|."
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
