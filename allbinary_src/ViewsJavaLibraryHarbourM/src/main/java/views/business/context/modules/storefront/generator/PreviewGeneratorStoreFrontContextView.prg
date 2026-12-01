// Generated Code Do Not Modify
// package views.business.context.modules.storefront.generator
#include "hbclass.ch"

CREATE CLASS PreviewGeneratorStoreFrontContextView INHERIT GeneratorStoreFrontContextView
   VAR f_logUtil
   MESSAGE initFields_PreviewGeneratorStore_8865e3bcd0 METHOD jm1()
   MESSAGE jinit_PreviewGeneratorStoreFront_389c8bbfa9 METHOD jm2(l_transformInfoInterface)
   METHOD view_0()
ENDCLASS

CREATE CLASS PreviewGeneratorStoreFrontContextView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PreviewGeneratorStoreFrontContextView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreviewGeneratorStoreFrontContextView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreviewGeneratorStoreFrontContextView_jstatics
   RETURN Self

METHOD jm1() CLASS PreviewGeneratorStoreFrontContextView
   PreviewGeneratorStoreFrontContextView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_transformInfoInterface) CLASS PreviewGeneratorStoreFrontContextView
        ::GeneratorStoreFrontContextView:jinit_GeneratorStoreFrontContextView_1( l_transformInfoInterface )
        ::initFields_PreviewGeneratorStore_8865e3bcd0()
   RETURN Self

    
METHOD view_0() CLASS PreviewGeneratorStoreFrontContextView
   LOCAL l_httpTransformInfoInterface, jvrv, jvx := "", jvcN69806, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
            l_httpTransformInfoInterface:getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_PARTIAL, ( CommonSeps_jcls():getInstance_0():f_SPACE + TransformInfosData_jcls():getInstance_0():f_PREVIEW ) )
            jvrv := ::view_1( TransformInfosData_jcls():getInstance_0():f_PREVIEW )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69806
            IF ValType( jvcN69806 ) != "C"
                jvcN69806 := JR_Caught( jvcN69806 )
                IF JR_InstanceOf( jvcN69806, "Exception" )
                l_e := jvcN69806
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69806 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



