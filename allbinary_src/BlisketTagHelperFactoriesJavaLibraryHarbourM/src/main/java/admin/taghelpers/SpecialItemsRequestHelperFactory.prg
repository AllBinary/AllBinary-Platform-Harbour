// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS SpecialItemsRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_SpecialItemsRequestHelperFactory METHOD jm1()
   MESSAGE jinit_SpecialItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS SpecialItemsRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialItemsRequestHelperFactory
   SpecialItemsRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS SpecialItemsRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_SpecialItemsRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS SpecialItemsRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68751, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := SpecialItemsRequestHelper():jinit_SpecialItemsRequestHelper_2( l_hashMap, l_pageContext )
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



