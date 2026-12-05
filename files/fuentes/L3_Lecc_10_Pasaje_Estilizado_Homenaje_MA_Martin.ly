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
      instrumentName = \markup { \bold \normalsize "10" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \major
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "A (Narrativo)" } \voiceOne r8^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Bm" } b8-1_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑>" } | \voiceOne r8^\markup { \sans \bold \small "Em" } a8_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "A7" } cis'4-3_\markup { \italic \bold "m↑" } a4_\markup { \italic \bold "m↑" } | \break \voiceOne r8^\markup { \sans \bold \small "D → D7 (I7)" } fis'8-1_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | \mark \markup { \box \bold \small "B (Alta)" } \voiceOne b'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G" } a'8-2_\markup { \italic \bold "a↑" } g'8-1_\markup { \italic \bold "a↑" } b'4-4_\markup { \italic \bold "c↑>" } | \voiceOne gis'4-3_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "E7 → A7" } fis'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } g'4-2_\markup { \italic \bold "c↑>" } | \voiceOne fis'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "D → Bm" } d'4-4_\markup { \italic \bold "m↑" } fis'4-1_\markup { \italic \bold "a↑" } | \break \voiceOne r8^\markup { \sans \bold \small "Em → A7" } e'8_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "a↑" } cis'4-3_\markup { \italic \bold "m↑>" } | \voiceOne fis'8-1\downbow^\markup { \sans \bold \small "D (Corte)" } e'8\upbow d'4-4_\markup { \italic \bold "m↑>" } <a fis'>4_\markup { \tiny \italic \bold "P+a↑" } | \bar "|." } \new Voice { \voiceTwo d2\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,2-1\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e2-1\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,4\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2-2\downbow^\markup { \tiny \italic "ap." } g4-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e4-1\downbow^\markup { \tiny \italic "ap." } a,2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } b,2-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e4-1\downbow^\markup { \tiny \italic "ap." } a,2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>4 | s8 <b\2>8 <fis'\1>8 <g'\1>8 <d'\2>4 | s8 <a\2>8 <e'\1>8 <g'\1>8 <fis'\1>4 | <e'\1>4 <cis'\2>4 <a\2>4 | s8 <fis'\1>8 <a'\1>4 <fis'\1>4 | <b'\1>4 <a'\1>8 <g'\1>8 <b'\1>4 | <gis'\1>4 <fis'\1>8 <e'\1>8 <g'\1>4 | <fis'\1>4 <d'\2>4 <fis'\1>4 | s8 <e'\1>8 <g'\1>8 <fis'\1>8 <cis'\2>4 | <fis'\1>8 <e'\1>8 <d'\2>4 <a\2 fis'\1>4 | \bar "|." } \new TabVoice { <d\3>2 <fis\3>4 | <b,\4>2 <fis\3>4 | <e\3>2 <b,\4>4 | <a,\4>4 <b,\4>4 <cis\4>4 | <d\3>2 <fis\3>4 | <d\4>2 <g\3>4 | <e\3>4 <a,\4>2 | <d\3>4 <b,\4>2 | <e\3>4 <a,\4>2 | <d\3>4 <a,\4>4 <d\3>4 | } >>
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
