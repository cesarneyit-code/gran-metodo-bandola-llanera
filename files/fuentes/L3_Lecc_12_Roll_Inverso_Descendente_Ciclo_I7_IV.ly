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
      instrumentName = \markup { \bold \normalsize "12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 72
        \key g \major
        \time 6/8
        b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "c↑>" } b8-1_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } b8-1_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G7 (I7)" } f'8-1_\markup { \italic \bold "c↑>" } b8-2_\markup { \italic \bold "a↑" } f8-3_\markup { \italic \bold "m↑" } b8-2_\markup { \italic \bold "a↑" } g'8-4_\markup { \italic \bold "c↑" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C (IV)" } e'8_\markup { \italic \bold "c↑>" } c'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } c'8-3_\markup { \italic \bold "a↑" } g'8-4_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am7 → D7" } a'8-4_\markup { \italic \bold "c↑>" } c'8-2_\markup { \italic \bold "a↑" } d8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "c↑>" } c'8-2_\markup { \italic \bold "a↑" } | \break g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → Bm" } g'8-2_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "a↑" } b,8-1\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "c↑>" } b8-1_\markup { \italic \bold "a↑" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } e'8_\markup { \italic \bold "c↑>" } b8-2_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑>" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → D7" } e'8_\markup { \italic \bold "c↑>" } c'8-3_\markup { \italic \bold "a↑" } d8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "a↑" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "a↑" } <b, d b g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <g'\1>8 <b\2>8 <d\3>8 <b\2>8 <g'\1>8 | <b,\4>8 <f'\1>8 <b\2>8 <f\3>8 <b\2>8 <g'\1>8 | <c\4>8 <e'\1>8 <c'\2>8 <e\3>8 <c'\2>8 <g'\1>8 | <a,\4>8 <a'\1>8 <c'\2>8 <d\3>8 <fis'\1>8 <c'\2>8 | <g\3>8 <g'\1>8 <a\2>8 <b,\4>8 <fis'\1>8 <b\2>8 | <b,\4>8 <e'\1>8 <b\2>8 <e\3>8 <a\2>8 <g'\1>8 | <c\4>8 <e'\1>8 <c'\2>8 <d\3>8 <fis'\1>8 <a\2>8 | <b,\4>8 <g'\1>8 <a\2>8 <b,\4 d\3 b\2 g'\1>4. | \bar "|."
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
