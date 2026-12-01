// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS XmlOptionItemsRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_XmlOptionItemsRequest_cd00a54d72 METHOD jm1()
   MESSAGE jinit_XmlOptionItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS XmlOptionItemsRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlOptionItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlOptionItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlOptionItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS XmlOptionItemsRequestHelperFactory
   XmlOptionItemsRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS XmlOptionItemsRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_XmlOptionItemsRequest_cd00a54d72()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS XmlOptionItemsRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68736, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := XmlOptionItemsRequestHelper():jinit_XmlOptionItemsRequestHelper_2( l_hashMap, l_pageContext )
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



