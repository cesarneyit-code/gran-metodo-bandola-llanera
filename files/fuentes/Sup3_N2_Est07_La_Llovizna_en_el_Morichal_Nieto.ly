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
      instrumentName = \markup { \bold \normalsize "Est. VII" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 86
        \key g \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } \tuplet 3/2 { g'16-2\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "G" } a'16-4 g'16)-2 } fis'8-1\upbow e'4\downbow d'4-4\downbow | <c' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "C" }\glissando <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } g'4-1\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } \tuplet 3/2 { c'8-2\downbow b8-1\upbow a8\downbow } fis4-3\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } a8\downbow g'8-2_\markup { \italic \bold "c↑" } d'4-4\downbow^\markup { \tiny \italic "ap." } | \break g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G7 (I7 → IV)" } f'8-1\downbow g'8-3\upbow a'4-4\downbow-> | <d' c''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "C (Pos. V)" } <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } g'4-1\downbow | c'4-2\downbow^\markup { \sans \bold \small "Am → D7" } b8-1\downbow a8\upbow fis4-3\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <g d' b'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \break \mark \markup { \box \bold \small "B" } e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em (Pos. V)" } b'4-4\downbow a'8-3\downbow(^\markup { \tiny \bold "P.O." } g'8)-1 | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (CII)" } <fis d' fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } a'4-4\downbow | c4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } \tuplet 3/2 { g'16-2\downbow(^\markup { \tiny \bold "Mord." } a'16-4 g'16)-2 } e'8\upbow c'4-3\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } c'8-2\downbow b8-1\upbow fis4-3\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Jalao)" } g'8-2_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → D7" } g'8-3_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "a↑" } d4\downbow^\markup { \tiny \italic "ap." } | \tuplet 3/2 { d'8-4\downbow^\markup { \sans \bold \small "G → D7" } c'8-2\upbow b8-1\downbow } a4\downbow fis4-3\downbow^\markup { \tiny \italic "ap." } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <d g d' b'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        \tuplet 3/2 { <g'\1>16( <a'\1>16 <g'\1>16) } <fis'\1>8 <e'\1>4 <d'\2>4 | <c'\2 a'\1>4\glissando <d'\2 b'\1>4 <g'\1>4 | <d\3>4 \tuplet 3/2 { <c'\2>8 <b\2>8 <a\2>8 } <fis\3>4 | <g\3>4 <a\2>8 <g'\1>8 <d'\2>4 | <g\3>4 <f'\1>8 <g'\1>8 <a'\1>4 | <d'\2 c''\1>4 <d'\2 b'\1>4 <g'\1>4 | <c'\2>4 <b\2>8 <a\2>8 <fis\3>4 | <g\3>4 <g\3 d'\2 b'\1>2 | <e\3>4 <b'\1>4 <a'\1>8( <g'\1>8) | <b,\4>4 <fis\3 d'\2 fis'\1>4 <a'\1>4 | <c\4>4 \tuplet 3/2 { <g'\1>16( <a'\1>16 <g'\1>16) } <e'\1>8 <c'\2>4 | <d\3>4 <c'\2>8 <b\2>8 <fis\3>4 | <b,\4>8 <g'\1>8 <d\3>8 <g'\1>8 <fis\3>8 <fis'\1>8 | <c\4>8 <g'\1>8 <e\3>8 <e'\1>8 <d\3>4 | \tuplet 3/2 { <d'\2>8 <c'\2>8 <b\2>8 } <a\2>4 <fis\3>4 | <g\3>4 <d\4 g\3 d'\2 b'\1>2 | \bar "|."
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
