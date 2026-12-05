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
      instrumentName = \markup { \bold \normalsize "17" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key fis \minor
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "F#m (CII)" } a8_\markup { \italic \bold "m↑" } fis'4-1_\markup { \italic \bold "a↑>" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne b'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Bm" } a'8^\markup { \tiny \bold "-4" }_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "C#7 (Mi#=Tr.3)" } cis'8-4_\markup { \italic \bold "m↑" } f'4-1_\markup { \italic \bold "a↑>" } gis'4-4_\markup { \italic \bold "c↑>" } | \voiceOne fis'2-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "F#m" } a4_\markup { \italic \bold "m↑" } | \break \voiceOne fis'4-1_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "D → B7" } a'4-4_\markup { \italic \bold "c↑>" } fis'4-3_\markup { \italic \bold "a↑" } | \oneVoice <cis f cis' gis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C#7" } fis'4-1\downbow f'4^\markup { \tiny \bold "-1" }\downbow | \oneVoice d'4-4\downbow^\markup { \sans \bold \small "Bm → C#7" } cis'8-3\downbow b8-1\upbow f4-2\downbow^\markup { \tiny \italic "ap." } | \oneVoice fis4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F#m" } <cis fis a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { \voiceTwo fis2-3\downbow cis4-3\downbow_\markup { \tiny \italic "ap." } | \voiceTwo fis4-1\downbow d4\downbow b,4-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo cis2-3\downbow_\markup { \tiny \italic "ap." } f4-2\downbow | \voiceTwo fis2-3\downbow cis4-3\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow b,4-2\downbow_\markup { \tiny \italic "ap." } dis4-1\downbow | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a\2>8 <fis'\1>4 <a'\1>4 | <b'\1>4 <a'\1>8 <fis'\1>8 <d'\2>4 | s8 <cis'\2>8 <f'\1>4 <gis'\1>4 | <fis'\1>2 <a\2>4 | <fis'\1>4 <a'\1>4 <fis'\1>4 | <cis\4 f\3 cis'\2 gis'\1>4 <fis'\1>4 <f'\1>4 | <d'\2>4 <cis'\2>8 <b\2>8 <f\3>4 | <fis\3>4 <cis\4 fis\3 a\2 fis'\1>2 | \bar "|." } \new TabVoice { <fis\3>2 <cis\4>4 | <fis\3>4 <d\3>4 <b,\4>4 | <cis\4>2 <f\3>4 | <fis\3>2 <cis\4>4 | <d\3>4 <b,\4>4 <dis\3>4 | s2. | s2. | s2. | } >>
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
