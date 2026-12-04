\version "2.24.4"
#(set-global-staff-size 15.6)

\paper {
  paper-width = 174\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 13\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bandola" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 100
        \key d \minor
        \time 3/4
        <<
          \new Voice { \mark \markup { \box \bold \small "Tonada" } \voiceOne r4^\markup { \sans \bold \small "Dm" } a4_\markup { \italic \bold "m↑" } f'4-1_\markup { \italic \bold "a↑" } | \voiceOne r4^\markup { \sans \bold \small "Gm/D" } bes4-1_\markup { \italic \bold "m↑" } g'4-3_\markup { \italic \bold "c↑" } | \voiceOne r4^\markup { \sans \bold \small "A7" } e'4_\markup { \italic \bold "c↑" } cis'4-4_\markup { \italic \bold "a↑" } | \voiceOne d'2.-4_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Dm" } | \break \mark \markup { \box \bold \small "Gabán" } \oneVoice d4\downbow^\markup { \box \tiny \bold "Z2 (L/7)" }^\markup { \sans \bold \small "Dm (Z2)" } f8-3\downbow e8-2\upbow d4\downbow^\markup { \tiny \italic "ap." } | \oneVoice f8-3\downbow^\markup { \sans \bold \small "Dm" } a8\upbow d'4-4\downbow^\markup { \tiny \italic "ap." } a4\downbow | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } bes,8-1\downbow cis8-4\upbow e4-2\downbow^\markup { \tiny \italic "ap." } | \oneVoice cis'8-4\downbow^\markup { \sans \bold \small "A7" } bes8-1\upbow a4\downbow cis4-4\downbow | \break \mark \markup { \box \bold \small "Jalao" } \oneVoice d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "a↑" } a8\downbow a'8-4_\markup { \italic \bold "c↑" } | \oneVoice a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } g'8-3_\markup { \italic \bold "c↑" } cis8-4\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "a↑" } e8-2\downbow cis'8-4_\markup { \italic \bold "m↑" } | \oneVoice d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "a↑" } d'4-4\downbow^\markup { \tiny \italic "ap." } | \oneVoice d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 (Prep. Gm)" } c4-3\downbow fis4-4\downbow | \break \mark \markup { \box \bold \small "Coda" } \oneVoice bes,8-1\downbow^\markup { \sans \bold \small "Gm (Roll 4=4)" } d8_\markup { \italic \bold "m↑" } bes8-2_\markup { \italic \bold "a↑" } g'8-4_\markup { \italic \bold "c↑" } bes8-2_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | \oneVoice d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Chamarreo)" } <d d a f'>4\downbow^\markup { \tiny \bold "0°/90°" } <d a f'>4\upbow | \oneVoice a,8\downbow^\markup { \sans \bold \small "A7 (Fechamento)" } bes,8-1\upbow cis8-4\downbow d8\upbow e8-2\downbow cis8-4\upbow | \oneVoice <d d a f'>2._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm (Plaqué)" } | \bar "|." }
          \new Voice { \voiceTwo d2.\downbow^\markup { \box \tiny \bold "Z4 (L/2)" } | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } f8-3\downbow e8-2\upbow a,4\downbow | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | }
        >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <<
          \new TabVoice { s4 <a\2>4 <f'\1>4 | s4 <bes\2>4 <g'\1>4 | s4 <e'\1>4 <cis'\2>4 | <d'\2>2. | <d\3>4 <f\3>8 <e\3>8 <d\3>4 | <f\3>8 <a\2>8 <d'\2>4 <a\2>4 | <a,\4>4 <bes,\4>8 <cis\4>8 <e\3>4 | <cis'\2>8 <bes\2>8 <a\2>4 <cis\4>4 | <d\3>8 <f'\1>8 <f\3>8 <f'\1>8 <a\2>8 <a'\1>8 | <a,\4>8 <g'\1>8 <cis\4>8 <e'\1>8 <e\3>8 <cis'\2>8 | <d\3>8 <f'\1>8 <f\3>8 <f'\1>8 <d'\2>4 | <d\3>4 <c\4>4 <fis\3>4 | <bes,\4>8 <d\3>8 <bes\2>8 <g'\1>8 <bes\2>8 <d\3>8 | <d\3>4 <d\4 d\3 a\2 f'\1>4 <d\3 a\2 f'\1>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <d\3>8 <e\3>8 <cis\4>8 | <d\4 d\3 a\2 f'\1>2. | \bar "|." }
          \new TabVoice { <d\3>2. | <d\3>2. | <a,\4>2. | <d\3>4 <f\3>8 <e\3>8 <a,\4>4 | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | }
        >>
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
        <a d' f' a'>2\downbow <a d' f' a'>4\upbow | <bes d' g'>2\downbow <bes d' g'>4\upbow | <a cis' e' g'>2\downbow <a cis' e' g'>4\upbow | <a d' f' a'>2\downbow <a cis' e' g'>4-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <bes d' g'>8\downbow <bes d' g'>8\upbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>2.\downbow |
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
        d,2. | d,2. | a,,2 e,4 | d,2 a,,4-> | r4 a,4 d,4-> | r4 a,4 d,4-> | r4 e,4 a,,4-> | r4 e,4 cis,4-> | r4 a,4 d,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 d,4 fis,4-> | r4 d,4 g,4-> | r4 a,4 d,4-> | r4 a,,4 cis,4-> | d,2.-> |
        \bar "|."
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
