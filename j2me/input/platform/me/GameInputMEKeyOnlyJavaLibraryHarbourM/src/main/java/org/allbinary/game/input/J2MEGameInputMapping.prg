// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS J2MEGameInputMapping INHERIT PersistentInputMapping
   METHOD initFields_J2MEGameInputMapping()
   METHOD jinit_J2MEGameInputMapping_0()
   METHOD init_1(l_abeClientInformation)
   METHOD isDelete_1(l_input)
   METHOD isSystemInput_1(l_input)
ENDCLASS

CREATE CLASS J2MEGameInputMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION J2MEGameInputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := J2MEGameInputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS J2MEGameInputMapping_jstatics
   RETURN Self

METHOD initFields_J2MEGameInputMapping() CLASS J2MEGameInputMapping
   J2MEGameInputMapping_jcls()
   RETURN Self

    
METHOD jinit_J2MEGameInputMapping_0() CLASS J2MEGameInputMapping
        ::PersistentInputMapping:jinit_PersistentInputMapping_1( GamePersistanceStrings_jcls():getInstance_0():f_SAVED_INPUT_CONFIGURATION_RECORD_ID )
        ::initFields_J2MEGameInputMapping()
   RETURN Self

    
METHOD init_1(l_abeClientInformation) CLASS J2MEGameInputMapping
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_INIT )
        J2MEKeyFactory_jcls():getInstance_0():init_0()
        ::PersistentInputMapping:init_1( l_abeClientInformation )
        IF ( ( ::getTotalMapped_0() == 0 ) .OR. ::isDefaultNew_0() )
            ::getInputMapping_0():addMapping_1( ::getDefault_0() )
            ::save_1( l_abeClientInformation )
        ENDIF
    RETURN NIL

    
METHOD isDelete_1(l_input) CLASS J2MEGameInputMapping
        IF ( JR_Eq( l_input, GameKeyFactory_jcls():getInstance_0():f_GAME_D ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isSystemInput_1(l_input) CLASS J2MEGameInputMapping
        RETURN .F.



