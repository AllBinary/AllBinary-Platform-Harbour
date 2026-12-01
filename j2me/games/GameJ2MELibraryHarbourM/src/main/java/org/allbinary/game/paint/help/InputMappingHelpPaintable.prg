// Generated Code Do Not Modify
// package org.allbinary.game.paint.help
#include "hbclass.ch"

CREATE CLASS InputMappingHelpPaintable INHERIT HelpPaintable
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_commonSeps
   VAR f_stringUtil
   VAR f_basicColorFactory
   VAR f_NONE
   VAR f_EMPTY_STRING
   VAR f_gameInputMappingArray
   VAR f_keyMappingArray
   VAR f_actionBasicColor
   VAR f_inputBasicColorArray
   VAR f_selectedBasicColor
   VAR f_updateMyFontProperties
   METHOD initFields_InputMappingHelpPaintable()
   METHOD jinit_InputMappingHelpPaintable_3(l_gameInputMappingArray, l_backgroundBasicColor, l_basicColor)
   METHOD updateMeasurement_1(l_graphics)
   METHOD update_2(l_selectedGameKey, l_selectedInput)
   METHOD get_1(l_keyList)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS InputMappingHelpPaintable_jstatics
   VAR f_AND INIT e" and "
   VAR f_SEP INIT e", "
   VAR f_MORE_THAN_TWO_IN_LIST_AND INIT e", and "
   METHOD jclinit()
ENDCLASS

FUNCTION InputMappingHelpPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputMappingHelpPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputMappingHelpPaintable_jstatics
   RETURN Self

METHOD initFields_InputMappingHelpPaintable() CLASS InputMappingHelpPaintable
   InputMappingHelpPaintable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
    ::f_NONE := GameKeyFactory_jcls():getInstance_0():f_NONE
    ::f_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_keyMappingArray := JR_NewArray( 0, NIL )
    ::f_actionBasicColor := BasicColorUtil_jcls():getInstance_0():f_ZERO_ARRAY
    ::f_inputBasicColorArray := JR_NewArray2( 0, 0, NIL )
    ::f_updateMyFontProperties := UpdateMyFontProperties():jinit_UpdateMyFontProperties_0()
   RETURN Self

    
METHOD jinit_InputMappingHelpPaintable_3(l_gameInputMappingArray, l_backgroundBasicColor, l_basicColor) CLASS InputMappingHelpPaintable
        ::HelpPaintable:jinit_HelpPaintable_3( e"Input Mapping", l_backgroundBasicColor, l_basicColor )
        ::initFields_InputMappingHelpPaintable()
        Self:f_gameInputMappingArray := l_gameInputMappingArray
        ::update_2( Self:f_NONE, Self:f_NONE )
        IF ( ( JR_Eq( l_backgroundBasicColor, Self:f_basicColorFactory:f_WHITE ) ) .OR. ( JR_Eq( l_basicColor, Self:f_basicColorFactory:f_WHITE ) ) )
            Self:f_selectedBasicColor := Self:f_basicColorFactory:f_RED
        ELSE
            Self:f_selectedBasicColor := Self:f_basicColorFactory:f_WHITE
        ENDIF
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS InputMappingHelpPaintable
   LOCAL l_font, l_updateMyFontProperties, l_stringMaker, l_inputInfo, l_size, l_list, l_keyMappings, l_actionString, l_input, l_size2, l_index, jvforN73818, l_index2, jvforN74613
        l_font := l_graphics:getFont_0()
        l_updateMyFontProperties := UpdateMyFontProperties():jinit_UpdateMyFontProperties_0()
        l_updateMyFontProperties:f_charHeight := l_font:getHeight_0()
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_inputInfo := Self:f_inputInfo
        l_size := Len( l_inputInfo )
        l_updateMyFontProperties:f_actionStringArray := JR_NewArray( l_size, NIL )
        l_updateMyFontProperties:f_keymappingBeginWidthArray := JR_NewArray( l_size, 0 )
        l_updateMyFontProperties:f_actionStringDeltaXArray := JR_NewArray( l_size, 0 )
        l_updateMyFontProperties:f_inputDeltaXArray := JR_NewArray2( l_size, 0, 0 )
        l_updateMyFontProperties:f_sepArray := JR_NewArray2( l_size, 0, NIL )
        l_updateMyFontProperties:f_sepWidthArray := JR_NewArray2( l_size, 0, 0 )
        l_list := NIL
        l_keyMappings := NIL
        l_actionString := NIL
        l_input := NIL
        l_size2 := 0
        l_index := 0
        jvforN73818 := .T.
        DO WHILE IIF( jvforN73818, ( jvforN73818 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_list := Self:f_keyMappingArray[ l_index + 1 ]
            l_keyMappings := ::get_1( l_list )
            l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
            l_actionString := l_stringMaker:append_1( l_inputInfo[ l_index + 1 ] ):append_1( ::f_commonSeps:f_COLON ):append_1( ::f_commonSeps:f_SPACE ):append_1( ::f_commonSeps:f_SPACE ):toString_0()
            l_updateMyFontProperties:f_actionStringArray[ l_index + 1 ] := l_actionString
            l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
            l_updateMyFontProperties:f_keymappingBeginWidthArray[ l_index + 1 ] := (hb_bitShift( l_font:stringWidth_1( l_stringMaker:append_1( l_updateMyFontProperties:f_actionStringArray[ l_index + 1 ] ):append_1( l_keyMappings ):toString_0() ), - hb_bitAnd( 1, 31 ) ))
            l_updateMyFontProperties:f_actionStringDeltaXArray[ l_index + 1 ] := l_font:stringWidth_1( l_actionString )
            l_size2 := l_list:size_0()
            l_updateMyFontProperties:f_inputDeltaXArray[ l_index + 1 ] := JR_NewArray( l_size2, 0 )
            l_updateMyFontProperties:f_sepArray[ l_index + 1 ] := JR_NewArray( l_size2, NIL )
            l_updateMyFontProperties:f_sepWidthArray[ l_index + 1 ] := JR_NewArray( l_size2, 0 )
            l_index2 := 0
            jvforN74613 := .T.
            DO WHILE IIF( jvforN74613, ( jvforN74613 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size2 ) )
                l_input := l_list:f_objectArray[ l_index2 + 1 ]
                l_updateMyFontProperties:f_inputDeltaXArray[ l_index + 1 ][ l_index2 + 1 ] := l_font:stringWidth_1( l_input:getName_0() )
                l_updateMyFontProperties:f_sepArray[ l_index + 1 ][ l_index2 + 1 ] := ::f_EMPTY_STRING
                IF ( JR_I32( l_index2 + 1 ) < l_list:size_0() )
                    IF ( l_list:size_0() == 2 )
                        l_updateMyFontProperties:f_sepArray[ l_index + 1 ][ l_index2 + 1 ] := InputMappingHelpPaintable_jcls():f_AND
                    ELSE
                        IF ( JR_I32( l_index2 + 2 ) == l_list:size_0() )
                            l_updateMyFontProperties:f_sepArray[ l_index + 1 ][ l_index2 + 1 ] := InputMappingHelpPaintable_jcls():f_MORE_THAN_TWO_IN_LIST_AND
                        ELSE
                            l_updateMyFontProperties:f_sepArray[ l_index + 1 ][ l_index2 + 1 ] := InputMappingHelpPaintable_jcls():f_SEP
                        ENDIF
                    ENDIF
                ENDIF
                IF ( ! JR_Eq( l_updateMyFontProperties:f_sepArray[ l_index + 1 ][ l_index2 + 1 ], ::f_EMPTY_STRING ) )
                    l_updateMyFontProperties:f_sepWidthArray[ l_index + 1 ][ l_index2 + 1 ] := l_font:stringWidth_1( l_updateMyFontProperties:f_sepArray[ l_index + 1 ][ l_index2 + 1 ] )
                ENDIF
            ENDDO
        ENDDO
        Self:f_updateMyFontProperties := l_updateMyFontProperties
        ::HelpPaintable:updateMeasurement_1( l_graphics )
    RETURN NIL

    
METHOD update_2(l_selectedGameKey, l_selectedInput) CLASS InputMappingHelpPaintable
   LOCAL l_stringMaker, l_gameKeyMapping, l_size, l_keyInfo, l_keyMappingArray, l_actionBasicColor, l_inputBasicColorArray, l_gameInputMapping, l_gameKey, l_list, l_index, jvforN76301, l_size2, l_index2, jvforN76529, l_indexOfSelectedInput
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        Self:f_logUtil:putF_3( l_stringMaker:append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( e"selected GameKey: " ):append_1( Self:f_stringUtil:toString_1( l_selectedGameKey ) ):append_1( e" Input: " ):append_1( Self:f_stringUtil:toString_1( l_selectedInput ) ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
        l_gameKeyMapping := PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0()
        l_size := Len( Self:f_gameInputMappingArray )
        l_keyInfo := JR_NewArray( l_size, NIL )
        l_keyMappingArray := JR_NewArray( l_size, NIL )
        l_actionBasicColor := JR_NewArray( l_size, NIL )
        l_inputBasicColorArray := JR_NewArray( l_size, NIL )
        l_gameInputMapping := NIL
        l_gameKey := NIL
        l_list := NIL
        l_index := 0
        jvforN76301 := .T.
        DO WHILE IIF( jvforN76301, ( jvforN76301 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_gameInputMapping := Self:f_gameInputMappingArray[ l_index + 1 ]
            l_gameKey := l_gameInputMapping:getGameKey_0()
            l_list := l_gameKeyMapping:getInputMapping_0():getMappedInput_1( l_gameKey )
            l_size2 := l_list:size_0()
            l_inputBasicColorArray[ l_index + 1 ] := JR_NewArray( l_size2, NIL )
            l_index2 := 0
            jvforN76529 := .T.
            DO WHILE IIF( jvforN76529, ( jvforN76529 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size2 ) )
                l_inputBasicColorArray[ l_index + 1 ][ l_index2 + 1 ] := Self:f_basicColor
            ENDDO
            IF ( JR_Eq( l_gameKey, l_selectedGameKey ) )
                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                Self:f_logUtil:putF_3( l_stringMaker:append_1( e"Found: selected GameKey: " ):append_1( Self:f_stringUtil:toString_1( l_selectedGameKey ) ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
                l_actionBasicColor[ l_index + 1 ] := Self:f_selectedBasicColor
                l_indexOfSelectedInput := l_list:indexOf_1( l_selectedInput )
                IF ( l_indexOfSelectedInput >= 0 )
                    l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                    Self:f_logUtil:putF_3( l_stringMaker:append_1( e"Found: selected Input: " ):append_1( Self:f_stringUtil:toString_1( l_selectedInput ) ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
                    l_inputBasicColorArray[ l_index + 1 ][ l_indexOfSelectedInput + 1 ] := Self:f_selectedBasicColor
                ENDIF
            ELSE
                l_actionBasicColor[ l_index + 1 ] := Self:f_basicColor
            ENDIF
            l_keyInfo[ l_index + 1 ] := l_gameInputMapping:getName_0()
            l_keyMappingArray[ l_index + 1 ] := l_list
        ENDDO
        Self:f_keyMappingArray := l_keyMappingArray
        Self:f_actionBasicColor := l_actionBasicColor
        Self:f_inputBasicColorArray := l_inputBasicColorArray
        ::HelpPaintable:setInputInfoP_1( l_keyInfo )
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD get_1(l_keyList) CLASS InputMappingHelpPaintable
   LOCAL l_stringBuffer, l_key, l_size, l_index, jvforN77719
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_key := NIL
        l_size := l_keyList:size_0()
        l_index := 0
        jvforN77719 := .T.
        DO WHILE IIF( jvforN77719, ( jvforN77719 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_key := l_keyList:f_objectArray[ l_index + 1 ]
            l_stringBuffer:append_1( l_key:getName_0() )
            IF ( JR_I32( l_index + 1 ) < l_keyList:size_0() )
                IF ( l_keyList:size_0() == 2 )
                    l_stringBuffer:append_1( InputMappingHelpPaintable_jcls():f_AND )
                ELSE
                    IF ( JR_I32( l_index + 2 ) == l_keyList:size_0() )
                        l_stringBuffer:append_1( InputMappingHelpPaintable_jcls():f_MORE_THAN_TWO_IN_LIST_AND )
                    ELSE
                        l_stringBuffer:append_1( InputMappingHelpPaintable_jcls():f_SEP )
                    ENDIF
                ENDIF
            ENDIF
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD paint_1(l_graphics) CLASS InputMappingHelpPaintable
   LOCAL l_halfWidth, l_inputInfo, l_size, l_y, l_deltaX, l_size2, l_actionString, l_input, l_list, l_sep, l_beginWidth, l_index, jvforN78754, l_index2, jvforN79216
        Self:f_myFontProcessor:process_1( l_graphics )
        l_halfWidth := Self:f_displayInfo:getLastHalfWidth_0()
        l_graphics:setColor_1( Self:f_basicColor:intValue_0() )
        l_graphics:drawString_4( Self:f_title, ( l_halfWidth - Self:f_titleBeginWidth ), Self:f_updateMyFontProperties:f_charHeight, Self:f_anchor )
        l_inputInfo := Self:f_inputInfo
        l_size := Len( l_inputInfo )
        l_y := 0
        l_deltaX := 0
        l_size2 := 0
        l_actionString := NIL
        l_input := NIL
        l_list := NIL
        l_sep := NIL
        l_beginWidth := 0
        l_index := 0
        jvforN78754 := .T.
        DO WHILE IIF( jvforN78754, ( jvforN78754 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_y := JR_I32( (JR_I32( l_index + 3 )) * Self:f_updateMyFontProperties:f_charHeight )
            l_deltaX := 0
            l_list := Self:f_keyMappingArray[ l_index + 1 ]
            l_size2 := l_list:size_0()
            l_beginWidth := Self:f_updateMyFontProperties:f_keymappingBeginWidthArray[ l_index + 1 ]
            l_graphics:setColor_1( Self:f_actionBasicColor[ l_index + 1 ]:intValue_0() )
            l_actionString := Self:f_updateMyFontProperties:f_actionStringArray[ l_index + 1 ]
            l_graphics:drawString_4( l_actionString, JR_I32( JR_I32( l_halfWidth - l_beginWidth ) + l_deltaX ), l_y, Self:f_anchor )
            l_deltaX := JR_I32( l_deltaX + Self:f_updateMyFontProperties:f_actionStringDeltaXArray[ l_index + 1 ] )
            l_index2 := 0
            jvforN79216 := .T.
            DO WHILE IIF( jvforN79216, ( jvforN79216 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size2 ) )
                l_input := l_list:f_objectArray[ l_index2 + 1 ]
                l_graphics:setColor_1( Self:f_inputBasicColorArray[ l_index + 1 ][ l_index2 + 1 ]:intValue_0() )
                l_graphics:drawString_4( l_input:getName_0(), JR_I32( JR_I32( l_halfWidth - l_beginWidth ) + l_deltaX ), l_y, Self:f_anchor )
                l_deltaX := JR_I32( l_deltaX + Self:f_updateMyFontProperties:f_inputDeltaXArray[ l_index + 1 ][ l_index2 + 1 ] )
                l_sep := Self:f_updateMyFontProperties:f_sepArray[ l_index + 1 ][ l_index2 + 1 ]
                l_graphics:setColor_1( Self:f_basicColor:intValue_0() )
                l_graphics:drawString_4( l_sep, JR_I32( JR_I32( l_halfWidth - l_beginWidth ) + l_deltaX ), l_y, Self:f_anchor )
                l_deltaX := JR_I32( l_deltaX + Self:f_updateMyFontProperties:f_sepWidthArray[ l_index + 1 ][ l_index2 + 1 ] )
            ENDDO
        ENDDO
    RETURN NIL



