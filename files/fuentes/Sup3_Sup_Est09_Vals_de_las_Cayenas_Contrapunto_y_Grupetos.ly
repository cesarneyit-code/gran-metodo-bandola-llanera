\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "IX" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key a \major
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "Cantabile" } \voiceOne r8^\markup { \sans \bold \small "A" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } gis'4-3\turn | \voiceOne fis'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "F#m7" } a'4-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Bm7" } b8-1_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } gis'8-3_\markup { \italic \bold "a↑" } b'4-4_\markup { \italic \bold "c↑>" } | \voiceOne a'4-4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "E7" } gis'4-3\trill e'4_\markup { \italic \bold "a↑" } | \break \oneVoice a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A → A7" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "a↑>" } a'4-4_\markup { \italic \bold "c↑>" } | \oneVoice <d' a'>4._\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → Dm6" } <b f'>4._\markup { \tiny \italic \bold "P+a↑" } | \oneVoice e8-1\downbow^\markup { \sans \bold \small "A/E → F#7" } cis'8-3_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } <fis cis' fis'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \oneVoice b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm7 → E7" } fis'8-1_\markup { \italic \bold "a↑" } d'8-4_\markup { \italic \bold "m↑" } b,8-1\downbow^\markup { \tiny \italic "ap." } gis'4-3_\markup { \italic \bold "c↑>" } | \break \oneVoice a,8\downbow^\markup { \sans \bold \small "A (Rolls)" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } cis'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } | \oneVoice d8\downbow^\markup { \sans \bold \small "D → B7" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <b, dis b fis'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \oneVoice \tuplet 3/2 { gis'8-3\downbow^\markup { \sans \bold \small "E7" } fis'8-1\upbow e'8\downbow } cis'4-3\downbow b4-1\downbow | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <a, e cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo fis2-3\downbow_\markup { \tiny \italic "ap." } cis4-3\downbow_\markup { \tiny \italic "ap." } | \voiceTwo b,2-1\downbow_\markup { \tiny \italic "ap." } fis4-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo e4-1\downbow_\markup { \tiny \italic "ap." } cis4-2\downbow_\markup { \tiny \italic "ap." } b,4-1\downbow_\markup { \tiny \italic "ap." } | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <cis'\2>8 <e'\1>8 <a'\1>8 <gis'\1>4 | <fis'\1>4 <a'\1>4 <fis'\1>4 | s8 <b\2>8 <fis'\1>8 <gis'\1>8 <b'\1>4 | <a'\1>4 <gis'\1>4 <e'\1>4 | <a,\4>8 <cis'\2>8 <e'\1>8 <g'\1>8 <a'\1>4 | <d'\2 a'\1>4. <b\2 f'\1>4. | <e\3>8 <cis'\2>8 <a'\1>8 <fis\3 cis'\2 fis'\1>4. | <b,\4>8 <fis'\1>8 <d'\2>8 <b,\4>8 <gis'\1>4 | <a,\4>8 <e\3>8 <cis'\2>8 <a'\1>8 <cis'\2>8 <e\3>8 | <d\3>8 <d'\2>8 <fis'\1>8 <b,\4 dis\3 b\2 fis'\1>4. | \tuplet 3/2 { <gis'\1>8 <fis'\1>8 <e'\1>8 } <cis'\2>4 <b\2>4 | <a,\4>4 <a,\4 e\3 cis'\2 a'\1>2 | \bar "|." } \new TabVoice { <a,\4>2. | <fis\3>2 <cis\4>4 | <b,\4>2 <fis\3>4 | <e\3>4 <cis\4>4 <b,\4>4 | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
