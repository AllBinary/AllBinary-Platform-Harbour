// Generated Code Do Not Modify
// package org.allbinary.business.category.store.theme
#include "hbclass.ch"

CREATE CLASS StoreThemeCategoryFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_transformInfoInterface
   METHOD initFields_StoreThemeCategoryFactory()
   METHOD jifaces()
   METHOD jinit_StoreThemeCategoryFactory_1(l_transformInfoInterface)
   METHOD getRootInstance_0()
   METHOD getRootInstance_1(l_categoryAbPath)
   METHOD getRootInstanceFromNode_1(l_node)
   METHOD getInstance_2_String_int(l_categoryPath, l_level)
   MESSAGE getInstance_3_CategoryInterface__94bf68975e METHOD jm1(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPath)
   METHOD getInstance_2_Node_int(l_node, l_level)
   MESSAGE getInstance_3_CategoryInterface__ce12d6548f METHOD jm2(l_rootCategoryInterface, l_parentCategoryInterface, l_node)
   METHOD getInstance_2_HashMap_int(l_categoryPropertiesHashMap, l_level)
   MESSAGE getInstance_3_CategoryInterface__00c766dbc1 METHOD jm3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap)
   METHOD getInstance_2(a1, a2)
   METHOD getInstance_3(a1, a2, a3)
ENDCLASS

CREATE CLASS StoreThemeCategoryFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreThemeCategoryFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreThemeCategoryFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreThemeCategoryFactory_jstatics
   RETURN Self

METHOD initFields_StoreThemeCategoryFactory() CLASS StoreThemeCategoryFactory
   StoreThemeCategoryFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS StoreThemeCategoryFactory
   RETURN " CategoryFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_StoreThemeCategoryFactory_1(l_transformInfoInterface) CLASS StoreThemeCategoryFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StoreThemeCategoryFactory()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"StoreCategoryFactory(TransformInfoInterface transformInfoInterface)" )
        ENDIF
        Self:f_transformInfoInterface := l_transformInfoInterface
   RETURN Self

    
METHOD getRootInstance_0() CLASS StoreThemeCategoryFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN71169, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryPropertiesFactoryInterface := RootStoreThemeCategoryPropertiesFactory():jinit_RootStoreThemeCategoryProp_75ed57f1f7( Self:f_transformInfoInterface )
            jvrv := StoreThemeCategory():jinit_StoreThemeCategory_3( Self:f_transformInfoInterface, l_categoryPropertiesFactoryInterface, 0 )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71169
            IF ValType( jvcN71169 ) != "C"
                jvcN71169 := JR_Caught( jvcN71169 )
                IF JR_InstanceOf( jvcN71169, "Exception" )
                l_e := jvcN71169
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getRootInstance()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71169 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getRootInstance_1(l_categoryAbPath) CLASS StoreThemeCategoryFactory
   LOCAL l_level, l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN71494, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_level := CategoryUtil_jcls():getPathLevel_1( l_categoryAbPath )
            l_categoryPropertiesFactoryInterface := RootStoreThemeCategoryPropertiesFactory():jinit_RootStoreThemeCategoryProp_75ed57f1f8( Self:f_transformInfoInterface, l_categoryAbPath )
            jvrv := StoreThemeCategory():jinit_StoreThemeCategory_3( Self:f_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71494
            IF ValType( jvcN71494 ) != "C"
                jvcN71494 := JR_Caught( jvcN71494 )
                IF JR_InstanceOf( jvcN71494, "Exception" )
                l_e := jvcN71494
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getRootInstance(String)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71494 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getRootInstanceFromNode_1(l_node) CLASS StoreThemeCategoryFactory
   LOCAL l_categoryPropertiesFactoryInterface, l_categoryPath, l_level, jvrv, jvx := "", jvcN71901, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryPropertiesFactoryInterface := RootStoreThemeCategoryPropertiesFactory():jinit_RootStoreThemeCategoryProp_75ed57f1f8( Self:f_transformInfoInterface, l_node )
            l_categoryPath := AbPath():jinit_AbPath_2( CategoryUtil_jcls():getNameFromNode_1( l_node ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_level := CategoryUtil_jcls():getPathLevel_1( l_categoryPath )
            jvrv := StoreThemeCategory():jinit_StoreThemeCategory_4( Self:f_transformInfoInterface, l_node, l_categoryPropertiesFactoryInterface, l_level )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71901
            IF ValType( jvcN71901 ) != "C"
                jvcN71901 := JR_Caught( jvcN71901 )
                IF JR_InstanceOf( jvcN71901, "Exception" )
                l_e := jvcN71901
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getRootInstance(node)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71901 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_2_String_int(l_categoryPath, l_level) CLASS StoreThemeCategoryFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN72405, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory():jinit_CategoryPropertiesFactory_1( l_categoryPath )
            jvrv := StoreThemeCategory():jinit_StoreThemeCategory_3( Self:f_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72405
            IF ValType( jvcN72405 ) != "C"
                jvcN72405 := JR_Caught( jvcN72405 )
                IF JR_InstanceOf( jvcN72405, "Exception" )
                l_e := jvcN72405
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getInstance(String, int)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72405 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jm1(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPath) CLASS StoreThemeCategoryFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN72764, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory():jinit_CategoryPropertiesFactory_1( l_categoryPath )
            jvrv := StoreThemeCategory():jinit_StoreThemeCategory_4( Self:f_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72764
            IF ValType( jvcN72764 ) != "C"
                jvcN72764 := JR_Caught( jvcN72764 )
                IF JR_InstanceOf( jvcN72764, "Exception" )
                l_e := jvcN72764
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"getInstance(CategoryInterface, CategoryInterface , String, int)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72764 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_2_Node_int(l_node, l_level) CLASS StoreThemeCategoryFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN73149, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory():jinit_CategoryPropertiesFactory_1( l_node )
            jvrv := StoreThemeCategory():jinit_StoreThemeCategory_3( Self:f_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73149
            IF ValType( jvcN73149 ) != "C"
                jvcN73149 := JR_Caught( jvcN73149 )
                IF JR_InstanceOf( jvcN73149, "Exception" )
                l_e := jvcN73149
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getInstance(Node, int)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN73149 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jm2(l_rootCategoryInterface, l_parentCategoryInterface, l_node) CLASS StoreThemeCategoryFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN73504, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory():jinit_CategoryPropertiesFactory_1( l_node )
            jvrv := StoreThemeCategory():jinit_StoreThemeCategory_4( Self:f_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73504
            IF ValType( jvcN73504 ) != "C"
                jvcN73504 := JR_Caught( jvcN73504 )
                IF JR_InstanceOf( jvcN73504, "Exception" )
                l_e := jvcN73504
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"getInstance(CategoryInterface, CategoryInterface, Node, int)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN73504 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_2_HashMap_int(l_categoryPropertiesHashMap, l_level) CLASS StoreThemeCategoryFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN73885, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory():jinit_CategoryPropertiesFactory_1( l_categoryPropertiesHashMap )
            jvrv := StoreThemeCategory():jinit_StoreThemeCategory_3( Self:f_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73885
            IF ValType( jvcN73885 ) != "C"
                jvcN73885 := JR_Caught( jvcN73885 )
                IF JR_InstanceOf( jvcN73885, "Exception" )
                l_e := jvcN73885
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getInstance(HashMap)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN73885 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jm3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap) CLASS StoreThemeCategoryFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN74244, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory():jinit_CategoryPropertiesFactory_1( l_categoryPropertiesHashMap )
            jvrv := StoreThemeCategory():jinit_StoreThemeCategory_4( Self:f_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74244
            IF ValType( jvcN74244 ) != "C"
                jvcN74244 := JR_Caught( jvcN74244 )
                IF JR_InstanceOf( jvcN74244, "Exception" )
                l_e := jvcN74244
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"getInstance(CategoryInterface, CategoryInterface, HashMap)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN74244 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD getInstance_2(a1, a2) CLASS StoreThemeCategoryFactory
    IF JR_IsStr(a1) .AND. JR_IsInt(a2)
        RETURN ::getInstance_2_String_int(a1, a2)
    ENDIF
    IF JR_IsA(a1, "Node") .AND. JR_IsInt(a2)
        RETURN ::getInstance_2_Node_int(a1, a2)
    ENDIF
    IF JR_IsA(a1, "HashMap") .AND. JR_IsInt(a2)
        RETURN ::getInstance_2_HashMap_int(a1, a2)
    ENDIF
    RETURN ::getInstance_2_String_int(a1, a2)

METHOD getInstance_3(a1, a2, a3) CLASS StoreThemeCategoryFactory
    IF JR_IsA(a1, "CategoryInterface") .AND. JR_IsA(a2, "CategoryInterface") .AND. JR_IsStr(a3)
        RETURN ::getInstance_3_CategoryInterface__94bf68975e(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "CategoryInterface") .AND. JR_IsA(a2, "CategoryInterface") .AND. JR_IsA(a3, "Node")
        RETURN ::getInstance_3_CategoryInterface__ce12d6548f(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "CategoryInterface") .AND. JR_IsA(a2, "CategoryInterface") .AND. JR_IsA(a3, "HashMap")
        RETURN ::getInstance_3_CategoryInterface__00c766dbc1(a1, a2, a3)
    ENDIF
    RETURN ::getInstance_3_CategoryInterface__94bf68975e(a1, a2, a3)


