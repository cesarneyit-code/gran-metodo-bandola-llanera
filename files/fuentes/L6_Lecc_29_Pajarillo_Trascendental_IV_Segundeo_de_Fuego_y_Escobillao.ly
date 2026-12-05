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
      instrumentName = \markup { \bold \normalsize "29" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 86
        \key d \minor
        \time 6/8
        d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } a'8-4_\markup { \italic \bold "a↑!" } c'8-2_\markup { \italic \bold "m↑" } d8\downbow^\markup { \tiny \italic "ap." } bes'8-4_\markup { \italic \bold "a↑!" } c'8-1_\markup { \italic \bold "m↑" } | g8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } bes'8-4_\markup { \italic \bold "a↑!" } ees'8-4_\markup { \italic \bold "m↑" } <g ees' bes'>8\upbow-.->^\markup { \tiny \bold "ch" } d''4-4_\markup { \italic \bold "c↑>" } | <des' a'>8\downbow^\markup { \sans \bold \small "A7 (Escobillao)" } <des' a'>8\upbow <des' a'>8\downbow-> <d' bes'>4_\markup { \tiny \italic \bold "P+a↑" } <des' a'>8_\markup { \tiny \italic \bold "P+a↑" } | <d' a'>4._\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Dm" } d4.\downbow^\markup { \tiny \italic "ap." } | \break <c' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Dm → Gm (Hemiola)" } <d' bes'>4_\markup { \tiny \italic \bold "P+a↑" } <ees' d''>4_\markup { \tiny \italic \bold "P+a↑" } | des''8-4\downbow->^\markup { \sans \bold \small "A7" } a'8-1\upbow f'8-4\downbow des'8^\markup { \tiny \bold "-1" }\upbow a8-4\downbow a,8\downbow^\markup { \tiny \italic "ap." } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → Gm → A7" } a'8-4_\markup { \italic \bold "a↑!" } g8-3\downbow^\markup { \tiny \italic "ap." } bes'8-4_\markup { \italic \bold "a↑!" } a,8\downbow^\markup { \tiny \italic "ap." } des'8-3_\markup { \italic \bold "m↑!" } | d''8-4\downbow->^\markup { \sans \bold \small "Dm (Corte)" } f'8-2\upbow a8-1\downbow^\markup { \tiny \italic "ap." } <a f' d''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a'\1>8 <c'\2>8 <d\3>8 <bes'\1>8 <c'\2>8 | <g\3>8 <bes'\1>8 <ees'\2>8 <g\3 ees'\2 bes'\1>8 <d''\1>4 | <des'\2 a'\1>8 <des'\2 a'\1>8 <des'\2 a'\1>8 <d'\2 bes'\1>4 <des'\2 a'\1>8 | <d'\2 a'\1>4. <d\3>4. | <c'\2 a'\1>4 <d'\2 bes'\1>4 <ees'\2 d''\1>4 | <des''\1>8 <a'\1>8 <f'\2>8 <des'\2>8 <a\3>8 <a,\4>8 | <d\3>8 <a'\1>8 <g\3>8 <bes'\1>8 <a,\4>8 <des'\2>8 | <d''\1>8 <f'\2>8 <a\3>8 <a\3 f'\2 d''\1>4. | \bar "|."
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
