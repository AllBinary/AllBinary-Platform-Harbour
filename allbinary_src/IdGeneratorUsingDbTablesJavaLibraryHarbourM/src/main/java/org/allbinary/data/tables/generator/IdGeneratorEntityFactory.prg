// Generated Code Do Not Modify
// package org.allbinary.data.tables.generator
#include "hbclass.ch"

CREATE CLASS IdGeneratorEntityFactory INHERIT JObject
   METHOD initFields_IdGeneratorEntityFactory()
   METHOD jinit_IdGeneratorEntityFactory_0()
ENDCLASS

CREATE CLASS IdGeneratorEntityFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION IdGeneratorEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IdGeneratorEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IdGeneratorEntityFactory_jstatics
   RETURN Self

METHOD initFields_IdGeneratorEntityFactory() CLASS IdGeneratorEntityFactory
   IdGeneratorEntityFactory_jcls()
   RETURN Self

    
METHOD jinit_IdGeneratorEntityFactory_0() CLASS IdGeneratorEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_IdGeneratorEntityFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS IdGeneratorEntityFactory_jstatics
   LOCAL jvrv, jvx := "", jvcN70360, l_e, l_logUtil, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := IdGeneratorEntity():jinit_IdGeneratorEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70360
            IF ValType( jvcN70360 ) != "C"
                jvcN70360 := JR_Caught( jvcN70360 )
                IF JR_InstanceOf( jvcN70360, "Exception" )
                l_e := jvcN70360
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"ServerLicenseRequestEntityFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            RETURN NIL
                ELSE
                    Break( jvcN70360 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



