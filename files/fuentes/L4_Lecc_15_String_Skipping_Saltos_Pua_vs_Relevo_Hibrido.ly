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
      instrumentName = \markup { \bold \normalsize "15" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 74
        \key g \major
        \time 6/8
        b,8-1\downbow^\markup { \sans \bold \small "G (Púa DBX)" } a8\upbow d8\downbow g'8-2\upbow g8-4\downbow fis'8-1\upbow | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C (Relevo Híbrido)" } c'8-3_\markup { \italic \bold "a↑" } e8-1\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑>" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-4_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \sans \bold \small "D7 (Púa DBX)" } c'8-2\upbow d8\downbow fis'8-1\upbow fis8-3\downbow a'8-4\upbow-> | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "m↑" } g4.-4\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em (Relevo)" } e'8_\markup { \italic \bold "c↑>" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑>" } b8-1_\markup { \italic \bold "m↑" } b'8-4_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \sans \bold \small "Am → D7" } c'8-2\upbow e8-1\downbow e'8\upbow d8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "c↑>" } | b,8-1\downbow^\markup { \sans \bold \small "G → D7" } g'8-2_\markup { \italic \bold "c↑>" } d8\downbow fis'8-1_\markup { \italic \bold "c↑>" } fis8-3\downbow e'8_\markup { \italic \bold "c↑" } | g8-4\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } <b, d b g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <a\2>8 <d\3>8 <g'\1>8 <g\3>8 <fis'\1>8 | <c\4>8 <c'\2>8 <e\3>8 <e'\1>8 <e\3>8 <g'\1>8 | <a,\4>8 <c'\2>8 <d\3>8 <fis'\1>8 <fis\3>8 <a'\1>8 | <g\3>8 <g'\1>8 <a\2>8 <g\3>4. | <b,\4>8 <e'\1>8 <e\3>8 <g'\1>8 <b\2>8 <b'\1>8 | <a,\4>8 <c'\2>8 <e\3>8 <e'\1>8 <d\3>8 <fis'\1>8 | <b,\4>8 <g'\1>8 <d\3>8 <fis'\1>8 <fis\3>8 <e'\1>8 | <g\3>8 <a\2>8 <g'\1>8 <b,\4 d\3 b\2 g'\1>4. | \bar "|."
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
