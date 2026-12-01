// Generated Code Do Not Modify
// package org.allbinary.business.category.properties.root.store.theme
#include "hbclass.ch"

CREATE CLASS RootStoreThemeCategoryPropertiesFactory INHERIT JObject
   VAR f_logUtil
   VAR f_categoryPropertiesInterface
   MESSAGE initFields_RootStoreThemeCategor_0aff92c85e METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RootStoreThemeCategoryProp_75ed57f1f7 METHOD jm2(l_transformInfoInterface)
   MESSAGE jinit_RootStoreThemeCategoryProp_843b8e53ff METHOD jm3(l_transformInfoInterface, l_abPath)
   MESSAGE jinit_RootStoreThemeCategoryProp_a5d4ee485b METHOD jm4(l_transformInfoInterface, l_node)
   MESSAGE jinit_RootStoreThemeCategoryProp_04a8c2c475 METHOD jm5(l_transformInfoInterface, l_categoryPropertiesHashMap)
   METHOD getInstance_0()
   MESSAGE jinit_RootStoreThemeCategoryProp_75ed57f1f8 METHOD jm6(a1, a2)
ENDCLASS

CREATE CLASS RootStoreThemeCategoryPropertiesFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RootStoreThemeCategoryPropertiesFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RootStoreThemeCategoryPropertiesFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RootStoreThemeCategoryPropertiesFactory_jstatics
   RETURN Self

METHOD jm1() CLASS RootStoreThemeCategoryPropertiesFactory
   RootStoreThemeCategoryPropertiesFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS RootStoreThemeCategoryPropertiesFactory
   RETURN " CategoryPropertiesFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS RootStoreThemeCategoryPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreThemeCategor_0aff92c85e()
        Self:f_categoryPropertiesInterface := RootStoreThemeCategoryProperties():jinit_RootStoreThemeCategoryProperties_1( l_transformInfoInterface )
   RETURN Self

    
METHOD jm3(l_transformInfoInterface, l_abPath) CLASS RootStoreThemeCategoryPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreThemeCategor_0aff92c85e()
        Self:f_categoryPropertiesInterface := RootStoreThemeCategoryProperties():jinit_RootStoreThemeCategoryProperties_2( l_transformInfoInterface, l_abPath )
   RETURN Self

    
METHOD jm4(l_transformInfoInterface, l_node) CLASS RootStoreThemeCategoryPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreThemeCategor_0aff92c85e()
        Self:f_categoryPropertiesInterface := RootStoreThemeCategoryProperties():jinit_RootStoreThemeCategoryProperties_2( l_transformInfoInterface, l_node )
   RETURN Self

    
METHOD jm5(l_transformInfoInterface, l_categoryPropertiesHashMap) CLASS RootStoreThemeCategoryPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreThemeCategor_0aff92c85e()
        Self:f_categoryPropertiesInterface := RootStoreThemeCategoryProperties():jinit_RootStoreThemeCategoryProperties_2( l_transformInfoInterface, l_categoryPropertiesHashMap )
   RETURN Self

    
METHOD getInstance_0() CLASS RootStoreThemeCategoryPropertiesFactory
   LOCAL jvrv, jvx := "", jvcN70503, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_categoryPropertiesInterface
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70503
            IF ValType( jvcN70503 ) != "C"
                jvcN70503 := JR_Caught( jvcN70503 )
                IF JR_InstanceOf( jvcN70503, "Exception" )
                l_e := jvcN70503
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70503 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD jm6(a1, a2) CLASS RootStoreThemeCategoryPropertiesFactory
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "AbPath")
        RETURN ::jinit_RootStoreThemeCategoryProp_843b8e53ff(a1, a2)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "Node")
        RETURN ::jinit_RootStoreThemeCategoryProp_a5d4ee485b(a1, a2)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "HashMap")
        RETURN ::jinit_RootStoreThemeCategoryProp_04a8c2c475(a1, a2)
    ENDIF
    RETURN ::jinit_RootStoreThemeCategoryProp_843b8e53ff(a1, a2)


