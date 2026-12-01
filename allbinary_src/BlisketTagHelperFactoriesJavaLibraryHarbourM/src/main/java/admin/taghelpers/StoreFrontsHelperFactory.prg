// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StoreFrontsHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_StoreFrontsHelperFactory()
   METHOD jinit_StoreFrontsHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS StoreFrontsHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontsHelperFactory_jstatics
   RETURN Self

METHOD initFields_StoreFrontsHelperFactory() CLASS StoreFrontsHelperFactory
   StoreFrontsHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreFrontsHelperFactory_0() CLASS StoreFrontsHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_StoreFrontsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS StoreFrontsHelperFactory
   LOCAL jvrv, jvx := "", jvcN68677, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := StoreFrontsHelper():jinit_StoreFrontsHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68677
            IF ValType( jvcN68677 ) != "C"
                jvcN68677 := JR_Caught( jvcN68677 )
                IF JR_InstanceOf( jvcN68677, "Exception" )
                l_e := jvcN68677
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68677 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



