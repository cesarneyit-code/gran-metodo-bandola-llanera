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
      instrumentName = \markup { \bold \normalsize "21" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 76
        \key d \major
        \time 6/8
        d8\downbow^\markup { \sans \bold \small "D (Célula 4+4+4)" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } d8\downbow a8_\markup { \italic \bold "m↑" } | fis'8-1_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "D → G" } a'8-4_\markup { \italic \bold "c↑>" } g8-4\downbow a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "a↑" } b'8-4_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑>" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "m↑" } | fis'8-1\downbow->^\markup { \sans \bold \small "D" } e'8\upbow d'8-4\downbow d4.\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow^\markup { \sans \bold \small "Bm → Em (4+4+4)" } fis8-3_\markup { \italic \bold "m↑" } b8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } b,8-1\downbow e8-1_\markup { \italic \bold "m↑" } | a8_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Em → A7" } g'8-2_\markup { \italic \bold "c↑>" } a,8\downbow e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } | <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → G → A7 (Hemiola)" } <b g'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' e'>4_\markup { \tiny \italic \bold "P+a↑" } | d'8-4\downbow^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <a'\1>8 <d\3>8 <a\2>8 | <fis'\1>8 <a'\1>8 <g\3>8 <a\2>8 <g'\1>8 <b'\1>8 | <a,\4>8 <cis'\2>8 <e'\1>8 <g'\1>8 <a,\4>8 <cis'\2>8 | <fis'\1>8 <e'\1>8 <d'\2>8 <d\3>4. | <b,\4>8 <fis\3>8 <b\2>8 <a'\1>8 <b,\4>8 <e\3>8 | <a\2>8 <g'\1>8 <a,\4>8 <e\3>8 <cis'\2>8 <a'\1>8 | <d'\2 b'\1>4 <b\2 g'\1>4 <cis'\2 e'\1>4 | <d'\2>8 <fis'\1>8 <a'\1>8 <d\4 fis\3 d'\2 a'\1>4. | \bar "|."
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
