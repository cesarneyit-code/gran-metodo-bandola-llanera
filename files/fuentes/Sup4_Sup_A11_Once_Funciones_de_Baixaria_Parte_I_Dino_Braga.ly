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
      instrumentName = \markup { \bold \normalsize "A.11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \minor
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "1-2. Llamada" } \oneVoice a,8\downbow^\markup { \sans \bold \small "Dm" } b,8-1\upbow cis8-3\downbow d4\downbow^\markup { \tiny \italic "ap." } <a f'>8_\markup { \tiny \italic \bold "P+a↑" } | \mark \markup { \box \bold \small "3. Cromática" } \oneVoice e8-1\downbow^\markup { \sans \bold \small "D7/F# → Gm" } f8-2\upbow fis8-3\downbow g4-4\downbow^\markup { \tiny \italic "ap." } <d' bes'>8_\markup { \tiny \italic \bold "P+a↑" } | \mark \markup { \box \bold \small "4. A la 3ª" } \oneVoice a,8\downbow^\markup { \sans \bold \small "A7/C# → Dm" } d8-4\upbow cis4-3\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | \mark \markup { \box \bold \small "5. Arpegio" } \oneVoice bes,8-1\downbow^\markup { \sans \bold \small "Bb → A7" } d8\upbow f8-3\downbow a,4.\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "6. Contrapunto" } \voiceOne <a f'>4._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Dm → C" } <c' g'>4._\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <bes f'>4._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Bb → A7" } <cis' e'>4._\markup { \tiny \italic \bold "m+a↑" } | \oneVoice d8-4\downbow^\markup { \sans \bold \small "Gm → A7" } c8-2\upbow bes,8-1\downbow a,8\upbow cis4-3\downbow^\markup { \tiny \italic "ap." } | \oneVoice d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <d a f' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | \voiceTwo d4\downbow d8-3\downbow c4.-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo bes,4-1\downbow_\markup { \tiny \italic "ap." } c8-3\downbow a,4.\downbow_\markup { \tiny \italic "ap." } | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <a,\4>8 <b,\4>8 <cis\4>8 <d\3>4 <a\2 f'\1>8 | <e\3>8 <f\3>8 <fis\3>8 <g\3>4 <d'\2 bes'\1>8 | <a,\4>8 <d\4>8 <cis\4>4 <d\3>4 | <bes,\4>8 <d\3>8 <f\3>8 <a,\4>4. | <a\2 f'\1>4. <c'\2 g'\1>4. | <bes\2 f'\1>4. <cis'\2 e'\1>4. | <d\4>8 <c\4>8 <bes,\4>8 <a,\4>8 <cis\4>4 | <d\3>4 <d\4 a\3 f'\2 a'\1>2 | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | <d\3>4 <d\4>8 <c\4>4. | <bes,\4>4 <c\4>8 <a,\4>4. | s2. | s2. | } >>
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
