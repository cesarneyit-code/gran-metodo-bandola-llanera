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
      instrumentName = \markup { \bold \normalsize "10" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 72
        \key d \major
        \time 6/8
        d8\downbow^\markup { \sans \bold \small "D (DSX → USX)" } e8-1\upbow fis8-3\downbow^\markup { \tiny \bold "DSX↘" } a8\upbow^\markup { \tiny \bold "USX↗" } fis'8-1\downbow a'8-4\upbow | b'8-4\downbow->^\markup { \sans \bold \small "G" } a'8-2\upbow g'8-1\downbow^\markup { \tiny \bold "DSX↘" } d'8-3\upbow b8-1\downbow a8\upbow^\markup { \tiny \bold "USX↗" } | e8-1\downbow^\markup { \sans \bold \small "A7" } g8-4\upbow^\markup { \tiny \bold "USX↗" } cis'8-3\downbow a8\upbow^\markup { \tiny \bold "USX↗" } g'8-2\downbow e'8\upbow | fis'8-1\downbow->^\markup { \sans \bold \small "D" } d'8-4\upbow fis8-3\downbow^\markup { \tiny \italic "ap." } d4.\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow^\markup { \sans \bold \small "Bm → E7" } cis8-3\upbow^\markup { \tiny \bold "USX↗" } fis8-3\downbow e8-1\upbow gis8-4\downbow^\markup { \tiny \bold "DSX↘" } d'8-2\upbow | cis'8-1\downbow^\markup { \sans \bold \small "A7" } e'8-4\upbow^\markup { \tiny \bold "USX↗" } a'8-1\downbow cis''8-4\upbow b'8-2\downbow a'8-1\upbow^\markup { \tiny \bold "USX↗" } | d'8-3\downbow^\markup { \tiny \bold "DSX↘" }^\markup { \sans \bold \small "D → G → A7" } fis'8-1\upbow g'8-2\downbow e'8\upbow^\markup { \tiny \bold "USX↗" } cis'8-3\downbow a8\upbow | d'8-4\downbow^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } <d a fis'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <e\3>8 <fis\3>8 <a\2>8 <fis'\1>8 <a'\1>8 | <b'\1>8 <a'\1>8 <g'\1>8 <d'\2>8 <b\2>8 <a\2>8 | <e\3>8 <g\3>8 <cis'\2>8 <a\2>8 <g'\1>8 <e'\1>8 | <fis'\1>8 <d'\2>8 <fis\3>8 <d\3>4. | <b,\4>8 <cis\4>8 <fis\3>8 <e\3>8 <gis\3>8 <d'\2>8 | <cis'\2>8 <e'\2>8 <a'\1>8 <cis''\1>8 <b'\1>8 <a'\1>8 | <d'\2>8 <fis'\1>8 <g'\1>8 <e'\1>8 <cis'\2>8 <a\2>8 | <d'\2>8 <fis'\1>8 <a'\1>8 <d\3 a\2 fis'\1>4. | \bar "|."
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
