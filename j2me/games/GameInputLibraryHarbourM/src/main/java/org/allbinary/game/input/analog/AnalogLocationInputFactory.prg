// Generated Code Do Not Modify
// package org.allbinary.game.input.analog
#include "hbclass.ch"

CREATE CLASS AnalogLocationInputFactory INHERIT JObject
   VAR f_list
   MESSAGE initFields_AnalogLocationInputFactory METHOD jm1()
   METHOD jinit_AnalogLocationInputFactory_0()
   METHOD addPlayer_1(l_playerInputId)
   METHOD getInstanceForPlayer_1(l_playerInputId)
   METHOD getList_0()
ENDCLASS

CREATE CLASS AnalogLocationInputFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AnalogLocationInputFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnalogLocationInputFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnalogLocationInputFactory_jstatics
    ::f_instance := AnalogLocationInputFactory():jinit_AnalogLocationInputFactory_0()
   RETURN Self

METHOD jm1() CLASS AnalogLocationInputFactory
   AnalogLocationInputFactory_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AnalogLocationInputFactory_jstatics
        RETURN AnalogLocationInputFactory_jcls():f_instance

    
METHOD jinit_AnalogLocationInputFactory_0() CLASS AnalogLocationInputFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AnalogLocationInputFactory()
   RETURN Self

    
METHOD addPlayer_1(l_playerInputId) CLASS AnalogLocationInputFactory
   LOCAL l_analogLocationInput
        l_analogLocationInput := AnalogLocationInput_jcls():f_NULL_ANALOG_LOCATION_INPUT
        IF ( l_playerInputId < Self:f_list:size_0() )
            l_analogLocationInput := Self:f_list:get_1( l_playerInputId )
        ENDIF
        IF ( JR_Eq( l_analogLocationInput, AnalogLocationInput_jcls():f_NULL_ANALOG_LOCATION_INPUT ) )
            l_analogLocationInput := AnalogLocationInput():jinit_AnalogLocationInput_1( l_playerInputId )
            Self:f_list:add_1( l_analogLocationInput )
        ENDIF
    RETURN NIL

    
METHOD getInstanceForPlayer_1(l_playerInputId) CLASS AnalogLocationInputFactory
        RETURN Self:f_list:get_1( l_playerInputId )

    
METHOD getList_0() CLASS AnalogLocationInputFactory
        RETURN Self:f_list



