// Generated Code Do Not Modify
// package views.business.context.modules.storefront.generator
#include "hbclass.ch"

CREATE CLASS GeneratorStoreFrontContextView INHERIT HttpStoreComponentView
   VAR f_logUtil
   MESSAGE initFields_GeneratorStoreFrontContextView METHOD jm1()
   MESSAGE jinit_GeneratorStoreFrontContextView_1 METHOD jm2(l_transformInfoInterface)
   METHOD view_1(l_group)
   METHOD view_0()
ENDCLASS

CREATE CLASS GeneratorStoreFrontContextView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeneratorStoreFrontContextView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeneratorStoreFrontContextView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeneratorStoreFrontContextView_jstatics
   RETURN Self

METHOD jm1() CLASS GeneratorStoreFrontContextView
   GeneratorStoreFrontContextView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_transformInfoInterface) CLASS GeneratorStoreFrontContextView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_GeneratorStoreFrontContextView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD view_1(l_group) CLASS GeneratorStoreFrontContextView
   LOCAL l_result
        l_result := TransformsGeneratorUtil_jcls():getInstance_0():generateComponentsFromObjectConfig_3( Self:f_abeClientInformation, ::getTransformInfoInterface_0(), l_group )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPEXTRAOUTPUT )
            RETURN l_result
        ELSE
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        ENDIF
    RETURN NIL

    
METHOD view_0() CLASS GeneratorStoreFrontContextView
   LOCAL jvrv, jvx := "", jvcN70187, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ::view_1( TransformInfosData_jcls():getInstance_0():f_ALL )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70187
            IF ValType( jvcN70187 ) != "C"
                jvcN70187 := JR_Caught( jvcN70187 )
                IF JR_InstanceOf( jvcN70187, "Exception" )
                l_e := jvcN70187
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70187 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



