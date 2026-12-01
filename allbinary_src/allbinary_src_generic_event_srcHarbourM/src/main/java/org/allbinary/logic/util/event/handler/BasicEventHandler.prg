// Generated Code Do Not Modify
// package org.allbinary.logic.util.event.handler
#include "hbclass.ch"

CREATE CLASS BasicEventHandler INHERIT JObject
   VAR f_logUtil
   VAR f_eventListenerInterfaceList
   METHOD initFields_BasicEventHandler()
   METHOD jifaces()
   METHOD jinit_BasicEventHandler_0()
   METHOD toString_0()
   METHOD removeAllListeners_0()
   METHOD addListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD addListenerInterface_1(l_eventListenerInterface)
   METHOD removeListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
   METHOD getEventListenerInterfaceListP_0()
ENDCLASS

CREATE CLASS BasicEventHandler_jstatics
   VAR f_PERFORMANCE_MESSAGE INIT e"Use Custom onEvent Methods for needed optimization"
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
   RETURN Self

METHOD jifaces() CLASS BasicEventHandler
   RETURN " BasicEventHandlerInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicEventHandler_0() CLASS BasicEventHandler
   ::JObject:jinit_JObject_0()
   ::initFields_BasicEventHandler()
        Self:f_eventListenerInterfaceList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD toString_0() CLASS BasicEventHandler
   LOCAL l_stringBuffer, l_LISTENER, l_eventListenerInterface, l_index, jvcN68510, l_e, l_commonStrings
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_LISTENER := e" Listener: "
        l_stringBuffer:append_1( e"Total Listeners: " )
        l_stringBuffer:appendint_1( Self:f_eventListenerInterfaceList:size_0() )
        l_eventListenerInterface := NIL
        l_index := 0
        DO WHILE ( l_index < Self:f_eventListenerInterfaceList:size_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_eventListenerInterfaceList:f_objectArray[ l_index + 1 ]
                l_stringBuffer:append_1( l_LISTENER )
                l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( l_eventListenerInterface ) )
            RECOVER USING jvcN68510
                IF ValType( jvcN68510 ) != "C"
                    jvcN68510 := JR_Caught( jvcN68510 )
                    IF JR_InstanceOf( jvcN68510, "Exception" )
                    l_e := jvcN68510
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_TOSTRING, l_e )
                    ELSE
                        Break( jvcN68510 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_index++
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD removeAllListeners_0() CLASS BasicEventHandler
        Self:f_eventListenerInterfaceList := BasicArrayListD():jinit_BasicArrayListD_0()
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
   LOCAL l_index, l_eventListenerInterface, jvcN69495, l_e, l_commonStrings
        l_index := 0
        l_eventListenerInterface := NIL
        DO WHILE ( l_index < Self:f_eventListenerInterfaceList:size_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_eventListenerInterfaceList:f_objectArray[ l_index + 1 ]
                ::process_2( l_eventObject, l_eventListenerInterface )
            RECOVER USING jvcN69495
                IF ValType( jvcN69495 ) != "C"
                    jvcN69495 := JR_Caught( jvcN69495 )
                    IF JR_InstanceOf( jvcN69495, "Exception" )
                    l_e := jvcN69495
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN69495 )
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



