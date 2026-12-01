// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS ThirdPartyInApplicationPurchase INHERIT JObject
   MESSAGE initFields_ThirdPartyInApplicationPurchase METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ThirdPartyInApplicationPurchase_0 METHOD jm2()
   METHOD isPurchased_1(l_lockableFeature)
   METHOD onCreate_2(l_anyType, l_stateObject)
   METHOD onDestroy_0()
   METHOD onStart_0()
   METHOD onActivityResult_3(l_requestCode, l_resultCode, l_dataObject)
   METHOD onSaveInstanceState_1(l_anyType)
   METHOD onStop_0()
   METHOD requestPurchase_1(l_lockableFeature)
   METHOD requestReceipts_0()
   METHOD add_1(l_lockableFeature)
   METHOD getUserName_0()
   METHOD isEnabled_0()
   METHOD requestProducts_0()
ENDCLASS

CREATE CLASS ThirdPartyInApplicationPurchase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ThirdPartyInApplicationPurchase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThirdPartyInApplicationPurchase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThirdPartyInApplicationPurchase_jstatics
   RETURN Self

METHOD jm1() CLASS ThirdPartyInApplicationPurchase
   ThirdPartyInApplicationPurchase_jcls()
   RETURN Self

METHOD jifaces() CLASS ThirdPartyInApplicationPurchase
   RETURN " ThirdPartyInApplicationPurchaseInterface " + ::JObject:jifaces()

METHOD jm2() CLASS ThirdPartyInApplicationPurchase
   ::JObject:jinit_JObject_0()
   ::initFields_ThirdPartyInApplicationPurchase()
   RETURN Self

    
METHOD isPurchased_1(l_lockableFeature) CLASS ThirdPartyInApplicationPurchase
        RETURN .F.

    
METHOD onCreate_2(l_anyType, l_stateObject) CLASS ThirdPartyInApplicationPurchase
    RETURN NIL

    
METHOD onDestroy_0() CLASS ThirdPartyInApplicationPurchase
    RETURN NIL

    
METHOD onStart_0() CLASS ThirdPartyInApplicationPurchase
    RETURN NIL

    
METHOD onActivityResult_3(l_requestCode, l_resultCode, l_dataObject) CLASS ThirdPartyInApplicationPurchase
    RETURN NIL

    
METHOD onSaveInstanceState_1(l_anyType) CLASS ThirdPartyInApplicationPurchase
    RETURN NIL

    
METHOD onStop_0() CLASS ThirdPartyInApplicationPurchase
    RETURN NIL

    
METHOD requestPurchase_1(l_lockableFeature) CLASS ThirdPartyInApplicationPurchase
    RETURN NIL

    
METHOD requestReceipts_0() CLASS ThirdPartyInApplicationPurchase
    RETURN NIL

    
METHOD add_1(l_lockableFeature) CLASS ThirdPartyInApplicationPurchase
    RETURN NIL

    
METHOD getUserName_0() CLASS ThirdPartyInApplicationPurchase
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD isEnabled_0() CLASS ThirdPartyInApplicationPurchase
        RETURN .F.

    
METHOD requestProducts_0() CLASS ThirdPartyInApplicationPurchase
    RETURN NIL



