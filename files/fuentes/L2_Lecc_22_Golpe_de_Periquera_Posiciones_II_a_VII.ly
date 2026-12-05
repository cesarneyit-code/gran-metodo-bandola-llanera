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
      instrumentName = \markup { \bold \normalsize "22" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } r8^\markup { \column { \sans \bold \small "D" \vspace #0.15 \tiny \italic "(∏)" } } <d' b'>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" }~ <d' b'>8 <e' cis''>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | fis4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 (I7 → IV)" } <c' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <d' c''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G" }\glissando <e' d''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } b'4-1\downbow | a'8-3\downbow^\markup { \sans \bold \small "G" } g'8-1\upbow fis'4^\markup { \tiny \bold "-1" }\downbow d'4-4\downbow^\markup { \tiny \italic "ap." } | \break b,4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 (II7)" } d8\downbow a8\upbow e'4_\markup { \italic \bold "a↑" } | gis'4-4\downbow->^\markup { \sans \bold \small "E7" } fis'8-2\downbow e'8\upbow b4-2\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } g'8-2\downbow(^\markup { \tiny \bold "P.O." } e'8) cis'4-3\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>4\downbow^\markup { \tiny \bold "0°/90°" } <a, d a fis'>4\downbow-.->^\markup { \tiny \bold "ch" } | \break \mark \markup { \box \bold \small "B" } g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Jalao)" } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } g'8-2_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } d'4-4\downbow^\markup { \tiny \italic "ap." } | b,4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "B7 (VI7)" } dis8-1\downbow a8_\markup { \italic \bold "m↑" } fis'4-3_\markup { \italic \bold "a↑" } | \break e4-2\downbow^\markup { \sans \bold \small "E7 (II7)" } d8\downbow b8-2\upbow gis'4-4\downbow-> | \tuplet 3/2 { cis'8-3\downbow^\markup { \sans \bold \small "A7" } b8-1\upbow a8\downbow } cis4-3\downbow a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → A7" } b8-1\downbow cis'8-3\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <d'\2 b'\1>8~ <d'\2 b'\1>8 <e'\2 cis''\1>8 <d'\2 b'\1>4 | <fis\3>4 <c'\2 a'\1>4 <d'\2 c''\1>4 | <d'\2 b'\1>4\glissando <e'\2 d''\1>4 <b'\1>4 | <a'\1>8 <g'\1>8 <fis'\1>4 <d'\2>4 | <b,\4>4 <d\3>8 <a\2>8 <e'\1>4 | <gis'\1>4 <fis'\1>8 <e'\1>8 <b\2>4 | <a,\4>4 <g'\1>8( <e'\1>8) <cis'\2>4 | <d'\2>4 <a,\4 d\3 a\2 fis'\1>4 <a,\4 d\3 a\2 fis'\1>4 | <g\3>8 <g'\1>8 <fis\3>8 <g'\1>8 <e\3>8 <g'\1>8 | <a,\4>8 <g'\1>8 <e\3>8 <g'\1>8 <fis\3>8 <e'\1>8 | <d\3>8 <fis'\1>8 <fis\3>8 <fis'\1>8 <d'\2>4 | <b,\4>4 <dis\3>8 <a\2>8 <fis'\1>4 | <e\3>4 <d\3>8 <b\2>8 <gis'\1>4 | \tuplet 3/2 { <cis'\2>8 <b\2>8 <a\2>8 } <cis\4>4 <a,\4>4 | <d\3>4 <b\2>8 <cis'\2>8 <a,\4>4 | <d\3>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
