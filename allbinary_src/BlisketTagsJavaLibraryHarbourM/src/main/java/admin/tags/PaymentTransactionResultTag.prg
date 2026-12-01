// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS PaymentTransactionResultTag INHERIT TableTag
   MESSAGE initFields_PaymentTransactionResultTag METHOD jm1()
   METHOD jinit_PaymentTransactionResultTag_0()
ENDCLASS

CREATE CLASS PaymentTransactionResultTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTransactionResultTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionResultTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionResultTag_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentTransactionResultTag
   PaymentTransactionResultTag_jcls()
   RETURN Self

    
METHOD jinit_PaymentTransactionResultTag_0() CLASS PaymentTransactionResultTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_PaymentTransactionResultTag()
        ::setTagHelperFactory_1( PaymentTransactionResultHelperFactory():jinit_PaymentTransactionResultHe_0c23b0638e() )
        ::setTagRequestHelperFactory_1( PaymentTransactionResultHelperFactory():jinit_PaymentTransactionResultHe_0c23b0638e() )
   RETURN Self



