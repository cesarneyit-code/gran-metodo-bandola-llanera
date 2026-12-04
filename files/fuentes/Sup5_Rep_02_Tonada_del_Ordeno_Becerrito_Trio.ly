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
      instrumentName = \markup { \bold \normalsize "R.2" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \minor
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "Tonada" } \voiceOne r4^\markup { \sans \bold \small "Dm (Z4)" } a4_\markup { \italic \bold "m↑" } d'4-4_\markup { \italic \bold "a↑" } | \voiceOne c'4-3\downbow^\markup { \sans \bold \small "C → F" } a4\downbow f'4-1_\markup { \italic \bold "a↑" } | \oneVoice g'4-4\downbow^\markup { \sans \bold \small "Gm" } f'8-1\downbow(^\markup { \tiny \bold "P.O." } e'8) bes4-2\downbow | \oneVoice a4\downbow^\markup { \sans \bold \small "A7" } cis'2-4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "Pasaje" } \oneVoice d4\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "Dm (Z2)" } d'8-4\downbow f'8-1\upbow a'4-4\downbow | \oneVoice bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb" } <bes f'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } e'4_\markup { \italic \bold "c↑" } | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-4\downbow bes8-1\upbow a4\downbow | \oneVoice d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Arm. XII)" } <a'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } <d'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow^\markup { \box \tiny \bold "Z4 (Eco)" } | \voiceTwo c2-2\downbow^\markup { \tiny \italic "ap." } f4-3\downbow^\markup { \tiny \italic "ap." } | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <a\2>4 <d'\2>4 | <c'\2>4 <a\2>4 <f'\1>4 | <g'\1>4 <f'\1>8( <e'\1>8) <bes\2>4 | <a\2>4 <cis'\2>2 | <d\3>4 <d'\2>8 <f'\1>8 <a'\1>4 | <bes,\4>4 <bes\2 f'\1>4 <e'\1>4 | <a,\4>4 <cis'\2>8 <bes\2>8 <a\2>4 | <d\3>4 <a'\harmonic\2>4 <d'\harmonic\3>4 | \bar "|." } \new TabVoice { <d\3>2. | <c\4>2 <f\3>4 | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
    >>
    \new StaffGroup << 
      \new Staff \with {
        instrumentName = \markup { \small "Cuatro" }
        shortInstrumentName = \markup { \tiny "Ctro." }
        midiInstrument = "acoustic guitar (nylon)"
        fontSize = #-2.5
        \override StaffSymbol.staff-space = #(magstep -2.5)
      } {
        \clef "treble"
        \key d \minor
        \time 3/4
        <a d' f' a'>2\downbow <a d' f' a'>4\upbow | <a c' f' a'>2\downbow <a c' f' a'>4\upbow | <bes d' g'>2\downbow <bes d' g'>4\upbow | <a cis' e' g'>2\downbow <a cis' e' g'>4-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>4\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow | <bes d' f' bes'>4\downbow <bes d' f' bes'>8\upbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } <bes d' f' bes'>8\upbow <bes d' f' bes'>8\downbow | <a cis' e' g'>4\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' f' a'>2.\downbow |
        \bar "|."
      }
      \new Staff \with {
        instrumentName = \markup { \small "Bajo" }
        shortInstrumentName = \markup { \tiny "Bajo" }
        midiInstrument = "acoustic bass"
        fontSize = #-2.5
        \override StaffSymbol.staff-space = #(magstep -2.5)
      } {
        \clef "bass"
        \key d \minor
        \time 3/4
        d,2. | c,2 f,4 | g,2. | a,,2 cis,4-> | r4 a,4 d,4-> | r4 f,4 bes,4-> | r4 e,4 a,,4-> | d,2.-> |
        \bar "|."
      } >>
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
