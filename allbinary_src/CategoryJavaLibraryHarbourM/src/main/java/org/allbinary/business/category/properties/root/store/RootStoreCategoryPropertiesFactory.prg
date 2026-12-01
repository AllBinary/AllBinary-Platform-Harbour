// Generated Code Do Not Modify
// package org.allbinary.business.category.properties.root.store
#include "hbclass.ch"

CREATE CLASS RootStoreCategoryPropertiesFactory INHERIT JObject
   VAR f_logUtil
   VAR f_categoryPropertiesInterface
   MESSAGE initFields_RootStoreCategoryProp_d59324970b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RootStoreCategoryPropertiesFactory_1 METHOD jm2(l_transformInfoInterface)
   MESSAGE jinit_RootStoreCategoryPropertie_bf0835f3fe METHOD jm3(l_transformInfoInterface, l_abPath)
   MESSAGE jinit_RootStoreCategoryPropertie_1b1aabdc1a METHOD jm4(l_transformInfoInterface, l_node)
   MESSAGE jinit_RootStoreCategoryPropertie_23710f2456 METHOD jm5(l_transformInfoInterface, l_categoryPropertiesHashMap)
   METHOD getInstance_0()
   MESSAGE jinit_RootStoreCategoryPropertiesFactory_2 METHOD jm6(a1, a2)
ENDCLASS

CREATE CLASS RootStoreCategoryPropertiesFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RootStoreCategoryPropertiesFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RootStoreCategoryPropertiesFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RootStoreCategoryPropertiesFactory_jstatics
   RETURN Self

METHOD jm1() CLASS RootStoreCategoryPropertiesFactory
   RootStoreCategoryPropertiesFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS RootStoreCategoryPropertiesFactory
   RETURN " CategoryPropertiesFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS RootStoreCategoryPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreCategoryProp_d59324970b()
        Self:f_categoryPropertiesInterface := RootStoreCategoryProperties():jinit_RootStoreCategoryProperties_1( l_transformInfoInterface )
   RETURN Self

    
METHOD jm3(l_transformInfoInterface, l_abPath) CLASS RootStoreCategoryPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreCategoryProp_d59324970b()
        Self:f_categoryPropertiesInterface := RootStoreCategoryProperties():jinit_RootStoreCategoryProperties_2( l_transformInfoInterface, l_abPath )
   RETURN Self

    
METHOD jm4(l_transformInfoInterface, l_node) CLASS RootStoreCategoryPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreCategoryProp_d59324970b()
        Self:f_categoryPropertiesInterface := RootStoreCategoryProperties():jinit_RootStoreCategoryProperties_2( l_transformInfoInterface, l_node )
   RETURN Self

    
METHOD jm5(l_transformInfoInterface, l_categoryPropertiesHashMap) CLASS RootStoreCategoryPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreCategoryProp_d59324970b()
        Self:f_categoryPropertiesInterface := RootStoreCategoryProperties():jinit_RootStoreCategoryProperties_2( l_transformInfoInterface, l_categoryPropertiesHashMap )
   RETURN Self

    
METHOD getInstance_0() CLASS RootStoreCategoryPropertiesFactory
   LOCAL jvrv, jvx := "", jvcN70472, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_categoryPropertiesInterface
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70472
            IF ValType( jvcN70472 ) != "C"
                jvcN70472 := JR_Caught( jvcN70472 )
                IF JR_InstanceOf( jvcN70472, "Exception" )
                l_e := jvcN70472
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70472 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD jm6(a1, a2) CLASS RootStoreCategoryPropertiesFactory
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "AbPath")
        RETURN ::jinit_RootStoreCategoryPropertie_bf0835f3fe(a1, a2)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "Node")
        RETURN ::jinit_RootStoreCategoryPropertie_1b1aabdc1a(a1, a2)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "HashMap")
        RETURN ::jinit_RootStoreCategoryPropertie_23710f2456(a1, a2)
    ENDIF
    RETURN ::jinit_RootStoreCategoryPropertie_bf0835f3fe(a1, a2)


