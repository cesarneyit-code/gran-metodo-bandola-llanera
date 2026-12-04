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
      instrumentName = \markup { \bold \normalsize "A.6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 86
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → F#7 (CII)" } <a fis'>4_\markup { \tiny \italic \bold "m+a↑" } <cis fis cis' fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (CII)" } <fis d' fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <fis d' fis'>4 | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 → A7 (IV)" } <d b gis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <cis g cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | d4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Pos. IV-V)" } <fis d' a'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2 fis'\1>4 <cis\4 fis\3 cis'\2 fis'\1>4 | <b,\4>4 <fis\3 d'\2 fis'\1>4 <fis\3 d'\2 fis'\1>4 | <b,\4>4 <d\3 b\2 gis'\1>4 <cis\4 g\3 cis'\2 a'\1>4 | <d\4>4 <fis\3 d'\2 a'\1>2 | \bar "|."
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
