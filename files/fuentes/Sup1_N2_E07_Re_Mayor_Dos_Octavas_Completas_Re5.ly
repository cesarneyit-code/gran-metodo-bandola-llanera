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
      instrumentName = \markup { \bold \normalsize "E.7" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 92
        \key d \major
        \time 4/4
        a,8\downbow^\markup { \sans \bold \small "Pos. II (Íntegra)" } b,8-1\upbow cis8-3\downbow d8\upbow e8-1\downbow fis8-3\upbow g8-4\downbow a8\upbow | b8-1\downbow^\markup { \sans \bold \small "Traslado a Pos. V" } cis'8-3\upbow d'8-4\downbow e'8\upbow fis'8-1\downbow g'8-2\upbow a'8^\markup { \tiny \bold "-1" }\downbow b'8-3\upbow | cis''8^\markup { \tiny \bold "-3" }\downbow^\markup { \sans \bold \small "Cumbre en Pos. VII y descenso" } d''8-4\upbow cis''8-3\downbow b'8-1\upbow a'8^\markup { \tiny \bold "-3" }\downbow g'8-1\upbow fis'8^\markup { \tiny \bold "-1" }\downbow e'8\upbow | d'8-4\downbow cis'8-3\upbow b8-1\downbow a8\upbow g8-4\downbow fis8-3\upbow e8-1\downbow d8\upbow | \break d8\downbow^\markup { \sans \bold \small "Terceras quebradas (II → VII)" } fis8-3\upbow e8-1\downbow g8-4\upbow fis8-3\downbow a8\upbow b8-1\downbow d'8-4\upbow | cis'8-3\downbow fis'8-1\upbow e'8\downbow g'8-2\upbow a'8^\markup { \tiny \bold "-1" }\downbow cis''8-4\upbow b'8-2\downbow d''8-4\upbow | d''8-4\downbow->^\markup { \sans \bold \small "Arpegio de tónica descendente" } a'8-1\upbow e'8-3\downbow d'8-1\upbow fis8-1\downbow d8\upbow cis8-3\downbow a,8\upbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d'4-4\downbow^\markup { \tiny \italic "ap." } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>8 <b,\4>8 <cis\4>8 <d\3>8 <e\3>8 <fis\3>8 <g\3>8 <a\2>8 | <b\2>8 <cis'\2>8 <d'\2>8 <e'\1>8 <fis'\1>8 <g'\1>8 <a'\1>8 <b'\1>8 | <cis''\1>8 <d''\1>8 <cis''\1>8 <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 | <d'\2>8 <cis'\2>8 <b\2>8 <a\2>8 <g\3>8 <fis\3>8 <e\3>8 <d\3>8 | <d\3>8 <fis\3>8 <e\3>8 <g\3>8 <fis\3>8 <a\2>8 <b\2>8 <d'\2>8 | <cis'\2>8 <fis'\1>8 <e'\1>8 <g'\1>8 <a'\1>8 <cis''\1>8 <b'\1>8 <d''\1>8 | <d''\1>8 <a'\1>8 <e'\2>8 <d'\2>8 <fis\3>8 <d\3>8 <cis\4>8 <a,\4>8 | <d\3>4 <d'\2>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
