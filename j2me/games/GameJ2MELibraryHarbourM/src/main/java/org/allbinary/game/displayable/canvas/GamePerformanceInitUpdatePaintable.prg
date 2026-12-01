// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GamePerformanceInitUpdatePaintable INHERIT InitUpdatePaintable
   VAR f_halfHeight INIT 0
   VAR f_yArray
   VAR f_myFontProcessor
   VAR f_baseRefreshHelperCharArray
   VAR f_defaultStringWidth INIT 0
   VAR f_RED INIT 0
   MESSAGE initFields_GamePerformanceInitUp_4e5731a772 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GamePerformanceInitUpdatePaintable_0 METHOD jm2()
   METHOD updateMeasurement_1(l_graphics)
   METHOD init_0()
   METHOD update_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS GamePerformanceInitUpdatePaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GamePerformanceInitUpdatePaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GamePerformanceInitUpdatePaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GamePerformanceInitUpdatePaintable_jstatics
   RETURN Self

METHOD jm1() CLASS GamePerformanceInitUpdatePaintable
   GamePerformanceInitUpdatePaintable_jcls()
    ::f_halfHeight := DisplayInfoSingleton_jcls():getInstance_0():getLastHalfHeight_0()
    ::f_yArray := { JR_I32( Self:f_halfHeight + 30 ), JR_I32( Self:f_halfHeight + 30 ), JR_I32( JR_I32( Self:f_halfHeight + 30 ) + 15 ), JR_I32( JR_I32( Self:f_halfHeight + 30 ) + 15 ), JR_I32( JR_I32( Self:f_halfHeight + 30 ) + 30 ), JR_I32( JR_I32( Self:f_halfHeight + 30 ) + 30 ), JR_I32( JR_I32( Self:f_halfHeight + 30 ) + 45 ), JR_I32( JR_I32( Self:f_halfHeight + 30 ) + 45 ) }
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_baseRefreshHelperCharArray := JR_NewArray2( 0, 0, 0 )
    ::f_RED := BasicColorFactory_jcls():getInstance_0():f_RED:intValue_0()
   RETURN Self

METHOD jifaces() CLASS GamePerformanceInitUpdatePaintable
   RETURN " UpdateMyFontInterface " + ::InitUpdatePaintable:jifaces()

METHOD jm2() CLASS GamePerformanceInitUpdatePaintable
   ::InitUpdatePaintable:jinit_InitUpdatePaintable_0()
   ::initFields_GamePerformanceInitUp_4e5731a772()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS GamePerformanceInitUpdatePaintable
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_defaultStringWidth := MyFontProcessor_jcls():defaultStringWidth_2( l_font, 2 )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD init_0() CLASS GamePerformanceInitUpdatePaintable
    RETURN NIL

    
METHOD update_0() CLASS GamePerformanceInitUpdatePaintable
        Self:f_baseRefreshHelperCharArray := GameStatisticsFactory_jcls():getInstance_0():to2DCharArray_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS GamePerformanceInitUpdatePaintable
   LOCAL l_charArray, l_charArray2, l_size2, l_size3, l_size, l_index, jvforN71247
        Self:f_myFontProcessor:process_1( l_graphics )
        l_graphics:setColor_1( Self:f_RED )
        l_charArray := NIL
        l_charArray2 := NIL
        l_size2 := 0
        l_size3 := 0
        l_size := JR_I32( Len( Self:f_baseRefreshHelperCharArray ) - 2 )
        l_index := l_size
        jvforN71247 := .T.
        DO WHILE IIF( jvforN71247, ( jvforN71247 := .F., .T. ), ( l_index := JR_I32( l_index - 2 ), .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_charArray := Self:f_baseRefreshHelperCharArray[ l_index + 1 ]
            l_charArray2 := Self:f_baseRefreshHelperCharArray[ JR_I32( l_index + 1 ) + 1 ]
            l_size2 := Len( l_charArray )
            l_size3 := Len( l_charArray2 )
            l_graphics:drawChars_6( l_charArray, 0, l_size2, 0, Self:f_yArray[ l_index + 1 ], 0 )
            l_graphics:drawChars_6( l_charArray2, 0, l_size3, JR_I32( l_size2 * Self:f_defaultStringWidth ), Self:f_yArray[ JR_I32( l_index + 1 ) + 1 ], 0 )
        ENDDO
    RETURN NIL



