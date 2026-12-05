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
      instrumentName = \markup { \bold \normalsize "12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 64
        \key a \minor
        \time 3/4
        << \new Voice { \voiceOne a,16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } a'8-4\downbow a'8-4\upbow g'8-2\downbow g'8-2\upbow | \voiceOne d16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } f'8-1\downbow f'8-1\upbow a'8-4\downbow a'8-4\upbow | \voiceOne b,16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7" } gis'16-3_\markup { \italic \bold "c↑" } gis'16-3_\markup { \italic \bold "a↑" } gis'16-3_\markup { \italic \bold "m↑" } gis'8-3\downbow gis'8-3\upbow e'8\downbow e'8\upbow | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } a'4-4_\markup { \italic \bold "c↑>" } c'4-2_\markup { \italic \bold "m↑" } | \break \voiceOne g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → F" } g'8-3_\markup { \italic \bold "c↑>" } g'8-3\downbow g'8-3\upbow f'8-1\downbow f'8-1\upbow | \voiceOne b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7" } e'8_\markup { \italic \bold "a↑" } gis'8-3\downbow gis'8-3\upbow fis'8-2\downbow e'8\upbow | \oneVoice d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → E7" } f'8-1_\markup { \italic \bold "a↑" } c'8-2_\markup { \italic \bold "m↑" } b,8-1\downbow^\markup { \tiny \italic "ap." } b8-1_\markup { \italic \bold "m↑" } gis'8-3_\markup { \italic \bold "c↑>" } | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } <a, e c' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { \voiceTwo s4 c4-2_\markup { \tiny \bold "H izq." } e4-1_\markup { \tiny \bold "H izq." } | \voiceTwo s4 f4-2_\markup { \tiny \bold "H izq." } f4-2_\markup { \tiny \bold "H izq." } | \voiceTwo s4 e4-1_\markup { \tiny \bold "H izq." } b,4-1_\markup { \tiny \bold "H izq." } | s2. | \voiceTwo s4 f2-2_\markup { \tiny \bold "H izq." } | \voiceTwo s4 e2-1_\markup { \tiny \bold "H izq." } | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <a,\4>16 <a'\1>16 <a'\1>16 <a'\1>16 <a'\1>8 <a'\1>8 <g'\1>8 <g'\1>8 | <d\3>16 <a'\1>16 <a'\1>16 <a'\1>16 <f'\1>8 <f'\1>8 <a'\1>8 <a'\1>8 | <b,\4>16 <gis'\1>16 <gis'\1>16 <gis'\1>16 <gis'\1>8 <gis'\1>8 <e'\1>8 <e'\1>8 | <a,\4>4 <a'\1>4 <c'\2>4 | <g\3>8 <g'\1>8 <g'\1>8 <g'\1>8 <f'\1>8 <f'\1>8 | <b,\4>8 <e'\1>8 <gis'\1>8 <gis'\1>8 <fis'\1>8 <e'\1>8 | <d\3>8 <f'\1>8 <c'\2>8 <b,\4>8 <b\2>8 <gis'\1>8 | <a,\4>4 <a,\4 e\3 c'\2 a'\1>2 | \bar "|." } \new TabVoice { s4 <c\4>4 <e\3>4 | s4 <f\3>4 <f\3>4 | s4 <e\3>4 <b,\4>4 | s2. | s4 <f\3>2 | s4 <e\3>2 | s2. | s2. | } >>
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
