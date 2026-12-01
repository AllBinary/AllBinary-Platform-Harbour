// Generated Code Do Not Modify
// package org.allbinary.game.init
#include "hbclass.ch"

CREATE CLASS GameInitializationUtil INHERIT JObject
   VAR f_EVENT
   METHOD initFields_GameInitializationUtil()
   METHOD jinit_GameInitializationUtil_0()
   METHOD initDemo_3(l_abeClientInformation, l_canvas, l_gameInitializationInterfaceFac_58fedd3a7e)
   METHOD initGame_3(l_abeClientInformation, l_canvas, l_gameInitializationInterfaceFac_58fedd3a7e)
ENDCLASS

CREATE CLASS GameInitializationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameInitializationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInitializationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInitializationUtil_jstatics
    ::f_instance := GameInitializationUtil():jinit_GameInitializationUtil_0()
   RETURN Self

METHOD initFields_GameInitializationUtil() CLASS GameInitializationUtil
   GameInitializationUtil_jcls()
    ::f_EVENT := GameInitializedEvent():jinit_GameInitializedEvent_1( Self )
   RETURN Self

METHOD jinit_GameInitializationUtil_0() CLASS GameInitializationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GameInitializationUtil()
   RETURN Self

    
METHOD initDemo_3(l_abeClientInformation, l_canvas, l_gameInitializationInterfaceFac_58fedd3a7e) CLASS GameInitializationUtil
   LOCAL l_mainFeatureFactory, l_gameInitializationInterface, l_features, l_resourceLoadingLevelFactory
        l_mainFeatureFactory := MainFeatureFactory_jcls():getInstance_0()
        IF ChangedGameFeatureListener_jcls():getInstance_0():isChangedFeature_1( l_mainFeatureFactory:f_STATIC )
            l_gameInitializationInterface := l_gameInitializationInterfaceFac_58fedd3a7e:getInstance_0()
            l_features := Features_jcls():getInstance_0()
            IF l_features:isFeature_1( l_mainFeatureFactory:f_LOAD_ALL )
                ::initGame_3( l_abeClientInformation, l_canvas, l_gameInitializationInterfaceFac_58fedd3a7e )
            ELSEIF l_features:isFeature_1( l_mainFeatureFactory:f_LOAD_ONDEMAND )
                l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory_jcls():getInstance_0()
                l_gameInitializationInterface:init_3( l_abeClientInformation, l_canvas:getCustomCommandListener_0(), l_resourceLoadingLevelFactory:f_LOAD_EARLY:getLevel_0() )
                Self:f_EVENT:setResourceLoadingLevel_1( l_resourceLoadingLevelFactory:f_LOAD_EARLY )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( e"No Loading Feature Available" ) ) )
            ENDIF
            GameInitializedEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_EVENT )
        ENDIF
    RETURN NIL

    
METHOD initGame_3(l_abeClientInformation, l_canvas, l_gameInitializationInterfaceFac_58fedd3a7e) CLASS GameInitializationUtil
   LOCAL l_gameInitializationInterface, l_resourceLoadingLevelFactory
        IF ChangedGameFeatureListener_jcls():getInstance_0():isChangedFeature_1( MainFeatureFactory_jcls():getInstance_0():f_STATIC )
            l_gameInitializationInterface := l_gameInitializationInterfaceFac_58fedd3a7e:getInstance_0()
            l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory_jcls():getInstance_0()
            l_gameInitializationInterface:init_3( l_abeClientInformation, l_canvas:getCustomCommandListener_0(), l_resourceLoadingLevelFactory:f_LOAD_ALL:getLevel_0() )
            Self:f_EVENT:setResourceLoadingLevel_1( l_resourceLoadingLevelFactory:f_LOAD_ALL )
            GameInitializedEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_EVENT )
            ChangedGameFeatureListener_jcls():getInstance_0():remove_1( MainFeatureFactory_jcls():getInstance_0():f_STATIC )
        ENDIF
    RETURN NIL

    
METHOD getInstance_0() CLASS GameInitializationUtil_jstatics
        RETURN GameInitializationUtil_jcls():f_instance



