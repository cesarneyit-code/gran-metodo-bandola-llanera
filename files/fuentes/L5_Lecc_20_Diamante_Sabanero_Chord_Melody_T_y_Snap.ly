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
      instrumentName = \markup { \bold \normalsize "20" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key g \major
        \time 3/4
        <b, d b g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G ([T])" } b'4-4_\markup { \italic \bold "a↑!" } g'4-1_\markup { \italic \bold "a↑" } | <b, dis b fis'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "B7 → Em" } g'8-2\downbow <e a e'>8\upbow-.->^\markup { \tiny \bold "ch" } b,4-1\downbow^\markup { \tiny \italic "ap." } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 → G" } fis'8-1_\markup { \italic \bold "a↑!" } c'8-2_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } <b, d a g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" } | <b, e b gis'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "E7 → Am" } a'4-4_\markup { \italic \bold "a↑!" } <a, e c' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break <c e c' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C → Cm6" } a'4-4_\markup { \italic \bold "c↑>" } <c dis c' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | d8\downbow^\markup { \sans \bold \small "G/D → E7" } a8_\markup { \italic \bold "m↑" } <a g'>8\upbow-.->^\markup { \tiny \bold "ch" } b,8-1\downbow^\markup { \tiny \italic "ap." } gis'4-3_\markup { \italic \bold "a↑!" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am7 → D7" } g'8-2_\markup { \italic \bold "a↑!" } c'8-2_\markup { \italic \bold "m↑" } d8\downbow^\markup { \tiny \italic "ap." } fis'4-1_\markup { \italic \bold "a↑>" } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <b, d b g'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4 d\3 b\2 g'\1>4 <b'\1>4 <g'\1>4 | <b,\4 dis\3 b\2 fis'\1>4 <g'\1>8 <e\3 a\2 e'\1>8 <b,\4>4 | <d\3>8 <fis'\1>8 <c'\2>8 <a'\1>8 <b,\4 d\3 a\2 g'\1>4 | <b,\4 e\3 b\2 gis'\1>4 <a'\1>4 <a,\4 e\3 c'\2 a'\1>4 | <c\4 e\3 c'\2 g'\1>4 <a'\1>4 <c\4 dis\3 c'\2 a'\1>4 | <d\3>8 <a\2>8 <a\2 g'\1>8 <b,\4>8 <gis'\1>4 | <a,\4>8 <g'\1>8 <c'\2>8 <d\3>8 <fis'\1>4 | <g\3>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|."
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
