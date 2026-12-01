// Generated Code Do Not Modify
// package org.allbinary.android.input.motion.event
#include "hbclass.ch"

CREATE CLASS AnalogControllerConfigurationEventHandler INHERIT BasicEventHandler
   VAR f_list
   MESSAGE initFields_AnalogControllerConfi_4eb917ae89 METHOD jm1()
   MESSAGE jinit_AnalogControllerConfigurat_acdac23ba1 METHOD jm2()
   METHOD addListener_1(l_analogControllerConfigurationE_43e361c89d)
   METHOD removeAllListeners_0()
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS AnalogControllerConfigurationEventHandler_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION AnalogControllerConfigurationEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnalogControllerConfigurationEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnalogControllerConfigurationEventHandler_jstatics
    ::f_instance := AnalogControllerConfigurationEventHandler():jinit_AnalogControllerConfigurat_acdac23ba1()
   RETURN Self

METHOD jm1() CLASS AnalogControllerConfigurationEventHandler
   AnalogControllerConfigurationEventHandler_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jm1() CLASS AnalogControllerConfigurationEventHandler_jstatics
        RETURN AnalogControllerConfigurationEventHandler_jcls():f_instance

    
METHOD jm2() CLASS AnalogControllerConfigurationEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_AnalogControllerConfi_4eb917ae89()
   RETURN Self

    
METHOD addListener_1(l_analogControllerConfigurationE_43e361c89d) CLASS AnalogControllerConfigurationEventHandler
        IF ( ! Self:f_list:contains_1( l_analogControllerConfigurationE_43e361c89d ) )
            Self:f_list:add_1( l_analogControllerConfigurationE_43e361c89d )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS AnalogControllerConfigurationEventHandler
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS AnalogControllerConfigurationEventHandler
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS AnalogControllerConfigurationEventHandler
   LOCAL l_index, l_playerGameInput, jvcN67685, l_e
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_playerGameInput := Self:f_list:f_objectArray[ l_index + 1 ]
                l_playerGameInput:onAnalogControllerConfigurationEvent_1( l_eventObject )
            RECOVER USING jvcN67685
                IF ValType( jvcN67685 ) != "C"
                    jvcN67685 := JR_Caught( jvcN67685 )
                    IF JR_InstanceOf( jvcN67685, "Exception" )
                    l_e := jvcN67685
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN67685 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        ::BasicEventHandler:fireEvent_1( l_eventObject )
    RETURN NIL

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS AnalogControllerConfigurationEventHandler
   LOCAL l_analogControllerConfigurationE_43e361c89d
        l_analogControllerConfigurationE_43e361c89d := (l_eventListenerInterface)
        l_analogControllerConfigurationE_43e361c89d:onAnalogControllerConfigurationEvent_1( l_eventObject )
    RETURN NIL



