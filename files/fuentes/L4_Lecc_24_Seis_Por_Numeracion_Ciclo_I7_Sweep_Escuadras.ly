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
      instrumentName = \markup { \bold \normalsize "24" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \major
        \time 3/4
        r8^\markup { \sans \bold \small "D (I)" } a'8-1_\markup { \italic \bold "c↑>" } cis''8-4\downbow a'8-1\upbow d'4-1\downbow^\markup { \tiny \italic "ap." } | d8-3\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "D7 (I7)" } fis8-2\downbow c'8-1_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | <g d' b'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "G (IV)" } d''4-4_\markup { \italic \bold "c↑>" } b'4-2_\markup { \italic \bold "a↑" } | cis''8-4\downbow^\markup { \sans \bold \small "A7 (V7)" } b'8-2\upbow a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow cis'4-2\downbow^\markup { \tiny \italic "ap." } | \break d8\downbow^\markup { \sans \bold \small "D" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } d'4-4\downbow^\markup { \tiny \italic "ap." } | fis8-3\downbow^\markup { \sans \bold \small "D7/F#" } c'8-2_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } c''4-4_\markup { \italic \bold "c↑>" } a'8-1_\markup { \italic \bold "a↑" } | b'8-3\downbow^\markup { \sans \bold \small "G → A7" } a'8-1\upbow g'8^\markup { \tiny \bold "-1" }\downbow e'8\upbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <a'\1>8 <cis''\1>8 <a'\1>8 <d'\2>4 | <d\4>8 <fis\3>8 <c'\2>8 <a'\1>8 <fis'\1>4 | <g\3 d'\2 b'\1>4 <d''\1>4 <b'\1>4 | <cis''\1>8 <b'\1>8 <a'\1>8 <g'\1>8 <cis'\2>4 | <d\3>8 <d'\2>8 <fis'\1>8 <a'\1>8 <d'\2>4 | <fis\3>8 <c'\2>8 <fis'\1>8 <c''\1>4 <a'\1>8 | <b'\1>8 <a'\1>8 <g'\1>8 <e'\1>8 <cis'\2>4 | <d'\2>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
