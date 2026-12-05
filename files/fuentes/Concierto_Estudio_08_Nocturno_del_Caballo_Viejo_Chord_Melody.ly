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
      instrumentName = \markup { \bold \normalsize "Nº 8" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 68
        \key d \minor
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "A (Chord-Melody + [T])" } \voiceOne <c' e'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Dm9 (Canto + Walking Bass)" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne <e bes g'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Gm6/Bb ([T] pisa traste 1 en 4ª)" } f'4-1_\markup { \italic \bold "a↑" } | \voiceOne <e c' e'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "C9 ([T] pisa traste 3 en 4ª)" } g'4-4_\markup { \italic \bold "c↑>" } | \voiceOne <f d' e'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Fmaj7" } f'4-1_\markup { \italic \bold "a↑" } | \break \voiceOne <f c' e'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Bbmaj7 ([T] en 4ª tr. 1)" } f'4-1_\markup { \italic \bold "a↑" } | \voiceOne <e bes e'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Em7b5 ([T] en 4ª tr. 2)" } c'4-4_\markup { \italic \bold "m↑>" } | \voiceOne <e bes g'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "A7b9" } e'4_\markup { \italic \bold "a↑" } | \oneVoice <a, f b f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm6" } d4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "B (Canto Interno m↑>)" } \oneVoice c8\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" }^\markup { \sans \bold \small "F (Canta la voz central m↑>)" } a8_\markup { \italic \bold "m↑>" } f'8-1_\markup { \italic \bold "c↑" } bes8-2_\markup { \italic \bold "m↑>" } f'8-1_\markup { \italic \bold "c↑" } c'8-4_\markup { \italic \bold "m↑>" } | \oneVoice e8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C/E ([T] o dedo 1)" } c'8-2_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } b8-1_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } a8_\markup { \italic \bold "m↑>" } | \oneVoice bes,8\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" }^\markup { \sans \bold \small "Gm/Bb ([T] tr. 1)" } bes8-1_\markup { \italic \bold "m↑>" } g'8-4_\markup { \italic \bold "c↑" } c'8-3_\markup { \italic \bold "m↑>" } g'8-4_\markup { \italic \bold "c↑" } bes8-1_\markup { \italic \bold "m↑>" } | \oneVoice a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm/A" } a8_\markup { \italic \bold "m↑>" } f'8-1_\markup { \italic \bold "c↑" } f8-3_\markup { \italic \bold "m↑>" } f'8-1_\markup { \italic \bold "c↑" } e8-2_\markup { \italic \bold "m↑>" } | \break \oneVoice g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm6" } bes8-1_\markup { \italic \bold "m↑>" } g'8-3_\markup { \italic \bold "c↑" } a8_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } f8-2_\markup { \italic \bold "m↑>" } | \oneVoice f8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm/F" } a8_\markup { \italic \bold "m↑>" } f'8-1_\markup { \italic \bold "c↑" } d'8-4_\markup { \italic \bold "m↑>" } a'8-4_\markup { \italic \bold "c↑" } d'8-4_\markup { \italic \bold "m↑>" } | \oneVoice b,8\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" }^\markup { \sans \bold \small "E7 → A7" } e8-1_\markup { \italic \bold "m↑>" } gis'8-4_\markup { \italic \bold "c↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "m↑>" } g'8-2_\markup { \italic \bold "c↑" } | \oneVoice d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } d'4-4_\markup { \italic \bold "m↑>" } a'4-4_\markup { \italic \bold "c↑>" } | \break \mark \markup { \box \bold \small "A'" } \oneVoice <d g d' bes'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gm (CV) → C9" } <c e c' g'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \oneVoice <c f d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Fmaj7 → Bbmaj7 ([T])" } <bes, f c' a'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \oneVoice <b, e bes g'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "Em7b5 → A7" } <a, e cis' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \voiceOne <d' a'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Dm (Walking Bass)" } d''4-4_\markup { \italic \bold "c↑>" } | \break \key d \major \mark \markup { \box \bold \small "Coda (Tercera de Picarda)" } \oneVoice <b, d b g'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G/B → Gm/Bb ([T])" } <bes, d bes g'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \oneVoice a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D/A" } fis8-2_\markup { \italic \bold "m↑>" } a'8-3_\markup { \italic \bold "c↑" } d'8-4_\markup { \italic \bold "m↑>" } fis'8-1_\markup { \italic \bold "c↑" } a8_\markup { \italic \bold "m↑>" } | \oneVoice <a, e d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "A7sus4 → A7" } <a, e cis' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \oneVoice <d fis cis' fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D6/9" } <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } | \bar "|." } \new Voice { \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } c4-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo bes,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } a,4\downbow^\markup { \tiny \italic "ap." } bes,4\downbow_\markup { \tiny \bold "[T]" } | \voiceTwo c4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } a,4\downbow^\markup { \tiny \italic "ap." } c4\downbow_\markup { \tiny \bold "[T]" } | \voiceTwo c4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } bes,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo bes,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } c4-2\downbow^\markup { \tiny \italic "ap." } d4-4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } a,4\downbow^\markup { \tiny \italic "ap." } b,4\downbow_\markup { \tiny \bold "[T]" } | \voiceTwo a,4\downbow^\markup { \tiny \italic "ap." } cis4-4\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } f4-2\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | \key d \major s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <c'\2 e'\1>2 <a'\1>4 | <e\3 bes\2 g'\1>2 <f'\1>4 | <e\3 c'\2 e'\1>2 <g'\1>4 | <f\3 d'\2 e'\1>2 <f'\1>4 | <f\3 c'\2 e'\1>2 <f'\1>4 | <e\3 bes\2 e'\1>2 <c'\2>4 | <e\3 bes\2 g'\1>2 <e'\1>4 | <a,\4 f\3 b\2 f'\1>2 <d\3>4 | <c\4>8 <a\2>8 <f'\1>8 <bes\2>8 <f'\1>8 <c'\2>8 | <e\3>8 <c'\2>8 <e'\1>8 <b\2>8 <e'\1>8 <a\2>8 | <bes,\4>8 <bes\2>8 <g'\1>8 <c'\2>8 <g'\1>8 <bes\2>8 | <a,\4>8 <a\2>8 <f'\1>8 <f\3>8 <f'\1>8 <e\3>8 | <g\3>8 <bes\2>8 <g'\1>8 <a\2>8 <e'\1>8 <f\3>8 | <f\3>8 <a\2>8 <f'\1>8 <d'\2>8 <a'\1>8 <d'\2>8 | <b,\4>8 <e\3>8 <gis'\1>8 <a,\4>8 <cis'\2>8 <g'\1>8 | <d\3>4 <d'\2>4 <a'\1>4 | <d\4 g\3 d'\2 bes'\1>4. <c\4 e\3 c'\2 g'\1>4. | <c\4 f\3 d'\2 a'\1>4. <bes,\4 f\3 c'\2 a'\1>4. | <b,\4 e\3 bes\2 g'\1>4. <a,\4 e\3 cis'\2 a'\1>4. | <d'\2 a'\1>2 <d''\1>4 | <b,\4 d\3 b\2 g'\1>4. <bes,\4 d\3 bes\2 g'\1>4. | <a,\4>8 <fis\3>8 <a'\1>8 <d'\2>8 <fis'\1>8 <a\2>8 | <a,\4 e\3 d'\2 a'\1>4. <a,\4 e\3 cis'\2 a'\1>4. | <d\4 fis\3 cis'\2 fis'\1>2 <d'\harmonic\2>4^\markup { \tiny "[17]" } | \bar "|." } \new TabVoice { <d\3>4 <a,\4>4 <c\4>4 | <bes,\4>4 <a,\4>4 <bes,\4>4 | <c\4>4 <a,\4>4 <c\4>4 | <c\4>4 <bes,\4>4 <a,\4>4 | <bes,\4>4 <c\4>4 <d\4>4 | <b,\4>4 <a,\4>4 <b,\4>4 | <a,\4>4 <cis\4>4 <a,\4>4 | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | <d\3>4 <f\3>4 <e\3>4 | s2. | s2. | s2. | s2. | } >>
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
