// Generated Code Do Not Modify
// package org.allbinary.data.tables.category
#include "hbclass.ch"

CREATE CLASS CategoryEntityFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_CategoryEntityFactory()
   METHOD jinit_CategoryEntityFactory_0()
   METHOD getCategoryEntityInstance_0()
ENDCLASS

CREATE CLASS CategoryEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CategoryEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryEntityFactory_jstatics
    ::f_instance := CategoryEntityFactory():jinit_CategoryEntityFactory_0()
   RETURN Self

METHOD initFields_CategoryEntityFactory() CLASS CategoryEntityFactory
   CategoryEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS CategoryEntityFactory_jstatics
        RETURN CategoryEntityFactory_jcls():f_instance

    
METHOD jinit_CategoryEntityFactory_0() CLASS CategoryEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryEntityFactory()
   RETURN Self

    
METHOD getCategoryEntityInstance_0() CLASS CategoryEntityFactory
   LOCAL jvrv, jvx := "", jvcN71128, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := CategoryEntity():jinit_CategoryEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71128
            IF ValType( jvcN71128 ) != "C"
                jvcN71128 := JR_Caught( jvcN71128 )
                IF JR_InstanceOf( jvcN71128, "Exception" )
                l_e := jvcN71128
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getCategoryEntityInstance()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71128 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



