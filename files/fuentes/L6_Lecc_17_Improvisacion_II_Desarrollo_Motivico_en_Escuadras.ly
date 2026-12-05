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
      instrumentName = \markup { \bold \normalsize "17" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 80
        \key d \major
        \time 6/8
        d'8-1\downbow^\markup { \sans \bold \small "D (Motivo Base)" } a'8-1_\markup { \italic \bold "a↑" } cis''8-4_\markup { \italic \bold "c↑>" } b'8-3\downbow a'8-1\upbow e'8-3\downbow^\markup { \tiny \italic "ap." } | e'8-1\downbow^\markup { \sans \bold \small "G (Secuencia +2ª)" } b'8-1_\markup { \italic \bold "a↑" } d''8-4_\markup { \italic \bold "c↑>" } cis''8-3\downbow b'8-1\upbow fis'8-3\downbow^\markup { \tiny \italic "ap." } | fis'8-1\downbow^\markup { \sans \bold \small "A7 (Clímax XII)" } cis''8-1_\markup { \italic \bold "a↑" } e''8-4_\markup { \italic \bold "c↑>" } d''8-2\downbow cis''8-1\upbow b'8^\markup { \tiny \bold "-1" }\downbow | a'8^\markup { \tiny \bold "-1" }\downbow^\markup { \sans \bold \small "D" } fis'8^\markup { \tiny \bold "-1" }\upbow d'8-4\downbow d4.\downbow^\markup { \tiny \italic "ap." } | \break fis8-2\downbow^\markup { \sans \bold \small "D7 → G" } c'8-1\downbow a'8-4_\markup { \italic \bold "c↑>" } <d' b'>4._\markup { \tiny \italic \bold "P+a↑" } | b,8-1\downbow^\markup { \sans \bold \small "E7 → A7" } e8-1\downbow gis'8-3_\markup { \italic \bold "c↑>" } <cis' a'>4._\markup { \tiny \italic \bold "P+a↑" } | a'8-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "D → G → A7" } fis'8)-1 g'8-2\upbow e'8\downbow cis'8-3\upbow a8\downbow | d'8-4\downbow^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d'\2>8 <a'\1>8 <cis''\1>8 <b'\1>8 <a'\1>8 <e'\2>8 | <e'\2>8 <b'\1>8 <d''\1>8 <cis''\1>8 <b'\1>8 <fis'\2>8 | <fis'\2>8 <cis''\1>8 <e''\1>8 <d''\1>8 <cis''\1>8 <b'\1>8 | <a'\1>8 <fis'\1>8 <d'\2>8 <d\3>4. | <fis\3>8 <c'\2>8 <a'\1>8 <d'\2 b'\1>4. | <b,\4>8 <e\3>8 <gis'\1>8 <cis'\2 a'\1>4. | <a'\1>8( <fis'\1>8) <g'\1>8 <e'\1>8 <cis'\2>8 <a\2>8 | <d'\2>8 <fis'\1>8 <a'\1>8 <d\4 fis\3 d'\2 a'\1>4. | \bar "|."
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
