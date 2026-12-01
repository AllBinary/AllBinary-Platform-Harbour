// Generated Code Do Not Modify
// package org.allbinary.business.category.store
#include "hbclass.ch"

CREATE CLASS StoreCategoryFactory INHERIT CategoryAbstractFactory
   VAR f_logUtil
   VAR f_transformInfoInterface
   METHOD initFields_StoreCategoryFactory()
   METHOD jifaces()
   METHOD jinit_StoreCategoryFactory_1(l_transformInfoInterface)
   METHOD getRootInstance_0()
   METHOD getRootInstance_1(l_categoryPath)
   METHOD getRootInstanceFromNode_1(l_node)
ENDCLASS

CREATE CLASS StoreCategoryFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreCategoryFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreCategoryFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreCategoryFactory_jstatics
   RETURN Self

METHOD initFields_StoreCategoryFactory() CLASS StoreCategoryFactory
   StoreCategoryFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS StoreCategoryFactory
   RETURN " CategoryFactoryInterface " + ::CategoryAbstractFactory:jifaces()

    
METHOD jinit_StoreCategoryFactory_1(l_transformInfoInterface) CLASS StoreCategoryFactory
   ::CategoryAbstractFactory:jinit_CategoryAbstractFactory_0()
   ::initFields_StoreCategoryFactory()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"StoreCategoryFactory(TransformInfoInterface transformInfoInterface)" )
        ENDIF
        Self:f_transformInfoInterface := l_transformInfoInterface
   RETURN Self

    
METHOD getRootInstance_0() CLASS StoreCategoryFactory
   LOCAL l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN70956, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryPropertiesFactoryInterface := RootStoreCategoryPropertiesFactory():jinit_RootStoreCategoryPropertiesFactory_1( Self:f_transformInfoInterface )
            jvrv := Category():jinit_Category_1( l_categoryPropertiesFactoryInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70956
            IF ValType( jvcN70956 ) != "C"
                jvcN70956 := JR_Caught( jvcN70956 )
                IF JR_InstanceOf( jvcN70956, "Exception" )
                l_e := jvcN70956
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getInstance(String, int)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70956 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getRootInstance_1(l_categoryPath) CLASS StoreCategoryFactory
   LOCAL l_level, l_categoryPropertiesFactoryInterface, jvrv, jvx := "", jvcN71266, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_level := CategoryUtil_jcls():getPathLevel_1( l_categoryPath )
            l_categoryPropertiesFactoryInterface := RootStoreCategoryPropertiesFactory():jinit_RootStoreCategoryPropertiesFactory_2( Self:f_transformInfoInterface, l_categoryPath )
            jvrv := Category():jinit_Category_2( l_categoryPropertiesFactoryInterface, l_level )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71266
            IF ValType( jvcN71266 ) != "C"
                jvcN71266 := JR_Caught( jvcN71266 )
                IF JR_InstanceOf( jvcN71266, "Exception" )
                l_e := jvcN71266
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"getInstance(String, int)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71266 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getRootInstanceFromNode_1(l_node) CLASS StoreCategoryFactory
   LOCAL l_categoryPropertiesFactoryInterface, l_categoryPath, l_level, jvrv, jvx := "", jvcN71659, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryPropertiesFactoryInterface := RootStoreCategoryPropertiesFactory():jinit_RootStoreCategoryPropertiesFactory_2( Self:f_transformInfoInterface, l_node )
            l_categoryPath := AbPath():jinit_AbPath_2( CategoryUtil_jcls():getNameFromNode_1( l_node ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_level := CategoryUtil_jcls():getPathLevel_1( l_categoryPath )
            jvrv := Category():jinit_Category_2( l_categoryPropertiesFactoryInterface, l_level )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71659
            IF ValType( jvcN71659 ) != "C"
                jvcN71659 := JR_Caught( jvcN71659 )
                IF JR_InstanceOf( jvcN71659, "Exception" )
                l_e := jvcN71659
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getInstance(String, int)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71659 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



