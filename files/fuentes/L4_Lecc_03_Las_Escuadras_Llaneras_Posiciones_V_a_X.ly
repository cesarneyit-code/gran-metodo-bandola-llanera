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
      instrumentName = \markup { \bold \normalsize "3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 82
        \key d \major
        \time 6/8
        a8-1\downbow^\markup { \sans \bold \small "D (Escuadra VII)" } fis'8-3_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } fis'8-3_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } fis'8-3_\markup { \italic \bold "m↑" } | b8-2\downbow^\markup { \sans \bold \small "G (Escuadra VII)" } g'8-3_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } g'8-3_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } g'8-3_\markup { \italic \bold "m↑" } | g8-2\downbow^\markup { \sans \bold \small "A7 (Escuadra V)" } cis'8-1_\markup { \italic \bold "m↑" } a'8-3_\markup { \italic \bold "c↑>" } cis'8-1_\markup { \italic \bold "m↑" } cis''8-4_\markup { \italic \bold "c↑>" } a'8-1_\markup { \italic \bold "a↑" } | fis8-1\downbow^\markup { \sans \bold \small "D" } d'8-2_\markup { \italic \bold "m↑" } a'8-2_\markup { \italic \bold "c↑>" } <fis d' a'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \break a8-1\downbow^\markup { \sans \bold \small "D7 (Escuadra VII)" } fis'8-3_\markup { \italic \bold "m↑" } c''8-2_\markup { \italic \bold "c↑>" } fis'8-3_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } c''8-2_\markup { \italic \bold "a↑" } | g8-1\downbow^\markup { \sans \bold \small "G" } d'8-1_\markup { \italic \bold "m↑" } b'8-3_\markup { \italic \bold "c↑>" } d'8-1_\markup { \italic \bold "m↑" } b'8-3_\markup { \italic \bold "c↑>" } d'8-1_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } e'8-3_\markup { \italic \bold "m↑" } cis''8-4_\markup { \italic \bold "c↑>" } b'8-2\downbow a'8-1\upbow cis'8^\markup { \tiny \bold "-1" }\downbow | d'8-2\downbow^\markup { \sans \bold \small "D" } a'8-2_\markup { \italic \bold "a↑" } d''8-4_\markup { \italic \bold "c↑>" } <a fis' d''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a\3>8 <fis'\2>8 <d''\1>8 <fis'\2>8 <d''\1>8 <fis'\2>8 | <b\3>8 <g'\2>8 <d''\1>8 <g'\2>8 <d''\1>8 <g'\2>8 | <g\3>8 <cis'\2>8 <a'\1>8 <cis'\2>8 <cis''\1>8 <a'\1>8 | <fis\3>8 <d'\2>8 <a'\1>8 <fis\3 d'\2 a'\1>4. | <a\3>8 <fis'\2>8 <c''\1>8 <fis'\2>8 <d''\1>8 <c''\1>8 | <g\3>8 <d'\2>8 <b'\1>8 <d'\2>8 <b'\1>8 <d'\2>8 | <a,\4>8 <e'\2>8 <cis''\1>8 <b'\1>8 <a'\1>8 <cis'\2>8 | <d'\2>8 <a'\1>8 <d''\1>8 <a\3 fis'\2 d''\1>4. | \bar "|."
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
