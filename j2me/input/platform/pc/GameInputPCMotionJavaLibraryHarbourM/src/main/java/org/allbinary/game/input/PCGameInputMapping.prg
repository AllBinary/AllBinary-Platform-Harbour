// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS PCGameInputMapping INHERIT PersistentInputMapping
   METHOD initFields_PCGameInputMapping()
   METHOD jinit_PCGameInputMapping_0()
   METHOD init_1(l_abeClientInformation)
   METHOD isDelete_1(l_input)
   METHOD isSystemInput_1(l_input)
ENDCLASS

CREATE CLASS PCGameInputMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PCGameInputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PCGameInputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PCGameInputMapping_jstatics
   RETURN Self

METHOD initFields_PCGameInputMapping() CLASS PCGameInputMapping
   PCGameInputMapping_jcls()
   RETURN Self

    
METHOD jinit_PCGameInputMapping_0() CLASS PCGameInputMapping
        ::PersistentInputMapping:jinit_PersistentInputMapping_1( GamePersistanceStrings_jcls():getInstance_0():f_SAVED_INPUT_CONFIGURATION_RECORD_ID )
        ::initFields_PCGameInputMapping()
   RETURN Self

    
METHOD init_1(l_abeClientInformation) CLASS PCGameInputMapping
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_INIT )
        PCKeyFactory_jcls():getInstance_0()
        TouchMotionGestureFactory_jcls():getInstance_0()
        TrackballMotionGestureFactory_jcls():getInstance_0()
        BasicTouchInputFactory_jcls():getInstance_0()
        ::PersistentInputMapping:init_1( l_abeClientInformation )
        IF ( ( ::getTotalMapped_0() == 0 ) .OR. ::isDefaultNew_0() )
            ::getInputMapping_0():addMapping_1( ::getDefault_0() )
            ::save_1( l_abeClientInformation )
        ENDIF
    RETURN NIL

    
METHOD isDelete_1(l_input) CLASS PCGameInputMapping
        IF ( JR_Eq( l_input, PCKeyFactory_jcls():getInstance_0():f_DEL ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isSystemInput_1(l_input) CLASS PCGameInputMapping
        RETURN .F.



