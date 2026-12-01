// Generated Code Do Not Modify
// package org.allbinary.data.generator
#include "hbclass.ch"

CREATE CLASS PaymentIdGenerator INHERIT UniqueIdGenerator
   VAR f_IDFILE
   METHOD initFields_PaymentIdGenerator()
   METHOD jinit_PaymentIdGenerator_0()
ENDCLASS

CREATE CLASS PaymentIdGenerator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentIdGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentIdGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentIdGenerator_jstatics
   RETURN Self

METHOD initFields_PaymentIdGenerator() CLASS PaymentIdGenerator
   PaymentIdGenerator_jcls()
    ::f_IDFILE := e"paymentId"
   RETURN Self

    
METHOD jinit_PaymentIdGenerator_0() CLASS PaymentIdGenerator
   LOCAL l_stringBuffer
   ::UniqueIdGenerator:jinit_UniqueIdGenerator_0()
   ::initFields_PaymentIdGenerator()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
        l_stringBuffer:append_1( PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH )
        l_stringBuffer:append_1( Self:f_IDFILE )
        l_stringBuffer:append_1( UniqueIdGenerator_jcls():f_EXT )
        ::UniqueIdGenerator:setFile_2( l_stringBuffer:toString_0(), Self:f_IDFILE )
   RETURN Self



