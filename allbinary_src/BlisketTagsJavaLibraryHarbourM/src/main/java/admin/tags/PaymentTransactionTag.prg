// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS PaymentTransactionTag INHERIT TableTag
   METHOD initFields_PaymentTransactionTag()
   METHOD jinit_PaymentTransactionTag_0()
ENDCLASS

CREATE CLASS PaymentTransactionTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTransactionTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionTag_jstatics
   RETURN Self

METHOD initFields_PaymentTransactionTag() CLASS PaymentTransactionTag
   PaymentTransactionTag_jcls()
   RETURN Self

    
METHOD jinit_PaymentTransactionTag_0() CLASS PaymentTransactionTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_PaymentTransactionTag()
        ::setTagHelperFactory_1( PaymentTransactionHelperFactory():jinit_PaymentTransactionHelperFactory_0() )
        ::setTagRequestHelperFactory_1( PaymentTransactionHelperFactory():jinit_PaymentTransactionHelperFactory_0() )
   RETURN Self



