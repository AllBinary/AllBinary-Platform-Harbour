// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS MultiSelectPaintable INHERIT SelectionHudPaintable
   VAR f_rootNameList
   VAR f_totalCharArray
   VAR f_rootNamesString
   VAR f_TOTAL
   VAR f_backgroundColor INIT 0
   VAR f_totalWidth INIT 0
   VAR f_textLine2Y INIT 0
   METHOD initFields_MultiSelectPaintable()
   METHOD jinit_MultiSelectPaintable_0()
   METHOD updateMeasurement_1(l_graphics)
   METHOD update_1(l_list)
   METHOD clear_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS MultiSelectPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultiSelectPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultiSelectPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultiSelectPaintable_jstatics
   RETURN Self

METHOD initFields_MultiSelectPaintable() CLASS MultiSelectPaintable
   MultiSelectPaintable_jcls()
    ::f_rootNameList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_totalCharArray := NullUtil_jcls():getInstance_0():f_NULL_CHAR_ARRAY
    ::f_rootNamesString := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_TOTAL := e"Total Selected: "
    ::f_backgroundColor := BasicColorFactory_jcls():getInstance_0():f_GREY:intValue_0()
   RETURN Self

    
METHOD jinit_MultiSelectPaintable_0() CLASS MultiSelectPaintable
   ::SelectionHudPaintable:jinit_SelectionHudPaintable_0()
   ::initFields_MultiSelectPaintable()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS MultiSelectPaintable
   LOCAL l_font
        ::SelectionHudPaintable:updateMeasurement_1( l_graphics )
        l_font := l_graphics:getFont_0()
        Self:f_totalWidth := l_font:stringWidth_1( Self:f_TOTAL )
        Self:f_textLine2Y := (( Self:f_y + l_font:getHeight_0() ))
    RETURN NIL

    
METHOD update_1(l_list) CLASS MultiSelectPaintable
   LOCAL l_size, l_index, jvforN77810, l_rtsLayer, l_COMMA_SEP, l_stringBuffer, jvforN78167, l_rootName
        ::clear_0()
        l_size := l_list:size_0()
        Self:f_totalCharArray := ::getPrimitiveLongUtil_0():getCharArray_1( l_size )
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN77810 := .T.
        DO WHILE IIF( jvforN77810, ( jvforN77810 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_rtsLayer := l_list:get_1( l_index )
            IF ( ! Self:f_rootNameList:contains_1( l_rtsLayer:getRootName_0() ) )
                Self:f_rootNameList:add_1( l_rtsLayer:getRootName_0() )
            ENDIF
        ENDDO
        l_COMMA_SEP := CommonSeps_jcls():getInstance_0():f_COMMA_SEP
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_index := JR_I32( Self:f_rootNameList:size_0() - 1 )
        jvforN78167 := .T.
        DO WHILE IIF( jvforN78167, ( jvforN78167 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_rootName := Self:f_rootNameList:get_1( l_index )
            l_stringBuffer:append_1( l_rootName )
            IF ( l_index != 0 )
                l_stringBuffer:append_1( l_COMMA_SEP )
            ENDIF
        ENDDO
        Self:f_rootNamesString := l_stringBuffer:toString_0()
    RETURN NIL

    
METHOD clear_0() CLASS MultiSelectPaintable
        Self:f_rootNameList:clear_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS MultiSelectPaintable
        l_graphics:setColor_1( Self:f_backgroundColor )
        l_graphics:drawRect_4( ::getX_0(), Self:f_y, ::getWidth_0(), ::getHeight_0() )
        l_graphics:setColor_1( ::getColor_0() )
        l_graphics:drawString_4( Self:f_TOTAL, Self:f_textX, Self:f_y, 0 )
        l_graphics:drawChars_6( Self:f_totalCharArray, 0, ::getPrimitiveLongUtil_0():getCurrentTotalDigits_0(), ( Self:f_textX + Self:f_totalWidth ), Self:f_y, 0 )
        l_graphics:drawString_4( Self:f_rootNamesString, Self:f_textX, Self:f_textLine2Y, 0 )
    RETURN NIL



