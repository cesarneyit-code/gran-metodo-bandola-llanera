\version "2.24.4"
#(set-global-staff-size 15.0)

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
      instrumentName = \markup { \bold \normalsize "24 (I)" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key g \major
        \time 3/4
        g'4-2_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G (3:2 + Arm. 8va)" } b'4-4_\markup { \italic \bold "c↑>" } <g''\harmonic>4-2^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } | b'8-4\downbow^\markup { \sans \bold \small "Em7" } a'8-2\upbow g'8-1\downbow e'8\upbow <d''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } | r8^\markup { \sans \bold \small "Am7" } c'8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "m↑!" } g'4-2_\markup { \italic \bold "a↑" } | fis'8-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "D7" } g'16-2 fis'16)-1 e'4\downbow c'4-2\downbow^\markup { \tiny \italic "ap." } | \break a8_\markup { \italic \bold "m↑" }^\markup { \sans \bold \small "G → G7" } g'8-2_\markup { \italic \bold "c↑>" } b8-2_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑>" } g'4-2_\markup { \italic \bold "c↑>" } | b'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "C" } <g''\harmonic>4-1_\markup { \tiny \italic "m+a↑" } e'4_\markup { \italic \bold "a↑" } | a'8-4\downbow^\markup { \sans \bold \small "A7 (II7)" } g'8-2\upbow e'8\downbow cis'8-3\upbow g'4-2_\markup { \italic \bold "m↑!" } | \tuplet 3/2 { a'8-4\downbow^\markup { \sans \bold \small "D7" } g'8-2\upbow fis'8-1\downbow } c'4-2\downbow a4\downbow^\markup { \tiny \italic "ap." } | \break d'8-1\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "G (Campanella)" } e'8_\markup { \italic \bold "c↑" } e'8-3\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } b'4-3_\markup { \italic \bold "c↑>" } | c''8-4\downbow^\markup { \sans \bold \small "C → Am7" } b'8-3\upbow a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow a'4-4_\markup { \italic \bold "c↑>" } | g'8-2\downbow^\markup { \sans \bold \small "G/D → D7" } fis'8-1\upbow e'8\downbow c'8-2\upbow fis'4-1\downbow-> | g'4-2\downbow->^\markup { \sans \bold \small "G" } <e''\harmonic>2^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <g'\1>4 <b'\1>4 <g'\harmonic\1>4^\markup { \tiny "[15]" } | <b'\1>8 <a'\1>8 <g'\1>8 <e'\1>8 <d'\harmonic\2>4^\markup { \tiny "[17]" } | s8 <c'\2>8 <e'\1>8 <a'\1>8 <g'\1>4 | <fis'\1>8( <g'\1>16 <fis'\1>16) <e'\1>4 <c'\2>4 | <a\2>8 <g'\1>8 <b\2>8 <f'\1>8 <g'\1>4 | <b'\1>4 <g'\harmonic\1>4^\markup { \tiny "[15]" } <e'\1>4 | <a'\1>8 <g'\1>8 <e'\1>8 <cis'\2>8 <g'\1>4 | \tuplet 3/2 { <a'\1>8 <g'\1>8 <fis'\1>8 } <c'\2>4 <a\2>4 | <d'\2>8 <e'\1>8 <e'\2>8 <e'\1>8 <b'\1>4 | <c''\1>8 <b'\1>8 <a'\1>8 <g'\1>8 <a'\1>4 | <g'\1>8 <fis'\1>8 <e'\1>8 <c'\2>8 <fis'\1>4 | <g'\1>4 <e''\harmonic\1>2 | \bar "|."
      }
    >>
    
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bdla. II" }
      shortInstrumentName = \markup { \tiny "B.II" }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
        fontSize = #-1.5
        \override StaffSymbol.staff-space = #(magstep -1.5)
      } {
        \clef "treble_8"
        \key g \major
        \time 3/4
        b,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } d4\downbow^\markup { \tiny \italic "ap." } g4-4\downbow^\markup { \tiny \italic "ap." } | b,4-1\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | a,4\downbow <e c'>8\upbow-.->^\markup { \tiny \bold "ch" } e8-1\downbow c4-2\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | g4-4\downbow^\markup { \tiny \italic "ap." } f4-2\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } | c4-2\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } g4-4\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | b,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } d4\downbow^\markup { \tiny \italic "ap." } g4-4\downbow^\markup { \tiny \italic "ap." } | c4-2\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow <fis c'>8\upbow-.->^\markup { \tiny \bold "ch" } d8\downbow a,4\downbow^\markup { \tiny \italic "ap." } | g4-4\downbow^\markup { \tiny \italic "ap." } <b, d b>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } |
        \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        fontSize = #-1.5
        \override StaffSymbol.staff-space = #(magstep -1.5)
      } {
        \time 3/4
        <b,\4>4 <d\3>4 <g\3>4 | <b,\4>4 <e\3>4 <d\3>4 | <a,\4>4 <e\3 c'\2>8 <e\3>8 <c\4>4 | <d\3>4 <fis\3>4 <a,\4>4 | <g\3>4 <f\3>4 <b,\4>4 | <c\4>4 <e\3>4 <g\3>4 | <a,\4>4 <cis\4>4 <e\3>4 | <d\3>4 <b,\4>4 <fis\3>4 | <b,\4>4 <d\3>4 <g\3>4 | <c\4>4 <e\3>4 <a,\4>4 | <d\3>4 <fis\3 c'\2>8 <d\3>8 <a,\4>4 | <g\3>4 <b,\4 d\3 b\2>2 |
        \bar "|."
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
