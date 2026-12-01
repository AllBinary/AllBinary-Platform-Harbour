// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware
#include "hbclass.ch"

CREATE CLASS HardwareFactory INHERIT JObject
   VAR f_logUtil
   VAR f_tsUtil
   METHOD initFields_HardwareFactory()
   METHOD jinit_HardwareFactory_0()
   METHOD getInstance_1(l_os)
ENDCLASS

CREATE CLASS HardwareFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HardwareFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HardwareFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HardwareFactory_jstatics
    ::f_instance := HardwareFactory():jinit_HardwareFactory_0()
   RETURN Self

METHOD initFields_HardwareFactory() CLASS HardwareFactory
   HardwareFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS HardwareFactory_jstatics
        RETURN HardwareFactory_jcls():f_instance

    
METHOD jinit_HardwareFactory_0() CLASS HardwareFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HardwareFactory()
   RETURN Self

    
METHOD getInstance_1(l_os) CLASS HardwareFactory
   LOCAL l_operatingSystems, jvrv, jvx := "", jvcN68704, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_operatingSystems := OperatingSystems_jcls():getInstance_0()
            IF ( Self:f_tsUtil:compareTo_2( l_os:getName_0(), l_operatingSystems:f_ANDROID ) == 0 )
                jvrv := AndroidHardware():jinit_AndroidHardware_0()
                jvx := "r"
                Break( JR_Esc() )
            ELSEIF ( Self:f_tsUtil:compareTo_2( l_os:getName_0(), l_operatingSystems:f_HARMONY ) == 0 )
                jvrv := AndroidHardware():jinit_AndroidHardware_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Hardware Imp for: " + l_os:getName_0() ) ) ) )
        RECOVER USING jvcN68704
            IF ValType( jvcN68704 ) != "C"
                jvcN68704 := JR_Caught( jvcN68704 )
                IF JR_InstanceOf( jvcN68704, "Exception" )
                l_e := jvcN68704
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( e"Ignoring Exception Returning NoHardware", Self, l_commonStrings:f_GET_INSTANCE, l_e )
            RETURN NoHardware():jinit_NoHardware_0()
                ELSE
                    Break( jvcN68704 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



