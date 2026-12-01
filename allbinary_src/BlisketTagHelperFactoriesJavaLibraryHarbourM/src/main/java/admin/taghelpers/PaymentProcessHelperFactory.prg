// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentProcessHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_PaymentProcessHelperFactory METHOD jm1()
   METHOD jinit_PaymentProcessHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PaymentProcessHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentProcessHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentProcessHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentProcessHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentProcessHelperFactory
   PaymentProcessHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PaymentProcessHelperFactory_0() CLASS PaymentProcessHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_PaymentProcessHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PaymentProcessHelperFactory
   LOCAL jvrv, jvx := "", jvcN68697, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := PaymentProcessHelper():jinit_PaymentProcessHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68697
            IF ValType( jvcN68697 ) != "C"
                jvcN68697 := JR_Caught( jvcN68697 )
                IF JR_InstanceOf( jvcN68697, "Exception" )
                l_e := jvcN68697
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68697 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



