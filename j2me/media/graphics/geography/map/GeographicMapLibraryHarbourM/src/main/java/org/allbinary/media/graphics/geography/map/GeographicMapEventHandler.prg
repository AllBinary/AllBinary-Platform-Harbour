// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapEventHandler INHERIT BasicEventHandler
   VAR f_list
   METHOD initFields_GeographicMapEventHandler()
   METHOD jinit_GeographicMapEventHandler_0()
   METHOD addListener_1(l_gameLayer)
   METHOD removeAllListeners_0()
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_0()
ENDCLASS

CREATE CLASS GeographicMapEventHandler_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GeographicMapEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapEventHandler_jstatics
    ::f_instance := GeographicMapEventHandler():jinit_GeographicMapEventHandler_0()
   RETURN Self

METHOD initFields_GeographicMapEventHandler() CLASS GeographicMapEventHandler
   GeographicMapEventHandler_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS GeographicMapEventHandler_jstatics
        RETURN GeographicMapEventHandler_jcls():f_instance

    
METHOD jinit_GeographicMapEventHandler_0() CLASS GeographicMapEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_GeographicMapEventHandler()
   RETURN Self

    
METHOD addListener_1(l_gameLayer) CLASS GeographicMapEventHandler
        IF ( ! Self:f_list:contains_1( l_gameLayer ) )
            Self:f_list:add_1( l_gameLayer )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS GeographicMapEventHandler
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS GeographicMapEventHandler
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_0() CLASS GeographicMapEventHandler
   LOCAL l_index, l_gameLayer, jvcN69978, l_e
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_gameLayer := Self:f_list:get_1( l_index )
                l_gameLayer:move_0()
            RECOVER USING jvcN69978
                IF ValType( jvcN69978 ) != "C"
                    jvcN69978 := JR_Caught( jvcN69978 )
                    IF JR_InstanceOf( jvcN69978, "Exception" )
                    l_e := jvcN69978
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN69978 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
    RETURN NIL



