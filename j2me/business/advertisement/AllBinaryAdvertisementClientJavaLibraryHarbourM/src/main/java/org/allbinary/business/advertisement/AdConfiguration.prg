// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include "hbclass.ch"

CREATE CLASS AdConfiguration INHERIT JObject
   VAR f_INNERACTIVE
   VAR f_LEADBOLT
   VAR f_ADMOB
   METHOD initFields_AdConfiguration()
   METHOD jinit_AdConfiguration_1(l_advertIdArray)
   METHOD getValidAdSpots_0()
   METHOD process_1(l_gameState)
   METHOD processDemo_1(l_state)
   METHOD setShowAds_0()
   METHOD setToggleAds_1(l_showAds)
   METHOD isShowAds_0()
ENDCLASS

CREATE CLASS AdConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdConfiguration_jstatics
   RETURN Self

METHOD initFields_AdConfiguration() CLASS AdConfiguration
   AdConfiguration_jcls()
   RETURN Self

    
METHOD jinit_AdConfiguration_1(l_advertIdArray) CLASS AdConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_AdConfiguration()
        Self:f_INNERACTIVE := l_advertIdArray[ 1 ]
        Self:f_ADMOB := l_advertIdArray[ 2 ]
        Self:f_LEADBOLT := l_advertIdArray[ 3 ]
   RETURN Self

    
METHOD getValidAdSpots_0() CLASS AdConfiguration
        RETURN JR_NewArray( 0, NIL )

    
METHOD process_1(l_gameState) CLASS AdConfiguration
    RETURN NIL

    
METHOD processDemo_1(l_state) CLASS AdConfiguration
    RETURN NIL

    
METHOD setShowAds_0() CLASS AdConfiguration
    RETURN NIL

    
METHOD setToggleAds_1(l_showAds) CLASS AdConfiguration
    RETURN NIL

    
METHOD isShowAds_0() CLASS AdConfiguration
        RETURN .T.



