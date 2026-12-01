// Generated Code Do Not Modify
// package org.allbinary.data.tables.log
#include "hbclass.ch"

CREATE CLASS LogTableEntityFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_LogTableEntityFactory()
   METHOD jinit_LogTableEntityFactory_0()
   METHOD getLogTableEntityInstance_0()
ENDCLASS

CREATE CLASS LogTableEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LogTableEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogTableEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogTableEntityFactory_jstatics
    ::f_instance := LogTableEntityFactory():jinit_LogTableEntityFactory_0()
   RETURN Self

METHOD initFields_LogTableEntityFactory() CLASS LogTableEntityFactory
   LogTableEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS LogTableEntityFactory_jstatics
        RETURN LogTableEntityFactory_jcls():f_instance

    
METHOD jinit_LogTableEntityFactory_0() CLASS LogTableEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LogTableEntityFactory()
   RETURN Self

    
METHOD getLogTableEntityInstance_0() CLASS LogTableEntityFactory
   LOCAL jvrv, jvx := "", jvcN71102, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := LogTableEntity():jinit_LogTableEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71102
            IF ValType( jvcN71102 ) != "C"
                jvcN71102 := JR_Caught( jvcN71102 )
                IF JR_InstanceOf( jvcN71102, "Exception" )
                l_e := jvcN71102
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71102 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



