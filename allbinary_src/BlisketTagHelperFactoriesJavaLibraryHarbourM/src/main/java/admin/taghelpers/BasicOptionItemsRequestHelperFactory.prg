// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicOptionItemsRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_BasicOptionItemsReque_ac0a332e3b METHOD jm1()
   MESSAGE jinit_BasicOptionItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasicOptionItemsRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicOptionItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicOptionItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicOptionItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicOptionItemsRequestHelperFactory
   BasicOptionItemsRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS BasicOptionItemsRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_BasicOptionItemsReque_ac0a332e3b()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasicOptionItemsRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68751, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := BasicOptionItemsRequestHelper():jinit_BasicOptionItemsRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68751
            IF ValType( jvcN68751 ) != "C"
                jvcN68751 := JR_Caught( jvcN68751 )
                IF JR_InstanceOf( jvcN68751, "Exception" )
                l_e := jvcN68751
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68751 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



