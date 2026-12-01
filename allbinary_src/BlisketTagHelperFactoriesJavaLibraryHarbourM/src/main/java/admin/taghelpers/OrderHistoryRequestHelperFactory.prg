// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderHistoryRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_OrderHistoryRequestHelperFactory METHOD jm1()
   MESSAGE jinit_OrderHistoryRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS OrderHistoryRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistoryRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS OrderHistoryRequestHelperFactory
   OrderHistoryRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS OrderHistoryRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_OrderHistoryRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS OrderHistoryRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68485, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := OrderHistoryRequestHelper():jinit_OrderHistoryRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68485
            IF ValType( jvcN68485 ) != "C"
                jvcN68485 := JR_Caught( jvcN68485 )
                IF JR_InstanceOf( jvcN68485, "Exception" )
                l_e := jvcN68485
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68485 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



