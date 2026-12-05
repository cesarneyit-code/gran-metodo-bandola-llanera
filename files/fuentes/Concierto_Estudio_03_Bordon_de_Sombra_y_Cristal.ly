\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "Nº 3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 64
        \key d \minor
        \time 6/8
        << \new Voice { \mark \markup { \box \bold \small "A" } \oneVoice d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm (Bajo P.M. + Agudos libres)" } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow_\markup { \tiny \italic "P.M." } a'8-4_\markup { \italic \bold "c↑>" } e8-2\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } | \oneVoice bes,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Gm" } g'8-3_\markup { \italic \bold "c↑" } d8\downbow_\markup { \tiny \italic "P.M." } bes'8-4_\markup { \italic \bold "c↑>" } g8-3\downbow_\markup { \tiny \italic "P.M." } g'8-1_\markup { \italic \bold "a↑" } | \oneVoice c8-2\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "C" } e'8_\markup { \italic \bold "a↑" } e8-1\downbow_\markup { \tiny \italic "P.M." } g'8-4_\markup { \italic \bold "c↑>" } c8-2\downbow_\markup { \tiny \italic "P.M." } e'8_\markup { \italic \bold "a↑" } | \oneVoice f8-3\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "F" } a8_\markup { \italic \bold "m↑" } c8-2\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow_\markup { \tiny \italic "P.M." } a8_\markup { \italic \bold "m↑" } | \break \oneVoice bes,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Bb" } bes8-2_\markup { \italic \bold "m↑" } d8\downbow_\markup { \tiny \italic "P.M." } f'8-3_\markup { \italic \bold "a↑" } bes,8-1\downbow_\markup { \tiny \italic "P.M." } e'8_\markup { \italic \bold "c↑" } | \oneVoice e8-2\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Gm6/E" } bes8-1_\markup { \italic \bold "m↑" } g8-4\downbow_\markup { \tiny \italic "P.M." } g'8-3_\markup { \italic \bold "c↑>" } e8-2\downbow_\markup { \tiny \italic "P.M." } e'8_\markup { \italic \bold "a↑" } | \oneVoice a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "A7" } cis'8-4_\markup { \italic \bold "m↑" } cis8-4\downbow_\markup { \tiny \italic "P.M." } e'8_\markup { \italic \bold "a↑" } e8-1\downbow_\markup { \tiny \italic "P.M." } cis'8-3_\markup { \italic \bold "m↑" } | \oneVoice d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm" } d'8-4_\markup { \italic \bold "a↑" } d8\downbow_\markup { \tiny \italic "P.M." } <a, d a f'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "B" } \voiceOne r8^\markup { \sans \bold \small "Dm (2 voces: Bajo P.M. + Ligados)" } f'8-1_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "H" } g'8)-3 a'4-4_\markup { \italic \bold "c↑>" } f'8-1_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "C" } g'8-3_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "P.O." } e'8) c'4-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Bb" } bes8-2_\markup { \italic \bold "m↑" }(^\markup { \tiny \bold "H" } c'8)-4 f'4-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } | \voiceOne r8^\markup { \sans \bold \small "A7" } cis'4-4_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } cis'8-4_\markup { \italic \bold "m↑" } | \break \oneVoice d8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Gm (CV)" } bes'8-2_\markup { \italic \bold "c↑>" } g8-1\downbow_\markup { \tiny \italic "P.M." } a'8-1_\markup { \italic \bold "c↑" } bes8-4\downbow_\markup { \tiny \italic "P.M." } bes'8-2_\markup { \italic \bold "c↑" } | \oneVoice d8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm (CV)" } a'8-1_\markup { \italic \bold "c↑>" } a8-3\downbow_\markup { \tiny \italic "P.M." } c''8-4_\markup { \italic \bold "c↑" } d8-1\downbow_\markup { \tiny \italic "P.M." } a'8-1_\markup { \italic \bold "c↑" } | \oneVoice b,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "E7 → A7" } gis'8-4_\markup { \italic \bold "c↑" } e8-2\downbow_\markup { \tiny \italic "P.M." } a,8\downbow_\markup { \tiny \italic "P.M." } cis'8-3_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "a↑" } | \oneVoice d8\downbow^\markup { \sans \bold \small "Dm" } d'4-4_\markup { \italic \bold "a↑" } d4.\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "A'" } \oneVoice d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm (P.M.)" } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow_\markup { \tiny \italic "P.M." } a'8-4_\markup { \italic \bold "c↑>" } e8-2\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } | \oneVoice bes,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Gm" } g'8-3_\markup { \italic \bold "c↑" } d8\downbow_\markup { \tiny \italic "P.M." } bes'8-4_\markup { \italic \bold "c↑>" } g8-3\downbow_\markup { \tiny \italic "P.M." } g'8-1_\markup { \italic \bold "a↑" } | \oneVoice a,8\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "A7 (Abre sin P.M.: Z1 Bravo!)" } a'8-4_\markup { \italic \bold "c↑>" } cis8-3\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "a↑" } e8-1\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } | \oneVoice d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } d''4-4_\markup { \italic \bold "c↑>" } c''8-2\downbow(^\markup { \tiny \bold "P.O." } a'8)-1 f'8-4\downbow | \break \mark \markup { \box \bold \small "Coda" } \oneVoice <bes, d bes f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Bb → A7" } e'8_\markup { \italic \bold "c↑" } <a, e cis' g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \oneVoice d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm (Eco P.M.)" } a8_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } d8-1\downbow_\markup { \tiny \italic "P.M." } a8_\markup { \italic \bold "m↑" } a'8-2_\markup { \italic \bold "c↑" } | \oneVoice a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } cis8-4\downbow_\markup { \tiny \italic "P.M." } cis'8-3_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑" } | \oneVoice <d a f' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm" } <d'\harmonic>4.-4^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | \voiceTwo d4\downbow_\markup { \tiny \italic "P.M." } a,4\downbow_\markup { \tiny \italic "P.M." } f4-3\downbow_\markup { \tiny \italic "P.M." } | \voiceTwo c4-2\downbow_\markup { \tiny \italic "P.M." } e4-1\downbow_\markup { \tiny \italic "P.M." } c4-2\downbow_\markup { \tiny \italic "P.M." } | \voiceTwo bes,4-1\downbow_\markup { \tiny \italic "P.M." } d4\downbow_\markup { \tiny \italic "P.M." } bes,4-1\downbow_\markup { \tiny \italic "P.M." } | \voiceTwo a,4\downbow_\markup { \tiny \italic "P.M." } cis4-3\downbow_\markup { \tiny \italic "P.M." } e4-1\downbow_\markup { \tiny \italic "P.M." } | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        << \new TabVoice { <d\3>8 <f'\1>8 <f\3>8 <a'\1>8 <e\3>8 <f'\1>8 | <bes,\4>8 <g'\1>8 <d\3>8 <bes'\1>8 <g\3>8 <g'\1>8 | <c\4>8 <e'\1>8 <e\3>8 <g'\1>8 <c\4>8 <e'\1>8 | <f\3>8 <a\2>8 <c\4>8 <f'\1>8 <f\3>8 <a\2>8 | <bes,\4>8 <bes\2>8 <d\3>8 <f'\1>8 <bes,\4>8 <e'\1>8 | <e\3>8 <bes\2>8 <g\3>8 <g'\1>8 <e\3>8 <e'\1>8 | <a,\4>8 <cis'\2>8 <cis\4>8 <e'\1>8 <e\3>8 <cis'\2>8 | <d\3>8 <d'\2>8 <d\3>8 <a,\4 d\3 a\2 f'\1>4. | s8 <f'\1>8( <g'\1>8) <a'\1>4 <f'\1>8 | s8 <g'\1>8( <e'\1>8) <c'\2>4 <e'\1>8 | s8 <bes\2>8( <c'\2>8) <f'\1>4 <e'\1>8 | s8 <cis'\2>4 <e'\1>4 <cis'\2>8 | <d\4>8 <bes'\1>8 <g\3>8 <a'\1>8 <bes\3>8 <bes'\1>8 | <d\4>8 <a'\1>8 <a\3>8 <c''\1>8 <d\4>8 <a'\1>8 | <b,\4>8 <gis'\1>8 <e\3>8 <a,\4>8 <cis'\2>8 <g'\1>8 | <d\3>8 <d'\2>4 <d\3>4. | <d\3>8 <f'\1>8 <f\3>8 <a'\1>8 <e\3>8 <f'\1>8 | <bes,\4>8 <g'\1>8 <d\3>8 <bes'\1>8 <g\3>8 <g'\1>8 | <a,\4>8 <a'\1>8 <cis\4>8 <g'\1>8 <e\3>8 <e'\1>8 | <d\3>8 <d''\1>4 <c''\1>8( <a'\1>8) <f'\2>8 | <bes,\4 d\3 bes\2 f'\1>4 <e'\1>8 <a,\4 e\3 cis'\2 g'\1>4. | <d\3>8 <a\2>8 <f'\1>8 <d\4>8 <a\2>8 <a'\1>8 | <a,\4>8 <cis'\2>8 <e'\1>8 <cis\4>8 <cis'\2>8 <g'\1>8 | <d\4 a\3 f'\2 a'\1>4. <d'\harmonic\3>4. | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | <d\3>4 <a,\4>4 <f\3>4 | <c\4>4 <e\3>4 <c\4>4 | <bes,\4>4 <d\3>4 <bes,\4>4 | <a,\4>4 <cis\4>4 <e\3>4 | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
