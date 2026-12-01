// Generated Code Do Not Modify
// package org.allbinary.game.combat.destroy.event
#include "hbclass.ch"

CREATE CLASS DestroyedEventHandler INHERIT BasicEventHandler
   VAR f_list
   METHOD initFields_DestroyedEventHandler()
   METHOD jinit_DestroyedEventHandler_0()
   METHOD addListener_1(l_collidableDestroyableDamageableLayer)
   METHOD removeAllListeners_0()
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS DestroyedEventHandler_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DestroyedEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DestroyedEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DestroyedEventHandler_jstatics
    ::f_instance := DestroyedEventHandler():jinit_DestroyedEventHandler_0()
   RETURN Self

METHOD initFields_DestroyedEventHandler() CLASS DestroyedEventHandler
   DestroyedEventHandler_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS DestroyedEventHandler_jstatics
        RETURN DestroyedEventHandler_jcls():f_instance

    
METHOD jinit_DestroyedEventHandler_0() CLASS DestroyedEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_DestroyedEventHandler()
   RETURN Self

    
METHOD addListener_1(l_collidableDestroyableDamageableLayer) CLASS DestroyedEventHandler
        IF ( ! Self:f_list:contains_1( l_collidableDestroyableDamageableLayer ) )
            Self:f_list:add_1( l_collidableDestroyableDamageableLayer )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS DestroyedEventHandler
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS DestroyedEventHandler
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS DestroyedEventHandler
   LOCAL l_index, l_collidableDestroyableDamageableLayer, jvcN74347, l_e
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_collidableDestroyableDamageableLayer := Self:f_list:f_objectArray[ l_index + 1 ]
                l_collidableDestroyableDamageableLayer:onDestroyed_1( l_eventObject )
            RECOVER USING jvcN74347
                IF ValType( jvcN74347 ) != "C"
                    jvcN74347 := JR_Caught( jvcN74347 )
                    IF JR_InstanceOf( jvcN74347, "Exception" )
                    l_e := jvcN74347
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN74347 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        ::BasicEventHandler:fireEvent_1( l_eventObject )
    RETURN NIL

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS DestroyedEventHandler
   LOCAL l_destroyedEventListenerInterface
        l_destroyedEventListenerInterface := l_eventListenerInterface
        l_destroyedEventListenerInterface:onDestroyed_1( l_eventObject )
    RETURN NIL



