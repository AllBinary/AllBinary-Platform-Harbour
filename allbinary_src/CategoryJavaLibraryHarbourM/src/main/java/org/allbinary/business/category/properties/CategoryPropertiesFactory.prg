// Generated Code Do Not Modify
// package org.allbinary.business.category.properties
#include "hbclass.ch"

CREATE CLASS CategoryPropertiesFactory INHERIT JObject
   VAR f_logUtil
   VAR f_categoryPropertiesInterface
   METHOD initFields_CategoryPropertiesFactory()
   METHOD jifaces()
   MESSAGE jinit_CategoryPropertiesFactory_1_String METHOD jm1(l_name)
   MESSAGE jinit_CategoryPropertiesFactory_1_Node METHOD jm2(l_node)
   MESSAGE jinit_CategoryPropertiesFactory_1_HashMap METHOD jm3(l_categoryPropertiesHashMap)
   METHOD getInstance_0()
   METHOD jinit_CategoryPropertiesFactory_1(a1)
ENDCLASS

CREATE CLASS CategoryPropertiesFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryPropertiesFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryPropertiesFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryPropertiesFactory_jstatics
   RETURN Self

METHOD initFields_CategoryPropertiesFactory() CLASS CategoryPropertiesFactory
   CategoryPropertiesFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CategoryPropertiesFactory
   RETURN " CategoryPropertiesFactoryInterface " + ::JObject:jifaces()

    
METHOD jm1(l_name) CLASS CategoryPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryPropertiesFactory()
        Self:f_categoryPropertiesInterface := CategoryProperties():jinit_CategoryProperties_1( l_name )
   RETURN Self

    
METHOD jm2(l_node) CLASS CategoryPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryPropertiesFactory()
        Self:f_categoryPropertiesInterface := CategoryProperties():jinit_CategoryProperties_1( l_node )
   RETURN Self

    
METHOD jm3(l_categoryPropertiesHashMap) CLASS CategoryPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryPropertiesFactory()
        Self:f_categoryPropertiesInterface := CategoryProperties():jinit_CategoryProperties_1( l_categoryPropertiesHashMap )
   RETURN Self

    
METHOD getInstance_0() CLASS CategoryPropertiesFactory
   LOCAL jvrv, jvx := "", jvcN69602, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_categoryPropertiesInterface
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69602
            IF ValType( jvcN69602 ) != "C"
                jvcN69602 := JR_Caught( jvcN69602 )
                IF JR_InstanceOf( jvcN69602, "Exception" )
                l_e := jvcN69602
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69602 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD jinit_CategoryPropertiesFactory_1(a1) CLASS CategoryPropertiesFactory
    IF JR_IsStr(a1)
        RETURN ::jinit_CategoryPropertiesFactory_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_CategoryPropertiesFactory_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_CategoryPropertiesFactory_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_CategoryPropertiesFactory_1_String(a1)


