// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicGroupItemsRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_BasicGroupItemsReques_756cc8a2cb METHOD jm1()
   MESSAGE jinit_BasicGroupItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasicGroupItemsRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGroupItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGroupItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGroupItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicGroupItemsRequestHelperFactory
   BasicGroupItemsRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS BasicGroupItemsRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_BasicGroupItemsReques_756cc8a2cb()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasicGroupItemsRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68776, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := BasicGroupItemsRequestHelper():jinit_BasicGroupItemsRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68776
            IF ValType( jvcN68776 ) != "C"
                jvcN68776 := JR_Caught( jvcN68776 )
                IF JR_InstanceOf( jvcN68776, "Exception" )
                l_e := jvcN68776
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68776 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



