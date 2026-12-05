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
      instrumentName = \markup { \bold \normalsize "8" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key g \major
        \time 2/4
        g16-4\downbow^\markup { \sans \bold \small "G" } fis16-3\upbow^\markup { \tiny \bold "USX↗" } a16\downbow b16-1\upbow^\markup { \tiny \bold "USX↗" } e'16\downbow g'16-2\upbow fis'16-1\downbow e'16\upbow^\markup { \tiny \bold "USX↗" } | c'16-2\downbow^\markup { \sans \bold \small "C" } a16\upbow^\markup { \tiny \bold "USX↗" } e'16\downbow g'16-2\upbow a'16-4\downbow g'16-2\upbow^\markup { \tiny \bold "USX↗" } c'8-2\downbow | fis16-1\downbow^\markup { \sans \bold \small "D7 (→ Pos. V)" } a16-4\upbow^\markup { \tiny \bold "USX↗" } d'16-1\downbow e'16-3\upbow^\markup { \tiny \bold "USX↗" } a'16-1\downbow c''16-4\upbow b'8-3\downbow-> | d''16-4\downbow^\markup { \sans \bold \small "G" } b'16-1\upbow^\markup { \tiny \bold "USX↗" } g'16-4\downbow e'16-1\upbow^\markup { \tiny \bold "USX↗" } b8-3\downbow^\markup { \tiny \italic "ap." } g8-1\downbow | \break b,16-1\downbow^\markup { \sans \bold \small "Em" } d16-4\upbow^\markup { \tiny \bold "USX↗" } e16-1\downbow fis16-3\upbow^\markup { \tiny \bold "USX↗" } b16-1\downbow d'16-4\upbow^\markup { \tiny \bold "USX↗" } g'8-2\downbow-> | a'16-4\downbow^\markup { \sans \bold \small "Am → D7" } fis'16-1\upbow^\markup { \tiny \bold "USX↗" } c'16-2\downbow a16\upbow^\markup { \tiny \bold "USX↗" } fis16-3\downbow d16\upbow^\markup { \tiny \bold "USX↗" } a,8\downbow^\markup { \tiny \italic "ap." } | g16-4\downbow^\markup { \sans \bold \small "G → C → D7" } e16-1\upbow^\markup { \tiny \bold "USX↗" } c'16-2\downbow a16\upbow^\markup { \tiny \bold "USX↗" } fis'16-1\downbow a'16-4\upbow fis'8-1\downbow-> | g'8-2\downbow^\markup { \tiny \bold "DSX↘" }^\markup { \sans \bold \small "G" } a8\upbow <b, d b g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <g\3>16 <fis\3>16 <a\2>16 <b\2>16 <e'\1>16 <g'\1>16 <fis'\1>16 <e'\1>16 | <c'\2>16 <a\2>16 <e'\1>16 <g'\1>16 <a'\1>16 <g'\1>16 <c'\2>8 | <fis\3>16 <a\3>16 <d'\2>16 <e'\2>16 <a'\1>16 <c''\1>16 <b'\1>8 | <d''\1>16 <b'\1>16 <g'\2>16 <e'\2>16 <b\3>8 <g\3>8 | <b,\4>16 <d\4>16 <e\3>16 <fis\3>16 <b\2>16 <d'\2>16 <g'\1>8 | <a'\1>16 <fis'\1>16 <c'\2>16 <a\2>16 <fis\3>16 <d\3>16 <a,\4>8 | <g\3>16 <e\3>16 <c'\2>16 <a\2>16 <fis'\1>16 <a'\1>16 <fis'\1>8 | <g'\1>8 <a\2>8 <b,\4 d\3 b\2 g'\1>4 | \bar "|."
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
