// Generated Code Do Not Modify
// package org.allbinary.logic.util.event.handler
#include "hbclass.ch"

CREATE CLASS BasicEventHandler INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_eventStrings
   VAR f_eventListenerInterfaceList
   METHOD initFields_BasicEventHandler()
   METHOD jifaces()
   METHOD jinit_BasicEventHandler_0()
   METHOD removeAllListeners_0()
   METHOD addListeners_1(l_vector)
   METHOD removeListeners_1(l_vector)
   METHOD addListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD addListenerInterface_1(l_eventListenerInterface)
   METHOD removeListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
   METHOD getEventListenerInterfaceListP_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS BasicEventHandler_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicEventHandler_jstatics
   RETURN Self

METHOD initFields_BasicEventHandler() CLASS BasicEventHandler
   BasicEventHandler_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_eventStrings := EventStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicEventHandler
   RETURN " BasicEventHandlerInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicEventHandler_0() CLASS BasicEventHandler
   ::JObject:jinit_JObject_0()
   ::initFields_BasicEventHandler()
        Self:f_eventListenerInterfaceList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD removeAllListeners_0() CLASS BasicEventHandler
        Self:f_eventListenerInterfaceList := BasicArrayListD():jinit_BasicArrayListD_0()
    RETURN NIL

    
METHOD addListeners_1(l_vector) CLASS BasicEventHandler
   LOCAL l_eventListenerInterface, l_size, l_index, jvforN68521
        l_eventListenerInterface := NIL
        l_size := l_vector:size_0()
        l_index := 0
        jvforN68521 := .T.
        DO WHILE IIF( jvforN68521, ( jvforN68521 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_eventListenerInterface := l_vector:get_1( l_index )
            ::addListenerInterface_1( l_eventListenerInterface )
        ENDDO
    RETURN NIL

    
METHOD removeListeners_1(l_vector) CLASS BasicEventHandler
   LOCAL l_eventListenerInterface, l_size, l_index, jvforN68822
        l_eventListenerInterface := NIL
        l_size := l_vector:size_0()
        l_index := 0
        jvforN68822 := .T.
        DO WHILE IIF( jvforN68822, ( jvforN68822 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_eventListenerInterface := l_vector:get_1( l_index )
            ::removeListener_1( l_eventListenerInterface )
        ENDDO
    RETURN NIL

    
METHOD addListenerSingleThreaded_1(l_eventListenerInterface) CLASS BasicEventHandler
        IF ( ! Self:f_eventListenerInterfaceList:contains_1( l_eventListenerInterface ) )
            Self:f_eventListenerInterfaceList:add_1( l_eventListenerInterface )
        ENDIF
    RETURN NIL

    
METHOD addListenerInterface_1(l_eventListenerInterface) CLASS BasicEventHandler
        IF ( ! Self:f_eventListenerInterfaceList:contains_1( l_eventListenerInterface ) )
            Self:f_eventListenerInterfaceList:add_1( l_eventListenerInterface )
        ENDIF
    RETURN NIL

    
METHOD removeListenerSingleThreaded_1(l_eventListenerInterface) CLASS BasicEventHandler
        Self:f_eventListenerInterfaceList:remove_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS BasicEventHandler
        Self:f_eventListenerInterfaceList:remove_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS BasicEventHandler
   LOCAL l_eventListenerInterface, l_index, jvcN69628, l_e
        l_eventListenerInterface := NIL
        l_index := 0
        DO WHILE ( l_index < Self:f_eventListenerInterfaceList:size_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_eventListenerInterfaceList:get_1( l_index )
                ::process_2( l_eventObject, l_eventListenerInterface )
            RECOVER USING jvcN69628
                IF ValType( jvcN69628 ) != "C"
                    jvcN69628 := JR_Caught( jvcN69628 )
                    IF JR_InstanceOf( jvcN69628, "Exception" )
                    l_e := jvcN69628
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_eventStrings:f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN69628 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_index++
        ENDDO
    RETURN NIL

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS BasicEventHandler
        l_eventListenerInterface:onEvent_1( l_eventObject )
    RETURN NIL

    
METHOD getEventListenerInterfaceListP_0() CLASS BasicEventHandler
        RETURN Self:f_eventListenerInterfaceList

    
METHOD toString_0() CLASS BasicEventHandler
   LOCAL l_stringBuffer, l_eventListenerInterface, l_index, jvcN70356, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_eventStrings:f_TOTAL_LISTENERS )
        l_stringBuffer:appendint_1( Self:f_eventListenerInterfaceList:size_0() )
        l_eventListenerInterface := NIL
        l_index := 0
        DO WHILE ( l_index < Self:f_eventListenerInterfaceList:size_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_eventListenerInterfaceList:get_1( l_index )
                l_stringBuffer:append_1( Self:f_eventStrings:f_LISTENER_LABEL )
                l_stringBuffer:append_1( l_eventListenerInterface:toString_0() )
            RECOVER USING jvcN70356
                IF ValType( jvcN70356 ) != "C"
                    jvcN70356 := JR_Caught( jvcN70356 )
                    IF JR_InstanceOf( jvcN70356, "Exception" )
                    l_e := jvcN70356
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_TOSTRING, l_e )
                    ELSE
                        Break( jvcN70356 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_index++
        ENDDO
        RETURN l_stringBuffer:toString_0()



