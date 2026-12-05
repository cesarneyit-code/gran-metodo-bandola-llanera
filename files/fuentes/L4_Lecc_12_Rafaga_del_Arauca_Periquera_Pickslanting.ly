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
      instrumentName = \markup { \bold \normalsize "12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        r8^\markup { \sans \bold \small "D" } fis'8-1\upbow a'8-4\downbow fis'8-1\upbow^\markup { \tiny \bold "USX↗" } d'4-4\downbow^\markup { \tiny \italic "ap." } | cis'8-3\downbow^\markup { \sans \bold \small "A7 → D" } a8\upbow^\markup { \tiny \bold "USX↗" } g'8-2\downbow e'8\upbow fis'4-1\downbow-> | d8\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "D → D7 (I7)" } a8\downbow a'8-4\upbow fis'8-1\downbow c'4-2\downbow^\markup { \tiny \italic "ap." } | g'8-1\downbow^\markup { \sans \bold \small "G" } b'8-4\upbow^\markup { \tiny \bold "USX↗" } d'8-3\downbow g'8-1\upbow b'4-4\downbow-> | \break b,8-1\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "E7 (II7 de Periquera)" } e8-1\downbow gis'8-3\upbow b'8-4\downbow-> gis'4^\markup { \tiny \bold "-1" }\upbow | a'8^\markup { \tiny \bold "-1" }\downbow^\markup { \sans \bold \small "A7" } cis''8-4\upbow b'8-2\downbow a'8-1\upbow^\markup { \tiny \bold "USX↗" } cis'4-2\downbow^\markup { \tiny \italic "ap." } | g'8-2\downbow^\markup { \sans \bold \small "G → A7" } fis'8-1\upbow e'8\downbow^\markup { \tiny \bold "DSX↘" } cis'8-3\upbow b8-1\downbow a8\upbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <fis'\1>8 <a'\1>8 <fis'\1>8 <d'\2>4 | <cis'\2>8 <a\2>8 <g'\1>8 <e'\1>8 <fis'\1>4 | <d\3>8 <a\2>8 <a'\1>8 <fis'\1>8 <c'\2>4 | <g'\1>8 <b'\1>8 <d'\2>8 <g'\1>8 <b'\1>4 | <b,\4>8 <e\3>8 <gis'\1>8 <b'\1>8 <gis'\1>4 | <a'\1>8 <cis''\1>8 <b'\1>8 <a'\1>8 <cis'\2>4 | <g'\1>8 <fis'\1>8 <e'\1>8 <cis'\2>8 <b\2>8 <a\2>8 | <d'\2>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
