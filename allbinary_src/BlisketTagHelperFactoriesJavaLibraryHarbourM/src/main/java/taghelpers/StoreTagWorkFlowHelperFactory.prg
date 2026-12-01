// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS StoreTagWorkFlowHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_StoreTagWorkFlowHelperFactory METHOD jm1()
   MESSAGE jinit_StoreTagWorkFlowHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS StoreTagWorkFlowHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreTagWorkFlowHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreTagWorkFlowHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreTagWorkFlowHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS StoreTagWorkFlowHelperFactory
   StoreTagWorkFlowHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS StoreTagWorkFlowHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_StoreTagWorkFlowHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS StoreTagWorkFlowHelperFactory
   LOCAL jvrv, jvx := "", jvcN68636, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := StoreTagWorkFlowHelper():jinit_StoreTagWorkFlowHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68636
            IF ValType( jvcN68636 ) != "C"
                jvcN68636 := JR_Caught( jvcN68636 )
                IF JR_InstanceOf( jvcN68636, "Exception" )
                l_e := jvcN68636
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68636 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



