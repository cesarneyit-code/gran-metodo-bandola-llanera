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
      instrumentName = \markup { \bold \normalsize "43" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \major
        \time 3/4
        b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (½CII: 1 cubre 1ª-3ª)" } <fis b fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <fis b fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 (½CII: 2-2-4)" } <e b gis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <e b gis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A6/9 (½CII) → A7" } <e b fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <e cis' g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (½CII arpegiado)" } fis8-3_\markup { \italic \bold "m↑" } b8-1_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } b8-1_\markup { \italic \bold "a↑" } fis8-3_\markup { \italic \bold "m↑" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F#m/A (½CII)" } <fis cis' fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } fis'4-1_\markup { \italic \bold "c↑" } | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 → A7" } <e b gis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <a, e cis' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4>4 <fis\3 b\2 fis'\1>4 <fis\3 b\2 fis'\1>4 | <d\3>4 <e\3 b\2 gis'\1>4 <e\3 b\2 gis'\1>4 | <a,\4>4 <e\3 b\2 fis'\1>4 <e\3 cis'\2 g'\1>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | <b,\4>8 <fis\3>8 <b\2>8 <fis'\1>8 <b\2>8 <fis\3>8 | <a,\4>4 <fis\3 cis'\2 fis'\1>4 <fis'\1>4 | <e\3>4 <e\3 b\2 gis'\1>4 <a,\4 e\3 cis'\2 e'\1>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
