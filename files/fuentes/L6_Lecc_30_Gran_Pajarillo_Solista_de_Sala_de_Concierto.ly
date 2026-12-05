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
      instrumentName = \markup { \bold \normalsize "30" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 84
        \key d \minor
        \time 6/8
        << \new Voice { \mark \markup { \box \bold \small "I. Llamado Z1" } \oneVoice d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } d''4-3\downbow^\markup { \box \tiny \bold "Z1" } e''8-4\downbow-> d''8-3\upbow c''8-1\downbow | \oneVoice bes'8-2\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Gm" } g'8)-1 ees'8-4\downbow <bes''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } g'8-1_\markup { \italic \bold "a↑" } | \oneVoice a,8\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "A7" } e8-1\downbow des'8-3_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "a↑!" } g'8-2\downbow e'8\upbow | \oneVoice d'8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } e'8_\markup { \italic \bold "c↑" } c'8-2_\markup { \italic \bold "m↑" } d4.\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "II. Duo Style + Rolls" } \voiceOne a'8-4\downbow^\markup { \sans \bold \small "Dm" } a'8-4\upbow a'8-4\downbow bes'8-4\upbow a'8-3\downbow a'8-3\upbow | \oneVoice d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } g8-1_\markup { \italic \bold "m↑" } ees'8-2_\markup { \italic \bold "a↑" } bes'8-2_\markup { \italic \bold "c↑>" } ees'8-2_\markup { \italic \bold "a↑" } g8-1_\markup { \italic \bold "m↑" } | \oneVoice bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb → A7" } c'8-3_\markup { \italic \bold "m↑" } <d c' f'>8\upbow-.->^\markup { \tiny \bold "ch" } a,8\downbow^\markup { \tiny \italic "ap." } des'4-3_\markup { \italic \bold "m↑!" } | \oneVoice d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } d4.\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "III. Hemiola y Coda" } \oneVoice <d' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Dm → C (3/4)" } <f' bes'>4_\markup { \tiny \italic \bold "P+a↑" } <d' c''>4_\markup { \tiny \italic \bold "P+a↑" } | \oneVoice <c' bes'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Bb → A7 (3/4)" } <c' a'>4_\markup { \tiny \italic \bold "P+a↑" } <des' a'>4_\markup { \tiny \italic \bold "P+a↑" } | \oneVoice d8-4\downbow^\markup { \sans \bold \small "Gm → A7 (6/8)" } c8-2\upbow bes,8-1\downbow a,8\upbow des8-3\downbow e8-1\upbow | \oneVoice d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → D (Picardía)" } d'8-4_\markup { \italic \bold "m↑" } ges'8-1_\markup { \italic \bold "a↑" } <d ges d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | \voiceTwo d4.\downbow^\markup { \tiny \italic "ap." } d4.-2_\markup { \tiny \bold "H izq." } | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        << \new TabVoice { <d\3>8 <d''\1>4 <e''\1>8 <d''\1>8 <c''\1>8 | <bes'\1>8( <g'\1>8) <ees'\2>8 <bes'\harmonic\1>4^\markup { \tiny "[18]" } <g'\1>8 | <a,\4>8 <e\3>8 <des'\2>8 <a'\1>8 <g'\1>8 <e'\1>8 | <d'\2>8 <e'\1>8 <c'\2>8 <d\3>4. | <a'\1>8 <a'\1>8 <a'\1>8 <bes'\1>8 <a'\1>8 <a'\1>8 | <d\4>8 <g\3>8 <ees'\2>8 <bes'\1>8 <ees'\2>8 <g\3>8 | <bes,\4>8 <c'\2>8 <d\3 c'\2 f'\1>8 <a,\4>8 <des'\2>4 | <d\3>8 <d'\harmonic\2>4^\markup { \tiny "[17]" } <d\3>4. | <d'\2 a'\1>4 <f'\2 bes'\1>4 <d'\2 c''\1>4 | <c'\2 bes'\1>4 <c'\2 a'\1>4 <des'\2 a'\1>4 | <d\4>8 <c\4>8 <bes,\4>8 <a,\4>8 <des\4>8 <e\3>8 | <d\3>8 <d'\2>8 <ges'\1>8 <d\4 ges\3 d'\2 a'\1>4. | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | <d\3>4. <d\4>4. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
