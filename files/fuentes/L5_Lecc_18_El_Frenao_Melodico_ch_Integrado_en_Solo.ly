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
      instrumentName = \markup { \bold \normalsize "18" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        d8\downbow^\markup { \sans \bold \small "D (Por Corrío ch)" } a8\upbow <fis d' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } a'8-4\downbow-> fis'8-1\upbow <d' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } | g8-4\downbow^\markup { \sans \bold \small "G" } a8\upbow <g a g'>8\upbow-.->^\markup { \tiny \bold "ch" } b'8-4\downbow-> g'8-1\upbow <d' g'>8\upbow-.->^\markup { \tiny \bold "ch" } | a,8\downbow^\markup { \sans \bold \small "A7" } cis'8-3\upbow <e cis' e'>8\upbow-.->^\markup { \tiny \bold "ch" } g'8-2\downbow-> e'8\upbow <e cis'>8\upbow-.->^\markup { \tiny \bold "ch" } | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <fis d' a'>8\upbow-.->^\markup { \tiny \bold "ch" } d4.\downbow^\markup { \tiny \italic "ap." } | \break fis8-3\downbow^\markup { \sans \bold \small "D7 → G" } c'8-2\upbow <fis c' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } g8-4\downbow^\markup { \tiny \italic "ap." } g'4-2_\markup { \italic \bold "c↑>" } | b,8-1\downbow^\markup { \sans \bold \small "E7 → A7" } b8-1\upbow <e b gis'>8\upbow-.->^\markup { \tiny \bold "ch" } a,8\downbow^\markup { \tiny \italic "ap." } g'4-2_\markup { \italic \bold "c↑>" } | fis'8-1\downbow^\markup { \sans \bold \small "D → G → A7" } <d' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } g'8-2\downbow <a g'>8\upbow-.->^\markup { \tiny \bold "ch" } cis'4-3\downbow^\markup { \tiny \italic "ap." } | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <a\2>8 <fis\3 d'\2 fis'\1>8 <a'\1>8 <fis'\1>8 <d'\2 fis'\1>8 | <g\3>8 <a\2>8 <g\3 a\2 g'\1>8 <b'\1>8 <g'\1>8 <d'\2 g'\1>8 | <a,\4>8 <cis'\2>8 <e\3 cis'\2 e'\1>8 <g'\1>8 <e'\1>8 <e\3 cis'\2>8 | <d'\2>4 <fis\3 d'\2 a'\1>8 <d\3>4. | <fis\3>8 <c'\2>8 <fis\3 c'\2 fis'\1>8 <g\3>8 <g'\1>4 | <b,\4>8 <b\2>8 <e\3 b\2 gis'\1>8 <a,\4>8 <g'\1>4 | <fis'\1>8 <d'\2 fis'\1>8 <g'\1>8 <a\2 g'\1>8 <cis'\2>4 | <d'\2>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
