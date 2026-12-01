// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware
#include "hbclass.ch"

CREATE CLASS HardwareFactory INHERIT JObject
   VAR f_SINGLETON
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
    ::f_SINGLETON := NoHardware_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS HardwareFactory_jstatics
        RETURN HardwareFactory_jcls():f_instance

    
METHOD jinit_HardwareFactory_0() CLASS HardwareFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HardwareFactory()
   RETURN Self

    
METHOD getInstance_1(l_os) CLASS HardwareFactory
   LOCAL jvrv, jvx := "", jvcN66935, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_SINGLETON
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN66935
            IF ValType( jvcN66935 ) != "C"
                jvcN66935 := JR_Caught( jvcN66935 )
                IF JR_InstanceOf( jvcN66935, "Exception" )
                l_e := jvcN66935
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN66935 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



