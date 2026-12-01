// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS Sounds INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_soundStrings
   VAR f_soundsFactoryInterface
   METHOD initFields_Sounds()
   METHOD jinit_Sounds_1(l_soundsFactoryInterface)
   METHOD init_0()
   METHOD stopAll_0()
   METHOD closeAll_0()
ENDCLASS

CREATE CLASS Sounds_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Sounds_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Sounds_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Sounds_jstatics
   RETURN Self

METHOD initFields_Sounds() CLASS Sounds
   Sounds_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_soundStrings := SoundStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_Sounds_1(l_soundsFactoryInterface) CLASS Sounds
   ::JObject:jinit_JObject_0()
   ::initFields_Sounds()
        Self:f_soundsFactoryInterface := l_soundsFactoryInterface
   RETURN Self

    
METHOD init_0() CLASS Sounds
   LOCAL l_commonLabels, l_progressCanvas, l_soundInterfaceArray, l_smallIntegerSingletonFactory, l_indexInteger, l_indexString, l_stringBuffer, l_i, jvforN82505, l_soundInterfaceCanBeNull
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_INIT )
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        Self:f_soundsFactoryInterface:init_0()
        l_soundInterfaceArray := Self:f_soundsFactoryInterface:getSoundInterfaceArray_0()
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        l_indexInteger := NIL
        l_indexString := NIL
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_i := 0
        jvforN82505 := .T.
        DO WHILE IIF( jvforN82505, ( jvforN82505 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < Len( l_soundInterfaceArray ) ) )
            l_soundInterfaceCanBeNull := l_soundInterfaceArray[ l_i + 1 ]
            IF ( l_soundInterfaceCanBeNull != NIL )
                l_indexInteger := l_smallIntegerSingletonFactory:getAt_1( l_i )
                l_indexString := l_indexInteger:toString_0()
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( l_commonLabels:f_INDEX_LABEL )
                l_stringBuffer:append_1( l_indexString )
                l_stringBuffer:append_1( Self:f_soundStrings:f_SOUND )
                l_stringBuffer:append_1( JR_GetClass( l_soundInterfaceCanBeNull ):getName_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_INIT )
                l_soundInterfaceCanBeNull:init_0()
                l_progressCanvas:addNormalPortion_2( 100, StringMaker():jinit_StringMaker_0():append_1( Self:f_soundStrings:f_INIT_SOUND ):append_1( l_indexString ):toString_0() )
            ENDIF
        ENDDO
        Self:f_soundsFactoryInterface:setInitialized_1( .T. )
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_INIT )
    RETURN NIL

    
METHOD stopAll_0() CLASS Sounds
   LOCAL l_soundInterfaceArray, l_progressCanvas, l_player, l_index, jvforN83456
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_soundStrings:f_STOP_ALL )
        l_soundInterfaceArray := Self:f_soundsFactoryInterface:getSoundInterfaceArray_0()
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_player := NIL
        l_index := 0
        jvforN83456 := .T.
        DO WHILE IIF( jvforN83456, ( jvforN83456 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_soundInterfaceArray ) ) )
            IF ( l_soundInterfaceArray[ l_index + 1 ] != NIL )
                l_player := l_soundInterfaceArray[ l_index + 1 ]:getPlayerP_0()
                IF ( l_player != NIL )
                    l_player:stop_0()
                    l_progressCanvas:addPortion_3( 100, Self:f_soundStrings:f_STOPPING_SOUND, l_index )
                ENDIF
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD closeAll_0() CLASS Sounds
   LOCAL l_soundInterfaceArray, l_progressCanvas, l_player, l_index, jvforN83962
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_soundStrings:f_CLOSE_ALL )
        l_soundInterfaceArray := Self:f_soundsFactoryInterface:getSoundInterfaceArray_0()
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_player := NIL
        l_index := 0
        jvforN83962 := .T.
        DO WHILE IIF( jvforN83962, ( jvforN83962 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_soundInterfaceArray ) ) )
            IF ( l_soundInterfaceArray[ l_index + 1 ] != NIL )
                l_player := l_soundInterfaceArray[ l_index + 1 ]:getPlayerP_0()
                IF ( l_player != NIL )
                    l_player:close_0()
                    l_progressCanvas:addPortion_3( 100, Self:f_soundStrings:f_CLOSING_SOUND, l_index )
                ENDIF
            ENDIF
        ENDDO
    RETURN NIL



