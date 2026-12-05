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
      instrumentName = \markup { \bold \normalsize "6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 84
        \key d \major
        \time 6/8
        d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Llamado X)" } d''4-4_\markup { \italic \bold "c↑>" } d''8-4\downbow cis''8-3\upbow d''8-4\downbow-> | e''8-4\downbow->^\markup { \sans \bold \small "G" } d''8-2\upbow b'8^\markup { \tiny \bold "-1" }\downbow g'8-3\downbow b'8-1\upbow g'8-3\downbow | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis''4-4_\markup { \italic \bold "c↑>" } b'8-2\downbow a'8-1\upbow e'8-3\downbow | d'8-1\downbow^\markup { \sans \bold \small "D" } a'8-1_\markup { \italic \bold "a↑" } cis''8-4_\markup { \italic \bold "c↑>" } d''4.-4_\markup { \italic \bold "c↑>" } | \break <a fis' d''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "D → D7" } <a fis' c''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <b g' d''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "G → E7" } <gis e' b'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | a,8\downbow^\markup { \sans \bold \small "A7" } cis'8-1\downbow a'8-2\upbow cis''8-4\downbow-> b'8-2\upbow a'8-1\downbow | d''8-4\downbow->^\markup { \sans \bold \small "D" } fis'8-3\upbow a8-1\downbow <a fis' d''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <d''\1>4 <d''\1>8 <cis''\1>8 <d''\1>8 | <e''\1>8 <d''\1>8 <b'\1>8 <g'\2>8 <b'\1>8 <g'\2>8 | <a,\4>8 <cis''\1>4 <b'\1>8 <a'\1>8 <e'\2>8 | <d'\2>8 <a'\1>8 <cis''\1>8 <d''\1>4. | <a\3 fis'\2 d''\1>4. <a\3 fis'\2 c''\1>4. | <b\3 g'\2 d''\1>4. <gis\3 e'\2 b'\1>4. | <a,\4>8 <cis'\2>8 <a'\1>8 <cis''\1>8 <b'\1>8 <a'\1>8 | <d''\1>8 <fis'\2>8 <a\3>8 <a\3 fis'\2 d''\1>4. | \bar "|."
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
