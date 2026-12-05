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
        \tempo 4. = 78
        \key d \major
        \time 6/8
        d8\downbow^\markup { \sans \bold \small "D (6/8)" } a8\downbow fis'8-1\upbow fis8-3\downbow a'8-4\upbow a8\downbow | <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → A7 (3/4 Hemiola)" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } <b g'>4_\markup { \tiny \italic \bold "P+a↑" } | d8\downbow^\markup { \sans \bold \small "D (6/8)" } d'8-4\downbow fis'8-1\upbow fis8-3\downbow a'8-4\upbow d'8-4\downbow | <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "A7 → D (3/4)" } <b g'>4_\markup { \tiny \italic \bold "P+a↑" } <a fis'>4_\markup { \tiny \italic \bold "P+a↑" } | \break d8\downbow^\markup { \sans \bold \small "D7 (6/8)" } c'8-2\downbow fis'8-1\upbow fis8-3\downbow a'8-4\upbow c'8-2\downbow | <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G (3/4 Hemiola)" } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <fis' d''>4_\markup { \tiny \italic \bold "P+a↑" } | cis''8-3\downbow^\markup { \sans \bold \small "A7 (6/8)" } b'8-1\upbow a'8^\markup { \tiny \bold "-1" }\downbow g'8-2\upbow fis'8-1\downbow e'8\upbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Corte)" } d4\downbow^\markup { \tiny \italic "ap." } <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <fis\3>8 <a'\1>8 <a\2>8 | <d'\2 b'\1>4 <cis'\2 a'\1>4 <b\2 g'\1>4 | <d\3>8 <d'\2>8 <fis'\1>8 <fis\3>8 <a'\1>8 <d'\2>8 | <cis'\2 a'\1>4 <b\2 g'\1>4 <a\2 fis'\1>4 | <d\3>8 <c'\2>8 <fis'\1>8 <fis\3>8 <a'\1>8 <c'\2>8 | <d'\2 b'\1>4 <e'\2 cis''\1>4 <fis'\2 d''\1>4 | <cis''\1>8 <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 | <d'\2>4 <d\3>4 <d\4 fis\3 d'\2 a'\1>4 | \bar "|."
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
