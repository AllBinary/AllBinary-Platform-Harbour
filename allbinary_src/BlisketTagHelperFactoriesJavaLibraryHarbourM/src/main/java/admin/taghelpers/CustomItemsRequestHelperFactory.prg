// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS CustomItemsRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_CustomItemsRequestHelperFactory METHOD jm1()
   MESSAGE jinit_CustomItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS CustomItemsRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CustomItemsRequestHelperFactory
   CustomItemsRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS CustomItemsRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_CustomItemsRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS CustomItemsRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68736, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := CustomItemsRequestHelper():jinit_CustomItemsRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68736
            IF ValType( jvcN68736 ) != "C"
                jvcN68736 := JR_Caught( jvcN68736 )
                IF JR_InstanceOf( jvcN68736, "Exception" )
                l_e := jvcN68736
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68736 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



