\version "2.24.4"
#(set-global-staff-size 17.6)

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
      instrumentName = \markup { \bold \normalsize "30" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 64
        \key g \major
        \time 6/8
        <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G (Llamado de Gavilán)" } <d' b'>8_\markup { \tiny \italic \bold "P+a↑" } <c' a'>4_\markup { \tiny \italic \bold "P+a↑" } <b g'>8_\markup { \tiny \italic \bold "P+a↑" } | g8-4\downbow->^\markup { \sans \bold \small "G" } a8\upbow g'8-2\downbow b'4.-4\downbow-> | <d' c''>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "C" } <c' a'>8_\markup { \tiny \italic \bold "P+a↑" } g'8-1\downbow e'8\upbow c'8-2\downbow | d8\downbow->^\markup { \sans \bold \small "D7" } fis8-3\upbow a8\downbow c'4.-2\downbow^\markup { \tiny \italic "ap." } | \break g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Segundeo)" } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } e'8_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } c'8-3\downbow e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } fis'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } c'8-2\downbow a8\upbow | g4.-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <d g d' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d'\2 b'\1>4 <d'\2 b'\1>8 <c'\2 a'\1>4 <b\2 g'\1>8 | <g\3>8 <a\2>8 <g'\1>8 <b'\1>4. | <d'\2 c''\1>4 <c'\2 a'\1>8 <g'\1>8 <e'\1>8 <c'\2>8 | <d\3>8 <fis\3>8 <a\2>8 <c'\2>4. | <g\3>8 <g'\1>8 <fis\3>8 <g'\1>8 <e\3>8 <g'\1>8 | <c\4>8 <e'\1>8 <e\3>8 <e'\1>8 <c'\2>8 <e'\1>8 | <d\3>8 <fis'\1>8 <fis\3>8 <fis'\1>8 <c'\2>8 <a\2>8 | <g\3>4. <d\4 g\3 d'\2 b'\1>4. | \bar "|."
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
