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
      instrumentName = \markup { \bold \normalsize "18" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 92
        \key d \minor
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Pos. I)" } bes8-1\downbow a8\upbow f4-3\downbow^\markup { \tiny \italic "ap." } | <d g d' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gm (CV) → A7" } a'4-1\downbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f'8-1\downbow(^\markup { \tiny \bold "H" } g'8)-3 a'4-4\downbow | \key d \major <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D (Luz Mayor Pos. V)" } <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <e' cis''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <d g d' b'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G/D (CV)" } a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow fis'4-1\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 → D" } cis'8-3\downbow b8-1\upbow <d d a fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <bes\2>8 <a\2>8 <f\3>4 | <d\4 g\3 d'\2 bes'\1>4 <a'\1>4 <cis'\2>4 | <d'\2>4 <f'\1>8( <g'\1>8) <a'\1>4 | <d\4 fis\3 d'\2 a'\1>4 <d'\2 b'\1>4 <e'\2 cis''\1>4 | <d\4 g\3 d'\2 b'\1>4 <a'\1>8 <g'\1>8 <fis'\1>4 | <a,\4>4 <cis'\2>8 <b\2>8 <d\4 d\3 a\2 fis'\1>4 | \bar "|."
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
