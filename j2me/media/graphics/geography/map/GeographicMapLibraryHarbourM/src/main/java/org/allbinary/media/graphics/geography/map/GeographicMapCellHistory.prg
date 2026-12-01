// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCellHistory INHERIT JObject
   VAR f_logUtil
   VAR f_booleanFactory
   VAR f_list
   VAR f_visitedList
   VAR f_MISSED_INFO
   VAR f_animation
   VAR f_myFontProcessor
   VAR f_totalVisited INIT 0
   VAR f_halfWidth INIT 0
   VAR f_fontHeight INIT 0
   VAR f_RED INIT 0
   METHOD initFields_GeographicMapCellHistory()
   METHOD jifaces()
   METHOD jinit_GeographicMapCellHistory_0()
   METHOD updateMeasurement_1(l_graphics)
   METHOD getTotalVisited_0()
   METHOD getTotalNotVisited_0()
   METHOD getSize_0()
   METHOD trackAll_1(l_list)
   METHOD track_1(l_geographicMapCellPosition)
   METHOD getTracked_0()
   METHOD getVisited_0()
   METHOD getAfterIfNotLast_1(l_geographicMapCellPosition)
   METHOD getFirstUnvisited_0()
   METHOD getFirstUnvisitedIndex_0()
   METHOD getInPathButNotTracked_1(l_pathList)
   METHOD isVisited_1(l_geographicMapCellPosition)
   METHOD visit_1(l_geographicMapCellPosition)
   METHOD isAllVisited_0()
   METHOD isAllVisited2_0()
   METHOD isPortionVisited_1(l_basicDecimal)
   METHOD reset_0()
   METHOD paintNotVisitedRelativeToPoint_3(l_graphics, l_tiledLayer, l_point)
   METHOD paintNotVisited_2(l_graphics, l_geographicMapInterface)
   METHOD init_0()
ENDCLASS

CREATE CLASS GeographicMapCellHistory_jstatics
   VAR f_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellHistory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellHistory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellHistory_jstatics
    ::f_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY := JR_NewArray( 0, NIL )
   RETURN Self

METHOD initFields_GeographicMapCellHistory() CLASS GeographicMapCellHistory
   GeographicMapCellHistory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_booleanFactory := BooleanFactory_jcls():getInstance_0()
    ::f_MISSED_INFO := e"Missed"
    ::f_animation := TextAnimation():jinit_TextAnimation_2( Self:f_MISSED_INFO, AnimationBehavior_jcls():getInstance_0() )
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_halfWidth := 0
    ::f_fontHeight := 0
    ::f_RED := BasicColorFactory_jcls():getInstance_0():f_RED:intValue_0()
   RETURN Self

METHOD jifaces() CLASS GeographicMapCellHistory
   RETURN " UpdateMyFontInterface " + ::JObject:jifaces()

    
METHOD jinit_GeographicMapCellHistory_0() CLASS GeographicMapCellHistory
   ::JObject:jinit_JObject_0()
   ::initFields_GeographicMapCellHistory()
        Self:f_list := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_visitedList := BasicArrayListD():jinit_BasicArrayListD_0()
        ::init_0()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS GeographicMapCellHistory
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_fontHeight := l_font:getHeight_0()
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD getTotalVisited_0() CLASS GeographicMapCellHistory
        RETURN Self:f_totalVisited

    
METHOD getTotalNotVisited_0() CLASS GeographicMapCellHistory
        RETURN JR_I32( ::getSize_0() - Self:f_totalVisited )

    
METHOD getSize_0() CLASS GeographicMapCellHistory
        RETURN Self:f_list:size_0()

    
METHOD trackAll_1(l_list) CLASS GeographicMapCellHistory
   LOCAL l_size, l_geographicMapCellPosition, l_index, jvforN74064
        l_size := l_list:size_0()
        Self:f_list:ensureCapacity_1( l_size )
        Self:f_visitedList:ensureCapacity_1( l_size )
        l_geographicMapCellPosition := NIL
        l_index := 0
        jvforN74064 := .T.
        DO WHILE IIF( jvforN74064, ( jvforN74064 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_geographicMapCellPosition := l_list:get_1( l_index )
            ::track_1( l_geographicMapCellPosition )
        ENDDO
    RETURN NIL

    
METHOD track_1(l_geographicMapCellPosition) CLASS GeographicMapCellHistory
        IF ( ! Self:f_list:contains_1( l_geographicMapCellPosition ) )
            Self:f_list:add_1( l_geographicMapCellPosition )
            Self:f_visitedList:add_1( Self:f_booleanFactory:f_FALSE )
        ENDIF
    RETURN NIL

    
METHOD getTracked_0() CLASS GeographicMapCellHistory
        RETURN Self:f_list

    
METHOD getVisited_0() CLASS GeographicMapCellHistory
        RETURN Self:f_visitedList

    
METHOD getAfterIfNotLast_1(l_geographicMapCellPosition) CLASS GeographicMapCellHistory
   LOCAL l_localList, l_index
        l_localList := Self:f_list
        l_index := l_localList:indexOf_1( l_geographicMapCellPosition )
        IF ( l_localList:size_0() > JR_I32( l_index + 1 ) )
            RETURN l_localList:get_1( JR_I32( l_index + 1 ) )
        ENDIF
        RETURN l_geographicMapCellPosition

    
METHOD getFirstUnvisited_0() CLASS GeographicMapCellHistory
   LOCAL l_localList, l_localVisitedList, l_size, l_value, l_index, jvforN74980
        l_localList := Self:f_list
        l_localVisitedList := Self:f_visitedList
        l_size := l_localVisitedList:size_0()
        l_value := NIL
        l_index := 0
        jvforN74980 := .T.
        DO WHILE IIF( jvforN74980, ( jvforN74980 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_value := Self:f_visitedList:get_1( l_index )
            IF ( JR_Eq( l_value, Self:f_booleanFactory:f_FALSE ) )
                RETURN l_localList:get_1( l_index )
            ENDIF
        ENDDO
        RETURN l_localList:get_1( 0 )

    
METHOD getFirstUnvisitedIndex_0() CLASS GeographicMapCellHistory
   LOCAL l_localVisitedList, l_size, l_value, l_index, jvforN75373
        l_localVisitedList := Self:f_visitedList
        l_size := l_localVisitedList:size_0()
        l_value := NIL
        l_index := 0
        jvforN75373 := .T.
        DO WHILE IIF( jvforN75373, ( jvforN75373 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_value := Self:f_visitedList:get_1( l_index )
            IF ( JR_Eq( l_value, Self:f_booleanFactory:f_FALSE ) )
                RETURN l_index
            ENDIF
        ENDDO
        RETURN 0

    
METHOD getInPathButNotTracked_1(l_pathList) CLASS GeographicMapCellHistory
   LOCAL l_inPathButNotTrackedList, l_localList, l_size, l_geographicMapCellPosition, l_index, jvforN75760
        l_inPathButNotTrackedList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_localList := Self:f_list
        l_size := l_pathList:size_0()
        l_geographicMapCellPosition := NIL
        l_index := 0
        jvforN75760 := .T.
        DO WHILE IIF( jvforN75760, ( jvforN75760 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_geographicMapCellPosition := l_pathList:get_1( l_index )
            IF ( ! l_localList:contains_1( l_geographicMapCellPosition ) )
                l_inPathButNotTrackedList:add_1( l_geographicMapCellPosition )
            ENDIF
        ENDDO
        RETURN l_inPathButNotTrackedList

    
METHOD isVisited_1(l_geographicMapCellPosition) CLASS GeographicMapCellHistory
   LOCAL l_index, l_value
        l_index := Self:f_list:indexOf_1( l_geographicMapCellPosition )
        IF ( l_index != JR_I32( - ( 1 ) ) )
            l_value := Self:f_visitedList:get_1( l_index )
            IF ( JR_Eq( l_value, Self:f_booleanFactory:f_TRUE ) )
                RETURN .T.
            ENDIF
        ELSE
        ENDIF
        RETURN .F.

    
METHOD visit_1(l_geographicMapCellPosition) CLASS GeographicMapCellHistory
   LOCAL l_index, l_value, l_TRUE
        l_index := Self:f_list:indexOf_1( l_geographicMapCellPosition )
        l_value := NIL
        IF ( l_index != JR_I32( - ( 1 ) ) )
            l_value := Self:f_visitedList:get_1( l_index )
            l_TRUE := Self:f_booleanFactory:f_TRUE
            IF ( ! JR_Eq( l_value, l_TRUE ) )
                Self:f_visitedList:set_2( l_index, l_TRUE )
                Self:f_totalVisited++
                RETURN .T.
            ENDIF
        ELSE
        ENDIF
        RETURN .F.

    
METHOD isAllVisited_0() CLASS GeographicMapCellHistory
        IF ( Self:f_totalVisited == JR_I32( ::getSize_0() - 1 ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isAllVisited2_0() CLASS GeographicMapCellHistory
        IF ( Self:f_totalVisited == ::getSize_0() )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isPortionVisited_1(l_basicDecimal) CLASS GeographicMapCellHistory
   LOCAL l_size, l_numberRequired, l_numberNotVisited
        l_size := ::getSize_0()
        l_numberRequired := JR_IDiv( (JR_I32( hb_bitShift( l_size, hb_bitAnd( l_basicDecimal:getScaledFactor_0(), 31 ) ) )), JR_I32( l_basicDecimal:getUnscaled_0() ) )
        l_numberNotVisited := JR_I32( JR_I32( ::getSize_0() - 1 ) - Self:f_totalVisited )
        IF ( JR_I32( l_size - l_numberNotVisited ) > l_numberRequired )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD reset_0() CLASS GeographicMapCellHistory
   LOCAL l_localVisitedList, l_localFalseBoolean, l_size, l_index, jvforN77378
        l_localVisitedList := Self:f_visitedList
        l_localFalseBoolean := Self:f_booleanFactory:f_FALSE
        l_size := l_localVisitedList:size_0()
        l_index := JR_I32( l_size - 1 )
        jvforN77378 := .T.
        DO WHILE IIF( jvforN77378, ( jvforN77378 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_localVisitedList:set_2( l_index, l_localFalseBoolean )
        ENDDO
        Self:f_totalVisited := 0
    RETURN NIL

    
METHOD paintNotVisitedRelativeToPoint_3(l_graphics, l_tiledLayer, l_point) CLASS GeographicMapCellHistory
   LOCAL l_x, l_y, l_height
        l_x := JR_I32( l_point:getX_0() - l_tiledLayer:getXP_0() )
        l_y := JR_I32( l_point:getY_0() - l_tiledLayer:getYP_0() )
        IF ( Self:f_halfWidth == 0 )
            Self:f_halfWidth := (hb_bitShift( l_graphics:getFont_0():stringWidth_1( Self:f_MISSED_INFO ), - hb_bitAnd( 1, 31 ) ))
        ENDIF
        l_height := JR_I32( 2 * Self:f_fontHeight )
        Self:f_animation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_halfWidth ), JR_I32( l_y + (l_height) ) )
    RETURN NIL

    
METHOD paintNotVisited_2(l_graphics, l_geographicMapInterface) CLASS GeographicMapCellHistory
   LOCAL l_localVisitedList, l_size, l_geographicMapCellPosition, l_isCellVisitedBoolean, l_index, jvcN78101, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_myFontProcessor:process_1( l_graphics )
            l_graphics:setColor_1( Self:f_RED )
            l_localVisitedList := Self:f_visitedList
            l_size := l_localVisitedList:size_0()
            l_geographicMapCellPosition := NIL
            l_isCellVisitedBoolean := NIL
            l_index := l_size
            DO WHILE ( ( ( --l_index ) >= 0 ) )
                l_geographicMapCellPosition := Self:f_list:get_1( l_index )
                l_isCellVisitedBoolean := l_localVisitedList:get_1( l_index )
                IF ( ! l_isCellVisitedBoolean:booleanValue_0() )
                    ::paintNotVisitedRelativeToPoint_3( l_graphics, l_geographicMapInterface:getAllBinaryTiledLayer_0(), l_geographicMapCellPosition:getPoint_0() )
                ENDIF
            ENDDO
        RECOVER USING jvcN78101
            IF ValType( jvcN78101 ) != "C"
                jvcN78101 := JR_Caught( jvcN78101 )
                IF JR_InstanceOf( jvcN78101, "Exception" )
                l_e := jvcN78101
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"paintNotVisited", l_e )
                ELSE
                    Break( jvcN78101 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD init_0() CLASS GeographicMapCellHistory
        Self:f_list:clear_0()
        Self:f_visitedList:clear_0()
        Self:f_totalVisited := 0
    RETURN NIL



