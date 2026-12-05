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
      instrumentName = \markup { \bold \normalsize "3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 82
        \key d \major
        \time 6/8
        a8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Escuadra VII)" } e'8-1_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } e'8-1_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } e'8-1_\markup { \italic \bold "m↑" } | b8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Escuadra VII)" } f'8-2_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } f'8-2_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } f'8-2_\markup { \italic \bold "m↑" } | g8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Escuadra V)" } cis'8^\markup { \tiny \bold "-1" }_\markup { \italic \bold "m↑" } a'8-2_\markup { \italic \bold "c↑>" } cis'8-1_\markup { \italic \bold "m↑" } cis''8-4_\markup { \italic \bold "c↑>" } a'8-1_\markup { \italic \bold "a↑" } | fis8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d'8-2_\markup { \italic \bold "m↑" } a'8-2_\markup { \italic \bold "c↑>" } <fis d' a'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \break a8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 (Escuadra VII)" } e'8-1_\markup { \italic \bold "m↑" } c''8-2_\markup { \italic \bold "c↑>" } e'8-1_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } c''8-2_\markup { \italic \bold "a↑" } | g8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } d'8-1_\markup { \italic \bold "m↑" } b'8-3_\markup { \italic \bold "c↑>" } d'8-1_\markup { \italic \bold "m↑" } b'8-3_\markup { \italic \bold "c↑>" } d'8-1_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } e'8-3_\markup { \italic \bold "m↑" } cis''8-4_\markup { \italic \bold "c↑>" } b'8-2\downbow a'8-1\upbow cis'8^\markup { \tiny \bold "-1" }\downbow | d'8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } a'8-2_\markup { \italic \bold "a↑" } d''8-4_\markup { \italic \bold "c↑>" } <a e' d''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a\3>8 <e'\2>8 <d''\1>8 <e'\2>8 <d''\1>8 <e'\2>8 | <b\3>8 <f'\2>8 <d''\1>8 <f'\2>8 <d''\1>8 <f'\2>8 | <g\3>8 <cis'\2>8 <a'\1>8 <cis'\2>8 <cis''\1>8 <a'\1>8 | <fis\3>8 <d'\2>8 <a'\1>8 <fis\3 d'\2 a'\1>4. | <a\3>8 <e'\2>8 <c''\1>8 <e'\2>8 <d''\1>8 <c''\1>8 | <g\3>8 <d'\2>8 <b'\1>8 <d'\2>8 <b'\1>8 <d'\2>8 | <a,\4>8 <e'\2>8 <cis''\1>8 <b'\1>8 <a'\1>8 <cis'\2>8 | <d'\2>8 <a'\1>8 <d''\1>8 <a\3 e'\2 d''\1>4. | \bar "|."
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
