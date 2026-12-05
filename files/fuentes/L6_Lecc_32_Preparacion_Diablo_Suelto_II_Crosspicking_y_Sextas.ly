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
      instrumentName = \markup { \bold \normalsize "32" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key g \major
        \time 3/4
        b,8-1\downbow^\markup { \sans \bold \small "Em" } e8-1\downbow b8-1\upbow g'8-2\downbow-> e'8\upbow b8-1\downbow | <b fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Bm → E7" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } | a,8\downbow^\markup { \sans \bold \small "Am" } e8-1\downbow c'8-2\upbow a'8-4\downbow-> g'8-2\upbow e'8\downbow | \tuplet 3/2 { a'8-4\downbow^\markup { \sans \bold \small "D7" } g'8-2\upbow fis'8-1\downbow } c'4-2\downbow d4\downbow^\markup { \tiny \italic "ap." } | \break <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → E7" }\glissando <g' e''>4_\markup { \tiny \italic \bold "P+a↑" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } | <c' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Am → D7" } g'8-2\downbow fis'8-1\upbow <a fis'>4_\markup { \tiny \italic \bold "P+a↑" } | g'8-2\downbow^\markup { \sans \bold \small "G → C → D7" } b'8-4\upbow c''8-4\downbow a'8-1\upbow fis'4-1\downbow-> | g'4-2\downbow->^\markup { \sans \bold \small "G" } <b, d b g'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4>8 <e\3>8 <b\2>8 <g'\1>8 <e'\1>8 <b\2>8 | <b\2 fis'\1>4 <d'\2 b'\1>4 <b\2 gis'\1>4 | <a,\4>8 <e\3>8 <c'\2>8 <a'\1>8 <g'\1>8 <e'\1>8 | \tuplet 3/2 { <a'\1>8 <g'\1>8 <fis'\1>8 } <c'\2>4 <d\3>4 | <d'\2 b'\1>4\glissando <g'\2 e''\1>4 <b\2 gis'\1>4 | <c'\2 a'\1>4 <g'\1>8 <fis'\1>8 <a\2 fis'\1>4 | <g'\1>8 <b'\1>8 <c''\1>8 <a'\1>8 <fis'\1>4 | <g'\1>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|."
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
