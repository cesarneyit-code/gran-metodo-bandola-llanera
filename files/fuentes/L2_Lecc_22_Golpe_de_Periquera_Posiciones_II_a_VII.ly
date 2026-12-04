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
      instrumentName = \markup { \bold \normalsize "22" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 96
        \key d \major
        \time 3/4
        r8^\markup { \tiny \italic "(∏)" }^\markup { \sans \bold \small "D" } <d' b'>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" }~ <d' b'>8 <e' cis''>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G" }\glissando <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } g4-1\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } g'8-2\downbow(^\markup { \tiny \bold "P.O." } e'8) cis'4-3\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d d a fis'>4\downbow^\markup { \tiny \bold "0°/90°" } <d d a fis'>4\downbow-.->^\markup { \tiny \bold "ch" } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Jalao)" } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } d'4-4\downbow^\markup { \tiny \italic "ap." } | \tuplet 3/2 { cis'8-3\downbow^\markup { \sans \bold \small "A7" } b8-1\upbow a8\downbow } cis4-3\downbow a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <d'\2 b'\1>8~ <d'\2 b'\1>8 <e'\2 cis''\1>8 <d'\2 b'\1>4 | <b\2 g'\1>4\glissando <d'\2 b'\1>4 <g\3>4 | <a,\4>4 <g'\1>8( <e'\1>8) <cis'\2>4 | <d'\2>4 <d\4 d\3 a\2 fis'\1>4 <d\4 d\3 a\2 fis'\1>4 | <g\3>8 <g'\1>8 <fis\3>8 <g'\1>8 <e\3>8 <g'\1>8 | <d\3>8 <fis'\1>8 <fis\3>8 <fis'\1>8 <d'\2>4 | \tuplet 3/2 { <cis'\2>8 <b\2>8 <a\2>8 } <cis\4>4 <a,\4>4 | <d\3>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
