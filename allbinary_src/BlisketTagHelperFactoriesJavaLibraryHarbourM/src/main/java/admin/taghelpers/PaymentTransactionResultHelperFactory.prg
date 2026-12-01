// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentTransactionResultHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_PaymentTransactionRes_51358c2236 METHOD jm1()
   MESSAGE jinit_PaymentTransactionResultHe_0c23b0638e METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PaymentTransactionResultHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTransactionResultHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionResultHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionResultHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentTransactionResultHelperFactory
   PaymentTransactionResultHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS PaymentTransactionResultHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_PaymentTransactionRes_51358c2236()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PaymentTransactionResultHelperFactory
   LOCAL jvrv, jvx := "", jvcN68552, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := PaymentTransactionResultHelper():jinit_PaymentTransactionResultHelper_2( l_hashMap, l_pageContext )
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



