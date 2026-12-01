// Generated Code Do Not Modify
// package org.allbinary.game.init
#include "hbclass.ch"

CREATE CLASS BaseGameInitialization INHERIT JObject
   VAR f_resourceInitializationArray
   VAR f_portion INIT 0
   VAR f_initialized INIT .F.
   VAR f_EARLY_RESOURCES INIT 0
   VAR f_GAME_RESOURCES INIT 0
   VAR f_EARLY_CHANGABLE_RESOURCES INIT 0
   VAR f_GAME_CHANGABLE_RESOURCES INIT 0
   VAR f_gameInitialized INIT .F.
   VAR f_allLoaded INIT .F.
   METHOD initFields_BaseGameInitialization()
   METHOD jifaces()
   METHOD jinit_BaseGameInitialization_2(l_resourceInitializationArray, l_portion)
   METHOD initKey_1(l_portion)
   METHOD initKeyMapping_2(l_abeClientInformation, l_portion)
   METHOD init_3(l_abeClientInformation, l_commandListener, l_level)
   METHOD resourceInitialization_1(l_level)
   METHOD resourceAnimationChange_0()
   METHOD clearResources_0()
   METHOD setGameInitialized_1(l_gameInitialized)
   METHOD isGameInitialized_0()
   METHOD getPortion_0()
   METHOD setInitialized_1(l_initialized)
   METHOD isInitialized_0()
ENDCLASS

CREATE CLASS BaseGameInitialization_jstatics
   VAR f_NULL_BASE_GAME_INITIALIZATION
   METHOD jclinit()
ENDCLASS

FUNCTION BaseGameInitialization_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseGameInitialization_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseGameInitialization_jstatics
    ::f_NULL_BASE_GAME_INITIALIZATION := BaseGameInitialization():jinit_BaseGameInitialization_2( JR_NewArray( 0, NIL ), 0 )
   RETURN Self

METHOD initFields_BaseGameInitialization() CLASS BaseGameInitialization
   BaseGameInitialization_jcls()
    ::f_EARLY_RESOURCES := 0
    ::f_GAME_RESOURCES := 1
    ::f_EARLY_CHANGABLE_RESOURCES := 2
    ::f_GAME_CHANGABLE_RESOURCES := 3
   RETURN Self

METHOD jifaces() CLASS BaseGameInitialization
   RETURN " GameInitializationInterface " + ::JObject:jifaces()

    
METHOD jinit_BaseGameInitialization_2(l_resourceInitializationArray, l_portion) CLASS BaseGameInitialization
   ::JObject:jinit_JObject_0()
   ::initFields_BaseGameInitialization()
        Self:f_resourceInitializationArray := l_resourceInitializationArray
        Self:f_portion := l_portion
   RETURN Self

    
METHOD initKey_1(l_portion) CLASS BaseGameInitialization
    RETURN NIL

    
METHOD initKeyMapping_2(l_abeClientInformation, l_portion) CLASS BaseGameInitialization
        IF ChangedGameFeatureListener_jcls():getInstance_0():isChangedFeature_1( InputFeatureFactory_jcls():getInstance_0():f_INPUT_MAPPING )
            PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():init_1( l_abeClientInformation )
            ProgressCanvasFactory_jcls():getInstance_0():addNormalPortion_2( 50, e"Game Keys" )
            ChangedGameFeatureListener_jcls():getInstance_0():remove_1( InputFeatureFactory_jcls():getInstance_0():f_INPUT_MAPPING )
        ENDIF
    RETURN NIL

    
METHOD init_3(l_abeClientInformation, l_commandListener, l_level) CLASS BaseGameInitialization
   LOCAL l_resourceLoadingLevelFactory, l_localPortion, l_progressCanvas
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory_jcls():getInstance_0()
        IF ( ( ! ::isInitialized_0() ) .AND. (( ( l_level == l_resourceLoadingLevelFactory:f_LOAD_ALL:getLevel_0() ) .OR. ( l_level == l_resourceLoadingLevelFactory:f_LOAD_EARLY:getLevel_0() ) )) )
            l_localPortion := 40
            IF ( l_level == l_resourceLoadingLevelFactory:f_LOAD_EARLY:getLevel_0() )
                l_localPortion := 8
            ENDIF
            ::setInitialized_1( .T. )
            ::initKey_1( ::getPortion_0() )
            ::initKeyMapping_2( l_abeClientInformation, ::getPortion_0() )
            GameKeyEventFactory_jcls():getInstance_0():init_0()
            l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
            l_progressCanvas:addNormalPortion_2( l_localPortion, e"Game Key Events" )
            BasicTouchInputFactory_jcls():getInstance_0():init_1( PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
            CancelTouchButtonInputFactory_jcls():getInstance_0()
            l_progressCanvas:addNormalPortion_2( l_localPortion, e"Touch Input" )
            CompleteMotionGestureInputToGame_73b7a9af99_jcls():getInstance_0():init_0()
            l_progressCanvas:addNormalPortion_2( l_localPortion, e"Motion Input" )
            GameFeatureImageCacheFactory_jcls():init_0()
            l_progressCanvas:addNormalPortion_2( l_localPortion, e"Image Cache" )
            Self:f_resourceInitializationArray[ Self:f_EARLY_RESOURCES + 1 ]:init_0()
        ENDIF
    RETURN NIL

    
METHOD resourceInitialization_1(l_level) CLASS BaseGameInitialization
   LOCAL l_resourceLoadingLevelFactory
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory_jcls():getInstance_0()
        IF ( ::resourceAnimationChange_0() .AND. ( l_level == l_resourceLoadingLevelFactory:f_LOAD_EARLY:getLevel_0() ) )
            ::clearResources_0()
            Self:f_resourceInitializationArray[ Self:f_EARLY_CHANGABLE_RESOURCES + 1 ]:init_0()
        ENDIF
        IF ( ::resourceAnimationChange_0() .AND. ( l_level == l_resourceLoadingLevelFactory:f_LOAD_ALL:getLevel_0() ) )
            IF Self:f_allLoaded
                ::clearResources_0()
            ENDIF
            IF ( FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():getList_0():size_0() == 0 )
                Self:f_resourceInitializationArray[ Self:f_EARLY_CHANGABLE_RESOURCES + 1 ]:init_0()
            ENDIF
            Self:f_resourceInitializationArray[ Self:f_GAME_CHANGABLE_RESOURCES + 1 ]:init_0()
            Self:f_allLoaded := .T.
        ENDIF
    RETURN NIL

    
METHOD resourceAnimationChange_0() CLASS BaseGameInitialization
   LOCAL l_changedGameFeatureListener, l_gameConfigurationCentral
        l_changedGameFeatureListener := ChangedGameFeatureListener_jcls():getInstance_0()
        l_gameConfigurationCentral := GameConfigurationCentral_jcls():getInstance_0()
        IF l_changedGameFeatureListener:isChangedGameConfiguration_1( l_gameConfigurationCentral:f_SCALE )
            RETURN .T.
        ENDIF
        IF ChangedGameFeatureListener_jcls():getInstance_0():isChangedFeature_1( MainFeatureFactory_jcls():getInstance_0():f_STATIC )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD clearResources_0() CLASS BaseGameInitialization
   LOCAL l_featuredAnimationInterfaceFact_0e08d13740
        Self:f_allLoaded := .F.
        GameFeatureImageCacheFactory_jcls():releaseAll_0()
        l_featuredAnimationInterfaceFact_0e08d13740 := FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0()
        l_featuredAnimationInterfaceFact_0e08d13740:clear_0()
        FeaturedResourceRelativeRelationshipFactory_jcls():getInstance_0():clear_0()
    RETURN NIL

    
METHOD setGameInitialized_1(l_gameInitialized) CLASS BaseGameInitialization
        Self:f_gameInitialized := l_gameInitialized
    RETURN NIL

    
METHOD isGameInitialized_0() CLASS BaseGameInitialization
        RETURN Self:f_gameInitialized

    
METHOD getPortion_0() CLASS BaseGameInitialization
        RETURN Self:f_portion

    
METHOD setInitialized_1(l_initialized) CLASS BaseGameInitialization
        Self:f_initialized := l_initialized
    RETURN NIL

    
METHOD isInitialized_0() CLASS BaseGameInitialization
        RETURN Self:f_initialized



