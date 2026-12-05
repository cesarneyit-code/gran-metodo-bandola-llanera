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
      instrumentName = \markup { \bold \normalsize "27" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 84
        \key d \minor
        \time 6/8
        d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } d'8-4_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } bes'16-4\downbow(^\markup { \tiny \bold "P.O." } a'16)-3 g'16-1\upbow(^\markup { \tiny \bold "P.O." } f'16)-1 c'8-2\downbow^\markup { \tiny \italic "ap." } | g8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } ees'8-4_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } bes'8-4\downbow-> g'8-1\upbow ees'8-4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } des'8-3_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } a'16-4\downbow(^\markup { \tiny \bold "P.O." } g'16)-2 f'16-1\upbow(^\markup { \tiny \bold "P.O." } e'16)-0 des'8-3\downbow^\markup { \tiny \italic "ap." } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } d'8-4_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } <a''\harmonic>4.-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } | \break d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → D7" } a'8-4_\markup { \italic \bold "c↑>" } e'8_\markup { \italic \bold "a↑" } ges8-3\downbow^\markup { \tiny \italic "ap." } a'8-4_\markup { \italic \bold "c↑>" } ges'8-1_\markup { \italic \bold "a↑" } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } bes'8-4_\markup { \italic \bold "c↑>" } g'8-1_\markup { \italic \bold "a↑" } ees'8-4\downbow(^\markup { \tiny \bold "P.O." } c'8)-1 g8-3\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } g'8-2\downbow(^\markup { \tiny \bold "Mord." } a'16-4 g'16)-2 e'8\upbow des'8-3\downbow a8\upbow | d'8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f'8-1_\markup { \italic \bold "a↑" } d8\downbow^\markup { \tiny \italic "ap." } <d c' f'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <d'\2>8 <e'\1>8 <bes'\1>16( <a'\1>16) <g'\1>16( <f'\1>16) <c'\2>8 | <g\3>8 <ees'\2>8 <e'\1>8 <bes'\1>8 <g'\1>8 <ees'\2>8 | <a,\4>8 <des'\2>8 <e'\1>8 <a'\1>16( <g'\1>16) <f'\1>16( <e'\1>16) <des'\2>8 | <d\3>8 <d'\2>8 <f'\1>8 <a'\harmonic\1>4.^\markup { \tiny "[17]" } | <d\3>8 <a'\1>8 <e'\1>8 <ges\3>8 <a'\1>8 <ges'\1>8 | <g\3>8 <bes'\1>8 <g'\1>8 <ees'\2>8( <c'\2>8) <g\3>8 | <a,\4>8 <g'\1>8( <a'\1>16 <g'\1>16) <e'\1>8 <des'\2>8 <a\2>8 | <d'\2>8 <f'\1>8 <d\3>8 <d\3 c'\2 f'\1>4. | \bar "|."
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
