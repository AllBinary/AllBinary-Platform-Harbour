// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderItemsRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_OrderItemsRequestHelperFactory METHOD jm1()
   MESSAGE jinit_OrderItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS OrderItemsRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS OrderItemsRequestHelperFactory
   OrderItemsRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS OrderItemsRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_OrderItemsRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS OrderItemsRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68480, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := OrderItemsRequestHelper():jinit_OrderItemsRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68480
            IF ValType( jvcN68480 ) != "C"
                jvcN68480 := JR_Caught( jvcN68480 )
                IF JR_InstanceOf( jvcN68480, "Exception" )
                l_e := jvcN68480
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68480 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



