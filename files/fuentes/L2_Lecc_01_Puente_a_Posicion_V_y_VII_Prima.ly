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
      instrumentName = \markup { \bold \normalsize "1" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Pos. II→V→VII)" } fis'8-1\downbow a'8^\markup { \tiny \bold "-1" }\upbow b'4^\markup { \tiny \bold "-1" }\downbow | cis''8-3\downbow^\markup { \sans \bold \small "Pos. VII (7-9-10)" } d''8-4\upbow cis''8-3\downbow b'8-1\upbow a'4^\markup { \tiny \bold "-1" }\downbow | g4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Pos. V)" } b'8-3\downbow a'8-1\upbow d'4-1\downbow | a'8-1\downbow^\markup { \sans \bold \small "D" } fis'8^\markup { \tiny \bold "-1" }\upbow d'2-4\downbow^\markup { \tiny \italic "ap." } | \break a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Pos. V→VII)" } a'8-1\downbow b'8^\markup { \tiny \bold "-1" }\upbow cis''4-3\downbow | d''4-4\downbow->^\markup { \sans \bold \small "D (Clímax Re5)" } cis''8-3\downbow b'8-1\upbow a'4^\markup { \tiny \bold "-1" }\downbow | g'8-2\downbow^\markup { \sans \bold \small "A7" } fis'8-1\upbow e'4\downbow cis'4-3\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <fis'\1>8 <a'\1>8 <b'\1>4 | <cis''\1>8 <d''\1>8 <cis''\1>8 <b'\1>8 <a'\1>4 | <g\3>4 <b'\1>8 <a'\1>8 <d'\2>4 | <a'\1>8 <fis'\1>8 <d'\2>2 | <a,\4>4 <a'\1>8 <b'\1>8 <cis''\1>4 | <d''\1>4 <cis''\1>8 <b'\1>8 <a'\1>4 | <g'\1>8 <fis'\1>8 <e'\1>4 <cis'\2>4 | <d'\2>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
