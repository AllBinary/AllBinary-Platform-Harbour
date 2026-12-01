// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS ThirdPartyInApplicationPurchaseInterface INHERIT JObject
   MESSAGE jinit_ThirdPartyInApplicationPur_8fc96026c7 METHOD jm1()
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
ENDCLASS

CREATE CLASS ThirdPartyInApplicationPurchaseInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ThirdPartyInApplicationPurchaseInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThirdPartyInApplicationPurchaseInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThirdPartyInApplicationPurchaseInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ThirdPartyInApplicationPurchaseInterface
   RETURN Self

    
METHOD isPurchased_1(l_lockableFeature) CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "isPurchased" ) )
   RETURN NIL

    
METHOD onCreate_2(l_anyType, l_stateObject) CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "onCreate" ) )
   RETURN NIL

    
METHOD onDestroy_0() CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "onDestroy" ) )
   RETURN NIL

    
METHOD onStart_0() CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "onStart" ) )
   RETURN NIL

    
METHOD onActivityResult_3(l_requestCode, l_resultCode, l_dataObject) CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "onActivityResult" ) )
   RETURN NIL

    
METHOD onSaveInstanceState_1(l_anyType) CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "onSaveInstanceState" ) )
   RETURN NIL

    
METHOD onStop_0() CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "onStop" ) )
   RETURN NIL

    
METHOD requestPurchase_1(l_lockableFeature) CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "requestPurchase" ) )
   RETURN NIL

    
METHOD requestReceipts_0() CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "requestReceipts" ) )
   RETURN NIL

    
METHOD add_1(l_lockableFeature) CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "add" ) )
   RETURN NIL

    
METHOD getUserName_0() CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "getUserName" ) )
   RETURN NIL

    
METHOD isEnabled_0() CLASS ThirdPartyInApplicationPurchaseInterface
   Break( JR_AbstractMethod( "isEnabled" ) )
   RETURN NIL



