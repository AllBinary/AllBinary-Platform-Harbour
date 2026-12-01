// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping
#include "hbclass.ch"

CREATE CLASS InputToGameKeyMapping INHERIT InputMapping
   VAR f_gameKeyFactory
   VAR f_mappedGameKeys
   VAR f_platformToGameKeyMapping
   VAR f_negativePlatformToGameKeyMapping
   METHOD initFields_InputToGameKeyMapping()
   METHOD jinit_InputToGameKeyMapping_0()
   METHOD clear_0()
   METHOD removeAll_0()
   METHOD addMapping_1(l_inputToGameKeyMapping)
   METHOD addAll_2(l_input, l_list)
   METHOD add_2(l_input, l_mappedToInput)
   METHOD remove_2(l_input, l_mappedToInput)
   METHOD set_2(l_input, l_mappedToInput)
   METHOD getMaxMappable_0()
   METHOD getReverseInstance_1(l_id)
   METHOD initGameKey_2(l_canvas, l_gameKey)
   METHOD getSmallestCanvasGameKeyCode_1(l_canvas)
   METHOD init_1(l_canvas)
   METHOD getInstanceForCanvas_2(l_canvas, l_id)
   METHOD getInstance_1(l_id)
ENDCLASS

CREATE CLASS InputToGameKeyMapping_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getNullInstance_0()
ENDCLASS

FUNCTION InputToGameKeyMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputToGameKeyMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputToGameKeyMapping_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_InputToGameKeyMapping() CLASS InputToGameKeyMapping
   InputToGameKeyMapping_jcls()
    ::f_gameKeyFactory := GameKeyFactory_jcls():getInstance_0()
    ::f_mappedGameKeys := { Self:f_gameKeyFactory:f_UP, Self:f_gameKeyFactory:f_DOWN, Self:f_gameKeyFactory:f_LEFT, Self:f_gameKeyFactory:f_RIGHT }
    ::f_platformToGameKeyMapping := JR_NewArray( InputFactory_jcls():getInstance_0():f_MAX, NIL )
    ::f_negativePlatformToGameKeyMapping := JR_NewArray( 0, NIL )
   RETURN Self

    
METHOD getNullInstance_0() CLASS InputToGameKeyMapping_jstatics
        IF ( JR_Eq( InputToGameKeyMapping_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            InputToGameKeyMapping_jcls():f_instance := InputToGameKeyMapping():jinit_InputToGameKeyMapping_0()
        ENDIF
        RETURN InputToGameKeyMapping_jcls():f_instance

    
METHOD jinit_InputToGameKeyMapping_0() CLASS InputToGameKeyMapping
   ::InputMapping:jinit_InputMapping_0()
   ::initFields_InputToGameKeyMapping()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::clear_0()
   RETURN Self

    
METHOD clear_0() CLASS InputToGameKeyMapping
   LOCAL l_index, jvforN75515
        l_index := JR_I32( Len( Self:f_platformToGameKeyMapping ) - 1 )
        jvforN75515 := .T.
        DO WHILE IIF( jvforN75515, ( jvforN75515 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_platformToGameKeyMapping[ l_index + 1 ] := Self:f_gameKeyFactory:f_NONE
        ENDDO
    RETURN NIL

    
METHOD removeAll_0() CLASS InputToGameKeyMapping
        ::InputMapping:removeAll_0()
        ::clear_0()
    RETURN NIL

    
METHOD addMapping_1(l_inputToGameKeyMapping) CLASS InputToGameKeyMapping
   LOCAL l_index, jvforN75753, l_input
        l_index := JR_I32( l_inputToGameKeyMapping:getMaxMappable_0() - 1 )
        jvforN75753 := .T.
        DO WHILE IIF( jvforN75753, ( jvforN75753 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_input := l_inputToGameKeyMapping:getInstance_1( l_index )
            IF ( ! JR_Eq( l_input, Self:f_gameKeyFactory:f_NONE ) )
                ::addAll_2( l_input, l_inputToGameKeyMapping:getMappedInput_1( l_input ) )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD addAll_2(l_input, l_list) CLASS InputToGameKeyMapping
   LOCAL l_index, jvforN76073, l_mappedToInput
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN76073 := .T.
        DO WHILE IIF( jvforN76073, ( jvforN76073 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_mappedToInput := l_list:f_objectArray[ l_index + 1 ]
            ::add_2( l_input, l_mappedToInput )
        ENDDO
    RETURN NIL

    
METHOD add_2(l_input, l_mappedToInput) CLASS InputToGameKeyMapping
        ::InputMapping:add_2( l_input, l_mappedToInput )
        ::set_2( l_input, l_mappedToInput )
    RETURN NIL

    
METHOD remove_2(l_input, l_mappedToInput) CLASS InputToGameKeyMapping
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_input ) ):append_1( e" == " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_mappedToInput ) ):toString_0(), Self, e"InputToGameKeyMapping::remove" )
        ::InputMapping:remove_2( l_input, l_mappedToInput )
        ::set_2( l_input, Self:f_gameKeyFactory:f_NONE )
    RETURN NIL

    
METHOD set_2(l_input, l_mappedToInput) CLASS InputToGameKeyMapping
   LOCAL l_id
        l_id := l_mappedToInput:getId_0()
        IF ( ( l_id >= 0 ) .AND. ( l_id < Len( Self:f_platformToGameKeyMapping ) ) )
            Self:f_platformToGameKeyMapping[ l_id + 1 ] := l_input
        ENDIF
    RETURN NIL

    
METHOD getMaxMappable_0() CLASS InputToGameKeyMapping
        RETURN Len( Self:f_platformToGameKeyMapping )

    
METHOD getReverseInstance_1(l_id) CLASS InputToGameKeyMapping
   LOCAL l_list, l_inputFactory, l_index, jvforN77192, l_input
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_inputFactory := InputFactory_jcls():getInstance_0()
        l_index := 0
        jvforN77192 := .T.
        DO WHILE IIF( jvforN77192, ( jvforN77192 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_platformToGameKeyMapping ) ) )
            IF ( Self:f_platformToGameKeyMapping[ l_index + 1 ]:getId_0() == l_id )
                l_input := l_inputFactory:getInstanceById_1( l_index )
                IF ( l_input != NIL )
                    l_list:add_1( l_input )
                ENDIF
            ENDIF
        ENDDO
        RETURN l_list

    
METHOD initGameKey_2(l_canvas, l_gameKey) CLASS InputToGameKeyMapping
   LOCAL l_key
        l_key := l_canvas:getKeyCode_1( l_gameKey:getId_0() )
        IF ( ( l_key < 0 ) .AND. ( JR_I32( - ( l_key ) ) < Len( Self:f_negativePlatformToGameKeyMapping ) ) )
            Self:f_negativePlatformToGameKeyMapping[ JR_I32( - ( l_key ) ) + 1 ] := l_gameKey
        ELSEIF ( l_key > 0 )
            IF ( JR_Eq( Self:f_platformToGameKeyMapping[ l_key + 1 ], Self:f_gameKeyFactory:f_NONE ) )
                Self:f_platformToGameKeyMapping[ l_key + 1 ] := l_gameKey
            ENDIF
        ELSE
            PreLogUtil_jcls():putOE_4( StringMaker():jinit_StringMaker_0():append_1( l_gameKey:toString_0() ):append_1( CommonSeps_jcls():getInstance_0():f_COLON_SEP ):appendint_1( l_key ):toString_0(), Self, Self:f_commonStrings:f_INIT, Exception():jinit_Exception_0() )
        ENDIF
    RETURN NIL

    
METHOD getSmallestCanvasGameKeyCode_1(l_canvas) CLASS InputToGameKeyMapping
   LOCAL l_nextKey, l_smallestKey, l_index
        l_nextKey := 0
        l_smallestKey := 0
        l_index := Len( Self:f_mappedGameKeys )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_nextKey := l_canvas:getKeyCode_1( Self:f_mappedGameKeys[ l_index + 1 ]:getId_0() )
            IF ( l_nextKey < l_smallestKey )
                l_smallestKey := l_nextKey
            ENDIF
        ENDDO
        RETURN l_smallestKey

    
METHOD init_1(l_canvas) CLASS InputToGameKeyMapping
   LOCAL l_negativePlatformToGameKeyMapping, l_smallestKey, l_index, jvcN78371, l_t
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_negativePlatformToGameKeyMapping := JR_NewArray( 0, NIL )
            l_smallestKey := ::getSmallestCanvasGameKeyCode_1( l_canvas )
            IF ( l_smallestKey < 0 )
                l_smallestKey--
                IF ( l_smallestKey < JR_I32( - ( 256 ) ) )
                    l_smallestKey := JR_I32( - ( 256 ) )
                ENDIF
                l_negativePlatformToGameKeyMapping := JR_NewArray( JR_I32( - ( l_smallestKey ) ), NIL )
                l_index := Len( l_negativePlatformToGameKeyMapping )
                DO WHILE ( ( ( --l_index ) >= 0 ) )
                    l_negativePlatformToGameKeyMapping[ l_index + 1 ] := Self:f_gameKeyFactory:f_NONE
                ENDDO
                Self:f_negativePlatformToGameKeyMapping := l_negativePlatformToGameKeyMapping
            ENDIF
            l_index := Len( Self:f_mappedGameKeys )
            DO WHILE ( ( ( --l_index ) >= 0 ) )
                ::initGameKey_2( l_canvas, Self:f_mappedGameKeys[ l_index + 1 ] )
            ENDDO
        RECOVER USING jvcN78371
            IF ValType( jvcN78371 ) != "C"
                jvcN78371 := JR_Caught( jvcN78371 )
                IF .T.
                l_t := jvcN78371
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_t )
                ELSE
                    Break( jvcN78371 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getInstanceForCanvas_2(l_canvas, l_id) CLASS InputToGameKeyMapping
        IF ( ( l_id >= 0 ) .AND. ( l_id < Len( Self:f_platformToGameKeyMapping ) ) )
            RETURN Self:f_platformToGameKeyMapping[ l_id + 1 ]
        ELSEIF ( ( l_id < 0 ) .AND. ( JR_I32( - ( l_id ) ) < Len( Self:f_negativePlatformToGameKeyMapping ) ) )
            RETURN Self:f_negativePlatformToGameKeyMapping[ JR_I32( - ( l_id ) ) + 1 ]
        ELSE
            RETURN Self:f_gameKeyFactory:f_NONE
        ENDIF
    RETURN NIL

    
METHOD getInstance_1(l_id) CLASS InputToGameKeyMapping
        IF ( ( l_id >= 0 ) .AND. ( l_id < Len( Self:f_platformToGameKeyMapping ) ) )
            RETURN Self:f_platformToGameKeyMapping[ l_id + 1 ]
        ELSEIF ( ( l_id < 0 ) .AND. ( JR_I32( - ( l_id ) ) < Len( Self:f_negativePlatformToGameKeyMapping ) ) )
            RETURN Self:f_negativePlatformToGameKeyMapping[ JR_I32( - ( l_id ) ) + 1 ]
        ELSE
            RETURN Self:f_gameKeyFactory:f_NONE
        ENDIF
    RETURN NIL



