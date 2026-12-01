// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS BasicPaymentTypeUtil INHERIT JObject
   VAR f_paymentTypeVector
   METHOD initFields_BasicPaymentTypeUtil()
   METHOD jinit_BasicPaymentTypeUtil_0()
   METHOD add_1(l_paymentType)
   METHOD get_1(l_paymentTypeString)
   METHOD isContain_1(l_paymentType)
   METHOD difference_1(l_a_PaymentTypeVector)
ENDCLASS

CREATE CLASS BasicPaymentTypeUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicPaymentTypeUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicPaymentTypeUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicPaymentTypeUtil_jstatics
    ::f_instance := BasicPaymentTypeUtil():jinit_BasicPaymentTypeUtil_0()
   RETURN Self

METHOD initFields_BasicPaymentTypeUtil() CLASS BasicPaymentTypeUtil
   BasicPaymentTypeUtil_jcls()
    ::f_paymentTypeVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
    
METHOD getInstance_0() CLASS BasicPaymentTypeUtil_jstatics
        RETURN BasicPaymentTypeUtil_jcls():f_instance

    
METHOD jinit_BasicPaymentTypeUtil_0() CLASS BasicPaymentTypeUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BasicPaymentTypeUtil()
   RETURN Self

    
METHOD add_1(l_paymentType) CLASS BasicPaymentTypeUtil
        Self:f_paymentTypeVector:add_1( l_paymentType )
    RETURN NIL

    
METHOD get_1(l_paymentTypeString) CLASS BasicPaymentTypeUtil
   LOCAL l_size, l_i, jvforN67767, l_paymentType
        l_size := Self:f_paymentTypeVector:size_0()
        l_i := 0
        jvforN67767 := .T.
        DO WHILE IIF( jvforN67767, ( jvforN67767 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_paymentType := Self:f_paymentTypeVector:get_1( l_i )
            IF ( l_paymentType:getName_0():compareTo_1( l_paymentTypeString ) == 0 )
                RETURN l_paymentType
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Unknown PaymentType: " + l_paymentTypeString ) ) ) )

    
METHOD isContain_1(l_paymentType) CLASS BasicPaymentTypeUtil
        RETURN Self:f_paymentTypeVector:contains_1( l_paymentType )

    
METHOD difference_1(l_a_PaymentTypeVector) CLASS BasicPaymentTypeUtil
   LOCAL l_diff, l_size, l_i, jvforN68237, l_paymentType
        l_diff := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := Self:f_paymentTypeVector:size_0()
        l_i := 0
        jvforN68237 := .T.
        DO WHILE IIF( jvforN68237, ( jvforN68237 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_paymentType := Self:f_paymentTypeVector:get_1( l_i )
            IF ( ! l_a_PaymentTypeVector:contains_1( l_paymentType ) )
                l_diff:add_1( l_paymentType )
            ENDIF
        ENDDO
        RETURN l_diff



