// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicOptionItemsHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_BasicOptionItemsHelperFactory METHOD jm1()
   MESSAGE jinit_BasicOptionItemsHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasicOptionItemsHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicOptionItemsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicOptionItemsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicOptionItemsHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicOptionItemsHelperFactory
   BasicOptionItemsHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS BasicOptionItemsHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_BasicOptionItemsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasicOptionItemsHelperFactory
   LOCAL jvrv, jvx := "", jvcN68552, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := BasicOptionItemsHelper():jinit_BasicOptionItemsHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68552
            IF ValType( jvcN68552 ) != "C"
                jvcN68552 := JR_Caught( jvcN68552 )
                IF JR_InstanceOf( jvcN68552, "Exception" )
                l_e := jvcN68552
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68552 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



