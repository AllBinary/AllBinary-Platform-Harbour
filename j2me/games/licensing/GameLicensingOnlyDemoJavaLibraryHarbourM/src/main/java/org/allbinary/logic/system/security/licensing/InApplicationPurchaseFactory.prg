// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS InApplicationPurchaseFactory INHERIT JObject
   MESSAGE initFields_InApplicationPurchaseFactory METHOD jm1()
   MESSAGE jinit_InApplicationPurchaseFactory_0 METHOD jm2()
   METHOD init_2(l_anyType, l_stateObject)
   METHOD onCreate_2(l_anyType, l_stateObject)
   METHOD onStart_0()
   METHOD onResult_3(l_requestCode, l_resultCode, l_data)
   METHOD onSaveState_1(l_anyType)
   METHOD onStop_0()
   METHOD onDestroy_0()
   METHOD purchase_1(l_lockableFeature)
   METHOD isPurchased_1(l_lockableFeature)
   METHOD add_1(l_lockableFeature)
   METHOD getUserName_0()
   METHOD isEnabled_0()
ENDCLASS

CREATE CLASS InApplicationPurchaseFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InApplicationPurchaseFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InApplicationPurchaseFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InApplicationPurchaseFactory_jstatics
    ::f_instance := InApplicationPurchaseFactory():jinit_InApplicationPurchaseFactory_0()
   RETURN Self

METHOD jm1() CLASS InApplicationPurchaseFactory
   InApplicationPurchaseFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS InApplicationPurchaseFactory_jstatics
        RETURN InApplicationPurchaseFactory_jcls():f_instance

    
METHOD jm2() CLASS InApplicationPurchaseFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InApplicationPurchaseFactory()
   RETURN Self

    
METHOD init_2(l_anyType, l_stateObject) CLASS InApplicationPurchaseFactory
    RETURN NIL

    
METHOD onCreate_2(l_anyType, l_stateObject) CLASS InApplicationPurchaseFactory
    RETURN NIL

    
METHOD onStart_0() CLASS InApplicationPurchaseFactory
    RETURN NIL

    
METHOD onResult_3(l_requestCode, l_resultCode, l_data) CLASS InApplicationPurchaseFactory
    RETURN NIL

    
METHOD onSaveState_1(l_anyType) CLASS InApplicationPurchaseFactory
    RETURN NIL

    
METHOD onStop_0() CLASS InApplicationPurchaseFactory
    RETURN NIL

    
METHOD onDestroy_0() CLASS InApplicationPurchaseFactory
    RETURN NIL

    
METHOD purchase_1(l_lockableFeature) CLASS InApplicationPurchaseFactory
    RETURN NIL

    
METHOD isPurchased_1(l_lockableFeature) CLASS InApplicationPurchaseFactory
        RETURN .F.

    
METHOD add_1(l_lockableFeature) CLASS InApplicationPurchaseFactory
    RETURN NIL

    
METHOD getUserName_0() CLASS InApplicationPurchaseFactory
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD isEnabled_0() CLASS InApplicationPurchaseFactory
        RETURN .F.



