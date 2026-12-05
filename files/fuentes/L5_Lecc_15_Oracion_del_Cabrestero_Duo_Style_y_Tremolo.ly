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
      instrumentName = \markup { \bold \normalsize "15" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 62
        \key d \minor
        \time 2/4
        << \new Voice { \voiceOne d16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } bes'16-4\downbow bes'16-4\upbow a'16-3\downbow a'16-3\upbow | \voiceOne g16-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } bes'16-4_\markup { \italic \bold "c↑" } bes'16-4_\markup { \italic \bold "a↑" } bes'16-4_\markup { \italic \bold "m↑" } g'16-1\downbow g'16-1\upbow g'16-1\downbow g'16-1\upbow | \oneVoice bes,16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb → A7" } f'16-1_\markup { \italic \bold "c↑" } f'16-1_\markup { \italic \bold "a↑" } f'16-1_\markup { \italic \bold "m↑" } a,16\downbow^\markup { \tiny \italic "ap." } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } | \oneVoice d8\downbow^\markup { \sans \bold \small "Dm" } <d''\harmonic>8-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } d4\downbow^\markup { \tiny \italic "ap." } | \break \oneVoice c16-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → F" } g'16-3_\markup { \italic \bold "c↑" } g'16-3_\markup { \italic \bold "a↑" } g'16-3_\markup { \italic \bold "m↑" } f16-2\downbow^\markup { \tiny \italic "ap." } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } | \oneVoice bes,16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm → A7" } g'16-3_\markup { \italic \bold "c↑" } g'16-3_\markup { \italic \bold "a↑" } g'16-3_\markup { \italic \bold "m↑" } a,16\downbow^\markup { \tiny \italic "ap." } cis'16-3_\markup { \italic \bold "c↑" } cis'16-3_\markup { \italic \bold "a↑" } cis'16-3_\markup { \italic \bold "m↑" } | \voiceOne f'16-1_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Dm → A7" } f'16-1\upbow f'16-1\downbow f'16-1\upbow e'16\downbow e'16\upbow cis'8-4_\markup { \italic \bold "m↑" } | \oneVoice d'8-4_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "Dm" } <d'\harmonic>8^\markup { \tiny \italic \bold "Arm. XII" } <d a f'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|." } \new Voice { \voiceTwo s4 d4-2_\markup { \tiny \bold "H izq." } | \voiceTwo s4 d4-3_\markup { \tiny \bold "H izq." } | s2 | s2 | s2 | s2 | \voiceTwo d4\downbow cis4-3_\markup { \tiny \bold "H izq." } | s2 | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        << \new TabVoice { <d\3>16 <a'\1>16 <a'\1>16 <a'\1>16 <bes'\1>16 <bes'\1>16 <a'\1>16 <a'\1>16 | <g\3>16 <bes'\1>16 <bes'\1>16 <bes'\1>16 <g'\1>16 <g'\1>16 <g'\1>16 <g'\1>16 | <bes,\4>16 <f'\1>16 <f'\1>16 <f'\1>16 <a,\4>16 <e'\1>16 <e'\1>16 <e'\1>16 | <d\3>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } <d\3>4 | <c\4>16 <g'\1>16 <g'\1>16 <g'\1>16 <f\3>16 <a'\1>16 <a'\1>16 <a'\1>16 | <bes,\4>16 <g'\1>16 <g'\1>16 <g'\1>16 <a,\4>16 <cis'\2>16 <cis'\2>16 <cis'\2>16 | <f'\1>16 <f'\1>16 <f'\1>16 <f'\1>16 <e'\1>16 <e'\1>16 <cis'\2>8 | <d'\2>8 <d'\harmonic\3>8 <d\3 a\2 f'\1>4 | \bar "|." } \new TabVoice { s4 <d\4>4 | s4 <d\4>4 | s2 | s2 | s2 | s2 | <d\3>4 <cis\4>4 | s2 | } >>
      }
    >>
    
  >>
  \layout {
    \context {
      \Voice
      \override TupletBracket.direction = #DOWN
    }
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
    \context {
      \TabVoice
      \override TextScript.stencil = #ly:text-interface::print
      \override TextScript.direction = #UP
      \override TextScript.staff-padding = #0.9
    }
  }
}
