\version "2.24.4"
#(set-global-staff-size 15.4)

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
      instrumentName = \markup { \bold \normalsize "35" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 80
        \key d \major
        \time 6/8
        \mark \markup { \box \bold \small "I. USX / Pos. XII" } fis8-1\downbow^\markup { \sans \bold \small "D" } a8-4\upbow^\markup { \tiny \bold "USX↗" } d'8-1\downbow e'8-3\upbow^\markup { \tiny \bold "USX↗" } a'8-1\downbow d''8-4\upbow-> | e''8-4\downbow->^\markup { \sans \bold \small "G" } d''8-2\upbow b'8^\markup { \tiny \bold "-1" }\downbow^\markup { \tiny \bold "DSX↘" } g'8-4\upbow e'8-1\downbow b8-3\downbow | a,8\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "A7" } g8-2\downbow cis'8-1_\markup { \italic \bold "a↑" } cis''8-4_\markup { \italic \bold "c↑>" } b'8-2\downbow a'8-1\upbow | d'8-1\downbow^\markup { \sans \bold \small "D" } a'8-1_\markup { \italic \bold "a↑" } d''8-4_\markup { \italic \bold "c↑>" } <a fis' d''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \break \mark \markup { \box \bold \small "II. Sweep-Hybrid" } fis8-4\downbow^\markup { \sans \bold \small "Bm7" } a8-2\downbow d'8-1_\markup { \italic \bold "a↑" } b'8-3_\markup { \italic \bold "c↑>" } d'8-1_\markup { \italic \bold "a↑" } a8-2_\markup { \italic \bold "m↑" } | e8-3\downbow^\markup { \sans \bold \small "Em7 → A7" } g8-1\downbow b'8-3_\markup { \italic \bold "c↑>" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8^\markup { \tiny \bold "-1" }_\markup { \italic \bold "m↑" } a'8-2_\markup { \italic \bold "c↑>" } | fis8-2\downbow^\markup { \sans \bold \small "D7 → G" } c'8-1\downbow a'8-4_\markup { \italic \bold "c↑>" } <d' b'>4._\markup { \tiny \italic \bold "P+a↑" } | b,8-1\downbow^\markup { \sans \bold \small "E7 → A7" } e8-1\downbow gis'8-3_\markup { \italic \bold "c↑>" } a,4.\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "III. P.M. y Cierre" } d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "D (P.M.)" } d8-4\upbow a'8-4_\markup { \italic \bold "c↑>" } fis8-3\downbow_\markup { \tiny \italic "P.M." } d8\upbow cis''8-4_\markup { \italic \bold "c↑>" } | g8-4\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "G" } d8\upbow b'8-3_\markup { \italic \bold "c↑>" } <d' b'>4._\markup { \tiny \italic \bold "P+a↑" } | a,8\downbow^\markup { \sans \bold \small "A7 (Crosspicking)" } e8-1\downbow cis'8-3\upbow a'8-4\downbow g'8-2\upbow e'8\downbow | fis'8-1\downbow->^\markup { \sans \bold \small "D" } d'8-4\upbow d8\downbow <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <fis\3>8 <a\3>8 <d'\2>8 <e'\2>8 <a'\1>8 <d''\1>8 | <e''\1>8 <d''\1>8 <b'\1>8 <g'\2>8 <e'\2>8 <b\3>8 | <a,\4>8 <g\3>8 <cis'\2>8 <cis''\1>8 <b'\1>8 <a'\1>8 | <d'\2>8 <a'\1>8 <d''\1>8 <a\3 fis'\2 d''\1>4. | <fis\4>8 <a\3>8 <d'\2>8 <b'\1>8 <d'\2>8 <a\3>8 | <e\4>8 <g\3>8 <b'\1>8 <a,\4>8 <cis'\2>8 <a'\1>8 | <fis\3>8 <c'\2>8 <a'\1>8 <d'\2 b'\1>4. | <b,\4>8 <e\3>8 <gis'\1>8 <a,\4>4. | <d\3>8 <d\4>8 <a'\1>8 <fis\3>8 <d\3>8 <cis''\1>8 | <g\3>8 <d\3>8 <b'\1>8 <d'\2 b'\1>4. | <a,\4>8 <e\3>8 <cis'\2>8 <a'\1>8 <g'\1>8 <e'\1>8 | <fis'\1>8 <d'\2>8 <d\3>8 <d\4 fis\3 d'\2 a'\1>4. | \bar "|."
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
