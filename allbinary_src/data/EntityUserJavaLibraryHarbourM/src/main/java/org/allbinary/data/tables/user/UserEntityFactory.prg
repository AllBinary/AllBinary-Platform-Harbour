// Generated Code Do Not Modify
// package org.allbinary.data.tables.user
#include "hbclass.ch"

CREATE CLASS UserEntityFactory INHERIT JObject
   METHOD initFields_UserEntityFactory()
   METHOD jinit_UserEntityFactory_0()
ENDCLASS

CREATE CLASS UserEntityFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UserEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEntityFactory_jstatics
   RETURN Self

METHOD initFields_UserEntityFactory() CLASS UserEntityFactory
   UserEntityFactory_jcls()
   RETURN Self

    
METHOD jinit_UserEntityFactory_0() CLASS UserEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_UserEntityFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS UserEntityFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN71485, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := UserEntity():jinit_UserEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71485
            IF ValType( jvcN71485 ) != "C"
                jvcN71485 := JR_Caught( jvcN71485 )
                IF JR_InstanceOf( jvcN71485, "Exception" )
                l_e := jvcN71485
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"UserEntityFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71485 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



