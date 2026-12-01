// Generated Code Do Not Modify
// package org.allbinary.business.category
#include "hbclass.ch"

CREATE CLASS CategoryAbstractFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_CategoryAbstractFactory()
   METHOD jifaces()
   METHOD jinit_CategoryAbstractFactory_0()
   METHOD getRootInstance_0()
   METHOD getRootInstance_1(l_categoryAbPath)
   METHOD getRootInstanceFromNode_1(l_node)
   METHOD getInstance_1_String(l_categoryName)
   MESSAGE getInstance_3_CategoryInterface__94bf68975e METHOD jm1(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryName)
   METHOD getInstance_1_Node(l_node)
   MESSAGE getInstance_3_CategoryInterface__ce12d6548f METHOD jm2(l_rootCategoryInterface, l_parentCategoryInterface, l_node)
   MESSAGE getInstance_3_CategoryInterface__00c766dbc1 METHOD jm3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap)
   METHOD getInstance_1(a1)
   METHOD getInstance_3(a1, a2, a3)
ENDCLASS

CREATE CLASS CategoryAbstractFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryAbstractFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryAbstractFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryAbstractFactory_jstatics
   RETURN Self

METHOD initFields_CategoryAbstractFactory() CLASS CategoryAbstractFactory
   CategoryAbstractFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CategoryAbstractFactory
   RETURN " CategoryFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_CategoryAbstractFactory_0() CLASS CategoryAbstractFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryAbstractFactory()
   RETURN Self

    
METHOD getRootInstance_0() CLASS CategoryAbstractFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getRootInstance_1(l_categoryAbPath) CLASS CategoryAbstractFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getRootInstanceFromNode_1(l_node) CLASS CategoryAbstractFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getInstance_1_String(l_categoryName) CLASS CategoryAbstractFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN70417, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getInstance(String)" )
            ENDIF
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory():jinit_CategoryPropertiesFactory_1( l_categoryName )
            jvrv := Category():jinit_Category_1( l_categoryPropertiesFactoryInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70417
            IF ValType( jvcN70417 ) != "C"
                jvcN70417 := JR_Caught( jvcN70417 )
                IF JR_InstanceOf( jvcN70417, "Exception" )
                l_e := jvcN70417
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getInstance(String, int)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70417 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jm1(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryName) CLASS CategoryAbstractFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN70858, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getInstance(CategoryInterface, CategoryInterface, String)" )
            ENDIF
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory():jinit_CategoryPropertiesFactory_1( l_categoryName )
            jvrv := Category():jinit_Category_3( l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70858
            IF ValType( jvcN70858 ) != "C"
                jvcN70858 := JR_Caught( jvcN70858 )
                IF JR_InstanceOf( jvcN70858, "Exception" )
                l_e := jvcN70858
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getInstance(CategoryInterface, CategoryInterface , String, int)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70858 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_1_Node(l_node) CLASS CategoryAbstractFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN71349, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getInstance(Node)" )
            ENDIF
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory():jinit_CategoryPropertiesFactory_1( l_node )
            jvrv := Category():jinit_Category_1( l_categoryPropertiesFactoryInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71349
            IF ValType( jvcN71349 ) != "C"
                jvcN71349 := JR_Caught( jvcN71349 )
                IF JR_InstanceOf( jvcN71349, "Exception" )
                l_e := jvcN71349
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getInstance(Node, int)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71349 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jm2(l_rootCategoryInterface, l_parentCategoryInterface, l_node) CLASS CategoryAbstractFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN71786, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getInstance(CategoryInterface, CategoryInterface, Node)" )
            ENDIF
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory():jinit_CategoryPropertiesFactory_1( l_node )
            jvrv := Category():jinit_Category_3( l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71786
            IF ValType( jvcN71786 ) != "C"
                jvcN71786 := JR_Caught( jvcN71786 )
                IF JR_InstanceOf( jvcN71786, "Exception" )
                l_e := jvcN71786
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"getInstance(CategoryInterface, CategoryInterface, Node, int)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71786 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jm3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap) CLASS CategoryAbstractFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN72274, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getInstance(CategoryInterface, CategoryInterface, HashMap)" )
            ENDIF
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory():jinit_CategoryPropertiesFactory_1( l_categoryPropertiesHashMap )
            jvrv := Category():jinit_Category_3( l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72274
            IF ValType( jvcN72274 ) != "C"
                jvcN72274 := JR_Caught( jvcN72274 )
                IF JR_InstanceOf( jvcN72274, "Exception" )
                l_e := jvcN72274
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORYERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"getInstance(CategoryInterface, CategoryInterface, HashMap)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72274 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD getInstance_1(a1) CLASS CategoryAbstractFactory
    IF JR_IsStr(a1)
        RETURN ::getInstance_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "Node")
        RETURN ::getInstance_1_Node(a1)
    ENDIF
    RETURN ::getInstance_1_String(a1)

METHOD getInstance_3(a1, a2, a3) CLASS CategoryAbstractFactory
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


