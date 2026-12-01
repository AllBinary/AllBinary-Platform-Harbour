// Generated Code Do Not Modify
// package org.allbinary.data.generator
#include "hbclass.ch"

CREATE CLASS PaymentGatewayIdGenerator INHERIT UniqueIdGenerator
   VAR f_IDFILE
   METHOD initFields_PaymentGatewayIdGenerator()
   METHOD jinit_PaymentGatewayIdGenerator_0()
ENDCLASS

CREATE CLASS PaymentGatewayIdGenerator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayIdGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayIdGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayIdGenerator_jstatics
   RETURN Self

METHOD initFields_PaymentGatewayIdGenerator() CLASS PaymentGatewayIdGenerator
   PaymentGatewayIdGenerator_jcls()
    ::f_IDFILE := e"paymentgatewayId"
   RETURN Self

    
METHOD jinit_PaymentGatewayIdGenerator_0() CLASS PaymentGatewayIdGenerator
   LOCAL l_stringBuffer
   ::UniqueIdGenerator:jinit_UniqueIdGenerator_0()
   ::initFields_PaymentGatewayIdGenerator()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
        l_stringBuffer:append_1( PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH )
        l_stringBuffer:append_1( Self:f_IDFILE )
        l_stringBuffer:append_1( UniqueIdGenerator_jcls():f_EXT )
        ::UniqueIdGenerator:setFile_2( l_stringBuffer:toString_0(), Self:f_IDFILE )
   RETURN Self



