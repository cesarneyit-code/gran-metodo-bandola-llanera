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
      instrumentName = \markup { \bold \normalsize "5" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 66
        \key d \minor
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "Dm" } a8_\markup { \italic \bold "m↑" } f'4-1_\markup { \italic \bold "a↑>" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne g'4-2_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "C" } e'8_\markup { \italic \bold "a↑" } c'8-2_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Bb" } bes8-1_\markup { \italic \bold "m↑" } c'4-3_\markup { \italic \bold "m↑>" } f'4-1_\markup { \italic \bold "a↑" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "A7" } des'4-3_\markup { \italic \bold "m↑" } a4_\markup { \italic \bold "m↑" } | \break \voiceOne r8^\markup { \sans \bold \small "Dm → D7" } f'8-1_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } ges'4-1_\markup { \italic \bold "a↑" } | \voiceOne g'4-2_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Gm" } bes'4-4_\markup { \italic \bold "c↑>" } g'4-1_\markup { \italic \bold "a↑" } | \voiceOne f'4-1_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Dm/A → A7" } e'8_\markup { \italic \bold "a↑" } c'8-2_\markup { \italic \bold "m↑" } des'4-3_\markup { \italic \bold "m↑>" } | \voiceOne d'4-4_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "Dm (Picardía D)" } <a ges'>2_\markup { \tiny \italic \bold "P+a↑" } | \bar "|." } \new Voice { \voiceTwo d2\downbow^\markup { \tiny \italic "ap." } d4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo c2-1\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo bes,2-1\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2\downbow^\markup { \tiny \italic "ap." } des4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2\downbow^\markup { \tiny \italic "ap." } ges4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g2-3\downbow^\markup { \tiny \italic "ap." } d4-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } d2\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a\2>8 <f'\1>4 <a'\1>4 | <g'\1>4 <e'\1>8 <c'\2>8 <e'\1>4 | s8 <bes\2>8 <c'\2>4 <f'\1>4 | <e'\1>4 <des'\2>4 <a\2>4 | s8 <f'\1>8 <a'\1>4 <ges'\1>4 | <g'\1>4 <bes'\1>4 <g'\1>4 | <f'\1>4 <e'\1>8 <c'\2>8 <des'\2>4 | <d'\2>4 <a\2 ges'\1>2 | \bar "|." } \new TabVoice { <d\3>2 <d\4>4 | <c\4>2 <e\3>4 | <bes,\4>2 <d\3>4 | <a,\4>2 <des\4>4 | <d\3>2 <ges\3>4 | <g\3>2 <d\4>4 | <a,\4>2 <a,\4>4 | <d\3>4 <d\3>2 | } >>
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
