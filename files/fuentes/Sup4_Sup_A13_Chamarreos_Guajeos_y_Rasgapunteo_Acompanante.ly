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
      instrumentName = \markup { \bold \normalsize "A.13" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 80
        \key d \major
        \time 6/8
        <d fis d' a'>8\downbow^\markup { \tiny \bold "0°/90°" }^\markup { \sans \bold \small "D (Chamarreo)" } <fis d' a'>8\upbow <fis d' a'>8\upbow-.->^\markup { \tiny \bold "ch" } d8\downbow <d' a'>8_\markup { \tiny \italic \bold "P+a↑" } <fis d'>8\upbow-.->^\markup { \tiny \bold "ch" } | <d g d' b'>8\downbow^\markup { \tiny \bold "0°/90°" }^\markup { \sans \bold \small "G" } <g d' b'>8\upbow <g d' b'>8\upbow-.->^\markup { \tiny \bold "ch" } g8-1\downbow <d' b'>8_\markup { \tiny \italic \bold "P+a↑" } <g d'>8\upbow-.->^\markup { \tiny \bold "ch" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Guajeo)" } <cis' g'>8_\markup { \tiny \italic \bold "m+a↑" } e8-1_\markup { \italic \bold "m↑" } <cis' a'>8_\markup { \tiny \italic \bold "m+a↑" } e8-1_\markup { \italic \bold "m↑" } <cis' g'>8_\markup { \tiny \italic \bold "m+a↑" } | d8\downbow^\markup { \sans \bold \small "D" } <a fis'>8_\markup { \tiny \italic \bold "P+a↑" } <fis d' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm7 → E7" } <b a'>8_\markup { \tiny \italic \bold "m+a↑" } fis8-3_\markup { \italic \bold "m↑" } b,8-1\downbow^\markup { \tiny \italic "ap." } <b gis'>4_\markup { \tiny \italic \bold "m+a↑" } | a,8\downbow^\markup { \sans \bold \small "A7" } <cis' a'>8_\markup { \tiny \italic \bold "m+a↑" } <e cis'>8\upbow-.->^\markup { \tiny \bold "ch" } cis8-3\downbow e8-1\upbow a,8\downbow | <d fis d' a'>4\downbow^\markup { \tiny \bold "0°/90°" }^\markup { \sans \bold \small "D → G → A7" } <d g d' b'>4\downbow^\markup { \tiny \bold "0°/90°" } <a, e cis' a'>4\downbow^\markup { \tiny \bold "0°/90°" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\4 fis\3 d'\2 a'\1>8 <fis\3 d'\2 a'\1>8 <fis\3 d'\2 a'\1>8 <d\3>8 <d'\2 a'\1>8 <fis\3 d'\2>8 | <d\4 g\3 d'\2 b'\1>8 <g\3 d'\2 b'\1>8 <g\3 d'\2 b'\1>8 <g\3>8 <d'\2 b'\1>8 <g\3 d'\2>8 | <a,\4>8 <cis'\2 g'\1>8 <e\3>8 <cis'\2 a'\1>8 <e\3>8 <cis'\2 g'\1>8 | <d\3>8 <a\2 fis'\1>8 <fis\3 d'\2 fis'\1>8 <d\4 fis\3 d'\2 a'\1>4. | <b,\4>8 <b\2 a'\1>8 <fis\3>8 <b,\4>8 <b\2 gis'\1>4 | <a,\4>8 <cis'\2 a'\1>8 <e\3 cis'\2>8 <cis\4>8 <e\3>8 <a,\4>8 | <d\4 fis\3 d'\2 a'\1>4 <d\4 g\3 d'\2 b'\1>4 <a,\4 e\3 cis'\2 a'\1>4 | <d\3>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
