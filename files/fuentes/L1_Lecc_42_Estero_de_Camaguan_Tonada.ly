\version "2.24.4"
#(set-global-staff-size 15.8)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 11\mm
  short-indent = 4\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "42" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \major
        \time 3/4
        d4\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }^\markup { \sans \bold \small "D (Z4)" } <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | b4-1\downbow^\markup { \sans \bold \small "Bm" }\glissando d'4-1\downbow b4-1\downbow | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <a e'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'2-3\downbow^\markup { \tiny \italic "ap." } | \break d8\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "D (Z2 Jalao)" } fis'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } d'4-4\downbow | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/B" } g'8-3_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } g'8-3_\markup { \italic \bold "c↑" } fis'4-1\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3\downbow b8-1\upbow a4\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2 fis'\1>4 <b\2 g'\1>4 | <b\2>4\glissando <d'\2>4 <b\2>4 | <e\3>4 <b\2 g'\1>4 <a\2 e'\1>4 | <a,\4>4 <cis'\2>2 | <d\3>8 <fis'\1>8 <fis\3>8 <fis'\1>8 <d'\2>4 | <b,\4>8 <g'\1>8 <d\3>8 <g'\1>8 <fis'\1>4 | <a,\4>4 <cis'\2>8 <b\2>8 <a\2>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
