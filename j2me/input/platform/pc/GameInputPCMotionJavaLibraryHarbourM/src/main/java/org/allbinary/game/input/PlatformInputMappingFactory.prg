// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS PlatformInputMappingFactory INHERIT JObject
   VAR f_logUtil
   VAR f_inputToGameKeyMapping
   MESSAGE initFields_PlatformInputMappingFactory METHOD jm1()
   METHOD jinit_PlatformInputMappingFactory_0()
   METHOD getPersistentInputMappingInstance_0()
ENDCLASS

CREATE CLASS PlatformInputMappingFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PlatformInputMappingFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlatformInputMappingFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlatformInputMappingFactory_jstatics
    ::f_instance := PlatformInputMappingFactory():jinit_PlatformInputMappingFactory_0()
   RETURN Self

METHOD jm1() CLASS PlatformInputMappingFactory
   PlatformInputMappingFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_inputToGameKeyMapping := PersistentInputMapping_jcls():getNullInstance_0()
   RETURN Self

METHOD jinit_PlatformInputMappingFactory_0() CLASS PlatformInputMappingFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PlatformInputMappingFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PlatformInputMappingFactory_jstatics
        RETURN PlatformInputMappingFactory_jcls():f_instance

    
METHOD getPersistentInputMappingInstance_0() CLASS PlatformInputMappingFactory
   LOCAL jvcN68222, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( JR_Eq( Self:f_inputToGameKeyMapping, PersistentInputMapping_jcls():getNullInstance_0() ) )
                Self:f_inputToGameKeyMapping := MotionLaptopGameInputMapping():jinit_MotionLaptopGameInputMapping_0()
            ENDIF
        RECOVER USING jvcN68222
            IF ValType( jvcN68222 ) != "C"
                jvcN68222 := JR_Caught( jvcN68222 )
                IF JR_InstanceOf( jvcN68222, "Exception" )
                l_e := jvcN68222
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
                ELSE
                    Break( jvcN68222 )
                ENDIF
            ENDIF
        END SEQUENCE
        RETURN Self:f_inputToGameKeyMapping



