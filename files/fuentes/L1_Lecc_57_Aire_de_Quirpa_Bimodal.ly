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
      instrumentName = \markup { \bold \normalsize "57" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 90
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "Mayor" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Pos. II)" } <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 (II7 de Quirpa)" } d8\downbow b8-2\upbow gis'4-4\downbow-> | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } g'8-2\downbow e'8\upbow cis'4-3\downbow | d'2-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d4\downbow^\markup { \tiny \italic "ap." } | \break \key d \minor \mark \markup { \box \bold \small "Menor" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Pos. I)" } bes8-1\downbow a8\upbow f4-3\downbow^\markup { \tiny \italic "ap." } | bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } d8\downbow bes8-2\upbow g'4-4\downbow | a,8\downbow^\markup { \sans \bold \small "A7" } bes,8-1\upbow cis8-4\downbow e8-2\upbow cis'4-4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <a, d a f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2 fis'\1>4 <cis'\2 a'\1>4 | <b,\4>4 <d\3>8 <b\2>8 <gis'\1>4 | <a,\4>4 <g'\1>8 <e'\1>8 <cis'\2>4 | <d'\2>2 <d\3>4 | <d\3>4 <bes\2>8 <a\2>8 <f\3>4 | <bes,\4>4 <d\3>8 <bes\2>8 <g'\1>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <e\3>8 <cis'\2>4 | <d\3>4 <a,\4 d\3 a\2 f'\1>2 | \bar "|."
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
