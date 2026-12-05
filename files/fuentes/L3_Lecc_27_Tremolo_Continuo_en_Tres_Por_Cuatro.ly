\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "27" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 58
        \key e \minor
        \time 3/4
        b,16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } e16-1\downbow^\markup { \tiny \italic "ap." } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } b16-1\downbow b'16-4_\markup { \italic \bold "c↑" } b'16-4_\markup { \italic \bold "a↑" } b'16-4_\markup { \italic \bold "m↑" } | a,16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } e16-1\downbow^\markup { \tiny \italic "ap." } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } c'16-2\downbow e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } | b,16-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "B7" } fis'16-3_\markup { \italic \bold "c↑" } fis'16-3_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "m↑" } dis16-1\downbow^\markup { \tiny \italic "ap." } g'16-4_\markup { \italic \bold "c↑" } g'16-4_\markup { \italic \bold "a↑" } g'16-4_\markup { \italic \bold "m↑" } b16-2\downbow fis'16-3_\markup { \italic \bold "c↑" } fis'16-3_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "m↑" } | e16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } b,16-1\downbow^\markup { \tiny \italic "ap." } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } e4-1\downbow^\markup { \tiny \italic "ap." } | \break g16-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → D7" } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } d16\downbow^\markup { \tiny \italic "ap." } fis'16-1_\markup { \italic \bold "c↑" } fis'16-1_\markup { \italic \bold "a↑" } fis'16-1_\markup { \italic \bold "m↑" } fis16-3\downbow^\markup { \tiny \italic "ap." } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } | c16-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → Am" } g'16-3_\markup { \italic \bold "c↑" } g'16-3_\markup { \italic \bold "a↑" } g'16-3_\markup { \italic \bold "m↑" } e16-1\downbow^\markup { \tiny \italic "ap." } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } a,16\downbow^\markup { \tiny \italic "ap." } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } | b,16-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "B7" } fis'16-3_\markup { \italic \bold "c↑" } fis'16-3_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "m↑" } dis16-1\downbow^\markup { \tiny \italic "ap." } fis'16-3_\markup { \italic \bold "c↑" } fis'16-3_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "m↑" } b,4-2\downbow^\markup { \tiny \italic "ap." } | e16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } <b, e a e'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4>16 <e'\1>16 <e'\1>16 <e'\1>16 <e\3>16 <g'\1>16 <g'\1>16 <g'\1>16 <b\2>16 <b'\1>16 <b'\1>16 <b'\1>16 | <a,\4>16 <a'\1>16 <a'\1>16 <a'\1>16 <e\3>16 <g'\1>16 <g'\1>16 <g'\1>16 <c'\2>16 <e'\1>16 <e'\1>16 <e'\1>16 | <b,\4>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <dis\3>16 <g'\1>16 <g'\1>16 <g'\1>16 <b\2>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 | <e\3>16 <e'\1>16 <e'\1>16 <e'\1>16 <b,\4>16 <e'\1>16 <e'\1>16 <e'\1>16 <e\3>4 | <g\3>16 <g'\1>16 <g'\1>16 <g'\1>16 <d\3>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <fis\3>16 <a'\1>16 <a'\1>16 <a'\1>16 | <c\4>16 <g'\1>16 <g'\1>16 <g'\1>16 <e\3>16 <e'\1>16 <e'\1>16 <e'\1>16 <a,\4>16 <a'\1>16 <a'\1>16 <a'\1>16 | <b,\4>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <dis\3>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <b,\4>4 | <e\3>16 <e'\1>16 <e'\1>16 <e'\1>16 <b,\4 e\3 a\2 e'\1>2 | \bar "|."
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
