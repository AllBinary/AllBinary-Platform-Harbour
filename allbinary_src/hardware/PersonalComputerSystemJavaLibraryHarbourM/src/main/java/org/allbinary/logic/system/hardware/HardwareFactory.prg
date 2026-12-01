// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware
#include "hbclass.ch"

CREATE CLASS HardwareFactory INHERIT JObject
   METHOD initFields_HardwareFactory()
   METHOD jinit_HardwareFactory_0()
ENDCLASS

CREATE CLASS HardwareFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD getInstance_1(l_os)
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
   RETURN Self

    
METHOD getInstance_0() CLASS HardwareFactory_jstatics
        RETURN HardwareFactory_jcls():f_instance

    
METHOD jinit_HardwareFactory_0() CLASS HardwareFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HardwareFactory()
   RETURN Self

    
METHOD getInstance_1(l_os) CLASS HardwareFactory_jstatics
   LOCAL l_operatingSystems, jvrv, jvx := "", jvcN68204, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_operatingSystems := OperatingSystems_jcls():getInstance_0()
            IF ( JR_Eq( l_os:getName_0():compareTo_1( l_operatingSystems:f_LINUX ), 0 ) )
                jvrv := LinuxHardware():jinit_LinuxHardware_0()
                jvx := "r"
                Break( JR_Esc() )
            ELSEIF ( l_os:getName_0():indexOf_1( l_operatingSystems:f_WINDOWS ) >= 0 )
                jvrv := WindowsHardware():jinit_WindowsHardware_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Hardware Imp for: " + l_os:getName_0() ) ) ) )
        RECOVER USING jvcN68204
            IF ValType( jvcN68204 ) != "C"
                jvcN68204 := JR_Caught( jvcN68204 )
                IF JR_InstanceOf( jvcN68204, "Exception" )
                l_e := jvcN68204
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN68204 )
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



