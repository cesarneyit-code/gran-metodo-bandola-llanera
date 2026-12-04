\version "2.24.4"
#(set-global-staff-size 17.8)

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
        \tempo 4 = 92
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "Mayor" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Pos. II)" } <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 → D" } cis'8-3\downbow b8-1\upbow d'4-4\downbow^\markup { \tiny \italic "ap." } | \key d \minor \mark \markup { \box \bold \small "Menor" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Pos. I)" } bes8-1\downbow a8\upbow f4-3\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7 → Dm" } bes,8-1\upbow cis4-4\downbow <d d a f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2 fis'\1>4 <cis'\2 a'\1>4 | <a,\4>4 <cis'\2>8 <b\2>8 <d'\2>4 | <d\3>4 <bes\2>8 <a\2>8 <f\3>4 | <a,\4>8 <bes,\4>8 <cis\4>4 <d\4 d\3 a\2 f'\1>4 | \bar "|."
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
