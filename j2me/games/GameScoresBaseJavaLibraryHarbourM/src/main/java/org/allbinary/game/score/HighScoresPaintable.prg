// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresPaintable INHERIT Paintable
   VAR f_displayInfoSingleton
   VAR f_myFontProcessor
   VAR f_basicColor
   VAR f_highScores
   VAR f_anchor INIT 0
   VAR f_charHeight INIT 0
   METHOD initFields_HighScoresPaintable()
   METHOD jifaces()
   METHOD jinit_HighScoresPaintable_0()
   METHOD updateMeasurement_1(l_graphics)
   METHOD onEvent_1(l_eventObject)
   METHOD paint_1(l_graphics)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
   METHOD setHighScores_1(l_highScores)
ENDCLASS

CREATE CLASS HighScoresPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresPaintable_jstatics
   RETURN Self

METHOD initFields_HighScoresPaintable() CLASS HighScoresPaintable
   HighScoresPaintable_jcls()
    ::f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_WHITE
    ::f_highScores := NullHighScoresSingletonFactory_jcls():getInstance_0()
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

METHOD jifaces() CLASS HighScoresPaintable
   RETURN " ColorChangeListener UpdateMyFontInterface " + ::Paintable:jifaces()

    
METHOD jinit_HighScoresPaintable_0() CLASS HighScoresPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_HighScoresPaintable()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS HighScoresPaintable
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_charHeight := l_font:getHeight_0()
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS HighScoresPaintable
   LOCAL l_colorChangeEvent
        l_colorChangeEvent := l_eventObject
        Self:f_basicColor := l_colorChangeEvent:getBasicColorP_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS HighScoresPaintable
   LOCAL l_width, l_height, l_heading, l_topScoresWidth, l_charHeight, l_columnTwoHeading, l_columnTwoHeadingWidth, l_index, l_largestSecondColumnWidth, l_list, l_size, l_vectorIndex, l_highScore, l_nextScoreWidth
        Self:f_myFontProcessor:process_1( l_graphics )
        l_width := Self:f_displayInfoSingleton:getLastWidth_0()
        l_height := Self:f_displayInfoSingleton:getLastHeight_0()
        l_graphics:setColor_1( ::getBasicColorP_0():intValue_0() )
        l_heading := Self:f_highScores:getHeading_0()
        l_topScoresWidth := (hb_bitShift( l_graphics:getFont_0():stringWidth_1( l_heading ), - hb_bitAnd( 1, 31 ) ))
        l_charHeight := Self:f_charHeight
        l_graphics:drawString_4( l_heading, JR_I32( (hb_bitShift( l_width, - hb_bitAnd( 1, 31 ) )) - l_topScoresWidth ), l_charHeight, Self:f_anchor )
        l_graphics:drawString_4( Self:f_highScores:getColumnOneHeading_0(), 10, JR_I32( l_charHeight * 3 ), Self:f_anchor )
        l_columnTwoHeading := Self:f_highScores:getColumnTwoHeading_0()
        l_columnTwoHeadingWidth := l_graphics:getFont_0():stringWidth_1( l_columnTwoHeading )
        l_graphics:drawString_4( l_columnTwoHeading, JR_I32( JR_I32( l_width - 10 ) - l_columnTwoHeadingWidth ), JR_I32( l_charHeight * 3 ), Self:f_anchor )
        l_index := 4
        l_largestSecondColumnWidth := l_columnTwoHeadingWidth
        l_list := Self:f_highScores:getList_0()
        l_size := l_list:size_0()
        l_vectorIndex := 0
        l_highScore := NIL
        DO WHILE ( ( l_vectorIndex < l_size ) .AND. ( JR_I32( l_charHeight * l_index ) < JR_I32( l_height - (JR_I32( l_charHeight * 2 )) ) ) )
            l_highScore := l_list:f_objectArray[ l_vectorIndex + 1 ]
            l_nextScoreWidth := l_graphics:getFont_0():stringWidth_1( l_highScore:getScoreString_0() )
            IF ( l_nextScoreWidth > l_largestSecondColumnWidth )
                l_largestSecondColumnWidth := l_nextScoreWidth
            ENDIF
            l_vectorIndex++
        ENDDO
        l_vectorIndex := 0
        DO WHILE ( ( l_vectorIndex < l_size ) .AND. ( JR_I32( l_charHeight * l_index ) < JR_I32( l_height - (JR_I32( l_charHeight * 2 )) ) ) )
            l_highScore := l_list:f_objectArray[ l_vectorIndex + 1 ]
            l_graphics:drawString_4( l_highScore:getName_0(), 10, JR_I32( l_charHeight * l_index ), Self:f_anchor )
            l_graphics:drawString_4( l_highScore:getScoreString_0(), JR_I32( JR_I32( l_width - 10 ) - l_largestSecondColumnWidth ), JR_I32( l_charHeight * l_index ), Self:f_anchor )
            l_index++
            l_vectorIndex++
        ENDDO
    RETURN NIL

    
METHOD setBasicColorP_1(l_basicColor) CLASS HighScoresPaintable
        Self:f_basicColor := l_basicColor
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS HighScoresPaintable
        RETURN Self:f_basicColor

    
METHOD setHighScores_1(l_highScores) CLASS HighScoresPaintable
        Self:f_highScores := l_highScores
    RETURN NIL



