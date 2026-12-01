// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_PaymentHelperFactory()
   METHOD jinit_PaymentHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PaymentHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentHelperFactory_jstatics
   RETURN Self

METHOD initFields_PaymentHelperFactory() CLASS PaymentHelperFactory
   PaymentHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PaymentHelperFactory_0() CLASS PaymentHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_PaymentHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PaymentHelperFactory
   LOCAL jvrv, jvx := "", jvcN85544, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := PaymentHelper():jinit_PaymentHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN85544
            IF ValType( jvcN85544 ) != "C"
                jvcN85544 := JR_Caught( jvcN85544 )
                IF JR_InstanceOf( jvcN85544, "Exception" )
                l_e := jvcN85544
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN85544 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



