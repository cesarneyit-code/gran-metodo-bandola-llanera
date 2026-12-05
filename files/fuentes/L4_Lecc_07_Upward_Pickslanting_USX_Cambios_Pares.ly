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
      instrumentName = \markup { \bold \normalsize "7" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 2/4
        d16-4\downbow^\markup { \tiny \bold "USX↗" }^\markup { \sans \bold \small "D (4 notas/cuerda)" } cis16-3\upbow b,16-1\downbow a,16\upbow^\markup { \tiny \bold "USX↗" } fis16-3\downbow e16-1\upbow d16\downbow e16-1\upbow^\markup { \tiny \bold "USX↗" } | a16\downbow^\markup { \sans \bold \small "G → A7 (2 notas/cuerda)" } b16-1\upbow^\markup { \tiny \bold "USX↗" } e'16\downbow fis'16-1\upbow g'16-2\downbow e'16\upbow^\markup { \tiny \bold "USX↗" } cis'16-3\downbow a16\upbow^\markup { \tiny \bold "USX↗" } | fis16-3\downbow^\markup { \sans \bold \small "D" } d16\upbow^\markup { \tiny \bold "USX↗" } a16\downbow d'16-4\upbow^\markup { \tiny \bold "USX↗" } fis'16-1\downbow a'16-4\upbow fis'8-1\downbow-> | g'16-2\downbow^\markup { \sans \bold \small "A7" } e'16\upbow^\markup { \tiny \bold "USX↗" } cis'16-3\downbow b16-1\upbow^\markup { \tiny \bold "USX↗" } e16-1\downbow d16\upbow^\markup { \tiny \bold "USX↗" } a,8\downbow^\markup { \tiny \italic "ap." } | \break b,16-1\downbow^\markup { \sans \bold \small "Bm (Pos. II)" } cis16-3\upbow^\markup { \tiny \bold "USX↗" } d16\downbow fis16-3\upbow^\markup { \tiny \bold "USX↗" } b16-1\downbow d'16-4\upbow^\markup { \tiny \bold "USX↗" } fis'8-1\downbow-> | g'16-2\downbow^\markup { \sans \bold \small "Em" } e'16\upbow^\markup { \tiny \bold "USX↗" } b16-1\downbow a16\upbow^\markup { \tiny \bold "USX↗" } e16-1\downbow d16\upbow^\markup { \tiny \bold "USX↗" } b,8-1\downbow^\markup { \tiny \italic "ap." } | a,16\downbow^\markup { \sans \bold \small "A7" } cis16-3\upbow^\markup { \tiny \bold "USX↗" } e16-1\downbow g16-4\upbow^\markup { \tiny \bold "USX↗" } cis'16-3\downbow a16\upbow^\markup { \tiny \bold "USX↗" } e'8\downbow-> | fis'16-1\downbow^\markup { \sans \bold \small "D" } e'16\upbow^\markup { \tiny \bold "USX↗" } d'8-4\downbow <d a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <d\4>16 <cis\4>16 <b,\4>16 <a,\4>16 <fis\3>16 <e\3>16 <d\3>16 <e\3>16 | <a\2>16 <b\2>16 <e'\1>16 <fis'\1>16 <g'\1>16 <e'\1>16 <cis'\2>16 <a\2>16 | <fis\3>16 <d\3>16 <a\2>16 <d'\2>16 <fis'\1>16 <a'\1>16 <fis'\1>8 | <g'\1>16 <e'\1>16 <cis'\2>16 <b\2>16 <e\3>16 <d\3>16 <a,\4>8 | <b,\4>16 <cis\4>16 <d\3>16 <fis\3>16 <b\2>16 <d'\2>16 <fis'\1>8 | <g'\1>16 <e'\1>16 <b\2>16 <a\2>16 <e\3>16 <d\3>16 <b,\4>8 | <a,\4>16 <cis\4>16 <e\3>16 <g\3>16 <cis'\2>16 <a\2>16 <e'\1>8 | <fis'\1>16 <e'\1>16 <d'\2>8 <d\3 a\2 fis'\1>4 | \bar "|."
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
