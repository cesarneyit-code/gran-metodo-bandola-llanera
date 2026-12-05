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
      instrumentName = \markup { \bold \normalsize "5" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key d \minor
        \time 3/4
        << \new Voice { \oneVoice r8^\markup { \sans \bold \small "Dm (Sujeto)" } a8\downbow c'8-2\upbow d'8-4\downbow f'4-1\downbow-> | \voiceOne e'2_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "A7 (Respuesta)" } des'4-3_\markup { \italic \bold "m↑" } | \voiceOne d'4-4_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "Dm → C" } a'4-4_\markup { \italic \bold "c↑>" } g'4-2_\markup { \italic \bold "a↑" } | \voiceOne f'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Bb → A7" } e'8_\markup { \italic \bold "a↑" } c'8-2_\markup { \italic \bold "m↑" } des'4-3_\markup { \italic \bold "m↑>" } | \break \voiceOne r8^\markup { \sans \bold \small "Gm (Episodio)" } g'8-1_\markup { \italic \bold "a↑" } bes'8-4_\markup { \italic \bold "c↑>" } g'8-1_\markup { \italic \bold "a↑" } ees'4-4_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "Dm" } f'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } f'8-1_\markup { \italic \bold "a↑" } c'4-2_\markup { \italic \bold "m↑" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Edim7 → A7" } c'4-2_\markup { \italic \bold "m↑" } des'4-3_\markup { \italic \bold "m↑>" } | \voiceOne d'4-4_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "D (Picardía)" } <a ges'>2_\markup { \tiny \italic \bold "P+a↑" } | \bar "|." } \new Voice { s2. | \voiceTwo r8 a,8\downbow des8-3\upbow e8-1\downbow g4-4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2\downbow^\markup { \tiny \italic "ap." } c4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo bes,4-1\downbow^\markup { \tiny \italic "ap." } a,2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g2.-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo bes,4-1\downbow^\markup { \tiny \italic "ap." } a,2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a\2>8 <c'\2>8 <d'\2>8 <f'\1>4 | <e'\1>2 <des'\2>4 | <d'\2>4 <a'\1>4 <g'\1>4 | <f'\1>4 <e'\1>8 <c'\2>8 <des'\2>4 | s8 <g'\1>8 <bes'\1>8 <g'\1>8 <ees'\2>4 | s8 <f'\1>8 <a'\1>8 <f'\1>8 <c'\2>4 | <e'\1>4 <c'\2>4 <des'\2>4 | <d'\2>4 <a\2 ges'\1>2 | \bar "|." } \new TabVoice { s2. | s8 <a,\4>8 <des\4>8 <e\3>8 <g\3>4 | <d\3>2 <c\4>4 | <bes,\4>4 <a,\4>2 | <g\3>2. | <d\3>2. | <bes,\4>4 <a,\4>2 | <d\3>2. | } >>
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
