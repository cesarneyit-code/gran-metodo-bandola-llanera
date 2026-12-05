\version "2.24.4"
#(set-global-staff-size 15.4)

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
      instrumentName = \markup { \bold \normalsize "39" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key a \major
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "I. Contrapunto" } \voiceOne r8^\markup { \sans \bold \small "A" } a'8-4_\markup { \italic \bold "c↑>" } gis'8-3_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "a↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne fis'4-1\trill^\markup { \sans \bold \small "F#m → B7" } a'4-4_\markup { \italic \bold "c↑>" } fis'4-2_\markup { \italic \bold "a↑>" } | \oneVoice b,8-1\downbow^\markup { \sans \bold \small "E7" } e8-1_\markup { \italic \bold "m↑" } b8-1_\markup { \italic \bold "a↑" } gis'8-3_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } | \oneVoice cis'4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <a, e cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "II. Rolls" } \oneVoice d8-1\downbow^\markup { \sans \bold \small "D (CV)" } fis8-1_\markup { \italic \bold "m↑" } d'8-1_\markup { \italic \bold "a↑" } b'8-3_\markup { \italic \bold "c↑>" } d'8-1_\markup { \italic \bold "a↑" } fis8-1_\markup { \italic \bold "m↑" } | \oneVoice cis8-3\downbow^\markup { \sans \bold \small "C#7 → F#m" } f8-2_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } gis'8-3_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑>" } | \oneVoice <b fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Bm → E7" }\glissando <cis' gis'>4_\markup { \tiny \italic \bold "P+a↑" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A → A7" } a'4-4_\markup { \italic \bold "c↑>" } g'4-2_\markup { \italic \bold "a↑>" } | \break \mark \markup { \box \bold \small "III. Trémolo" } \oneVoice d16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'16-1_\markup { \italic \bold "c↑" } fis'16-1_\markup { \italic \bold "a↑" } fis'16-1_\markup { \italic \bold "m↑" } fis16-3\downbow^\markup { \tiny \italic "ap." } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } d4\downbow^\markup { \tiny \italic "ap." } | \oneVoice f16-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm6" } f'16-1_\markup { \italic \bold "c↑" } f'16-1_\markup { \italic \bold "a↑" } f'16-1_\markup { \italic \bold "m↑" } d16\downbow^\markup { \tiny \italic "ap." } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } b4-1\downbow^\markup { \tiny \italic "ap." } | \oneVoice e8-1\downbow^\markup { \sans \bold \small "A/E → E7" } e'8_\markup { \italic \bold "a↑" } cis'8-3_\markup { \italic \bold "m↑" } \tuplet 3/2 { gis'8-3\downbow fis'8-1\upbow e'8\downbow } b8-1\downbow | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <a, e cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { \voiceTwo a,2\downbow_\markup { \tiny \italic "ap." } e4-1\downbow | \voiceTwo fis4-2\downbow b,2-1\downbow_\markup { \tiny \italic "ap." } | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a'\1>8 <gis'\1>8 <fis'\1>8 <e'\1>4 | <fis'\1>4 <a'\1>4 <fis'\1>4 | <b,\4>8 <e\3>8 <b\2>8 <gis'\1>8 <fis'\1>8 <e'\1>8 | <cis'\2>4 <a,\4 e\3 cis'\2 a'\1>2 | <d\4>8 <fis\3>8 <d'\2>8 <b'\1>8 <d'\2>8 <fis\3>8 | <cis\4>8 <f\3>8 <cis'\2>8 <gis'\1>8 <fis'\1>4 | <b\2 fis'\1>4\glissando <cis'\2 gis'\1>4 <b\2 gis'\1>4 | <a,\4>4 <a'\1>4 <g'\1>4 | <d\3>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <fis\3>16 <a'\1>16 <a'\1>16 <a'\1>16 <d\3>4 | <f\3>16 <f'\1>16 <f'\1>16 <f'\1>16 <d\3>16 <a'\1>16 <a'\1>16 <a'\1>16 <b\2>4 | <e\3>8 <e'\1>8 <cis'\2>8 \tuplet 3/2 { <gis'\1>8 <fis'\1>8 <e'\1>8 } <b\2>8 | <a,\4>4 <a,\4 e\3 cis'\2 a'\1>2 | \bar "|." } \new TabVoice { <a,\4>2 <e\3>4 | <fis\3>4 <b,\4>2 | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
