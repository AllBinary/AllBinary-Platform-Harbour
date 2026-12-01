// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include "hbclass.ch"

CREATE CLASS GameAdStateBase INHERIT JObject
   VAR f_adConfigurationP
   VAR f_advertisementsP
   VAR f_okayToShowAdsP INIT .F.
   METHOD initFields_GameAdStateBase()
   METHOD jinit_GameAdStateBase_1(l_adConfiguration)
   METHOD initViewArray_1(l_viewArray)
   METHOD onStart_1(l_anyType)
   METHOD init_0()
   METHOD isShowingAtLocation_1(l_location)
   METHOD isShowingAt_0()
   METHOD show_0()
   METHOD hide_0()
   METHOD onEvent_1(l_eventObject)
   METHOD processAdState_2(l_gameState, l_gameType)
   METHOD processPageAdState_0()
   METHOD playingAdState_0()
   METHOD playingAdStateWH_2(l_width, l_height)
   METHOD notPlayingAdState_0()
   METHOD setGameIsReady_1(l_gameIsReady)
   METHOD isGameIsReady_0()
   METHOD getAdvertisements_0()
   METHOD getAdConfiguration_0()
   METHOD isOkayToShowPageAd_0()
   METHOD setOkayToShowAds_1(l_okayToShowAds)
   METHOD isOkayToShowAds_0()
   METHOD isEnabled_0()
ENDCLASS

CREATE CLASS GameAdStateBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameAdStateBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameAdStateBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameAdStateBase_jstatics
   RETURN Self

METHOD initFields_GameAdStateBase() CLASS GameAdStateBase
   GameAdStateBase_jcls()
    ::f_advertisementsP := Advertisements():jinit_Advertisements_0()
   RETURN Self

    
METHOD jinit_GameAdStateBase_1(l_adConfiguration) CLASS GameAdStateBase
   ::JObject:jinit_JObject_0()
   ::initFields_GameAdStateBase()
        Self:f_adConfigurationP := l_adConfiguration
   RETURN Self

    
METHOD initViewArray_1(l_viewArray) CLASS GameAdStateBase
    RETURN NIL

    
METHOD onStart_1(l_anyType) CLASS GameAdStateBase
        ::init_0()
    RETURN NIL

    
METHOD init_0() CLASS GameAdStateBase
    RETURN NIL

    
METHOD isShowingAtLocation_1(l_location) CLASS GameAdStateBase
        RETURN .F.

    
METHOD isShowingAt_0() CLASS GameAdStateBase
        RETURN .F.

    
METHOD show_0() CLASS GameAdStateBase
    RETURN NIL

    
METHOD hide_0() CLASS GameAdStateBase
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS GameAdStateBase
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD processAdState_2(l_gameState, l_gameType) CLASS GameAdStateBase
    RETURN NIL

    
METHOD processPageAdState_0() CLASS GameAdStateBase
    RETURN NIL

    
METHOD playingAdState_0() CLASS GameAdStateBase
    RETURN NIL

    
METHOD playingAdStateWH_2(l_width, l_height) CLASS GameAdStateBase
    RETURN NIL

    
METHOD notPlayingAdState_0() CLASS GameAdStateBase
    RETURN NIL

    
METHOD setGameIsReady_1(l_gameIsReady) CLASS GameAdStateBase
    RETURN NIL

    
METHOD isGameIsReady_0() CLASS GameAdStateBase
        RETURN .F.

    
METHOD getAdvertisements_0() CLASS GameAdStateBase
        RETURN Self:f_advertisementsP

    
METHOD getAdConfiguration_0() CLASS GameAdStateBase
        RETURN Self:f_adConfigurationP

    
METHOD isOkayToShowPageAd_0() CLASS GameAdStateBase
        RETURN .F.

    
METHOD setOkayToShowAds_1(l_okayToShowAds) CLASS GameAdStateBase
        Self:f_okayToShowAdsP := l_okayToShowAds
    RETURN NIL

    
METHOD isOkayToShowAds_0() CLASS GameAdStateBase
        RETURN Self:f_okayToShowAdsP

    
METHOD isEnabled_0() CLASS GameAdStateBase
        RETURN .F.



