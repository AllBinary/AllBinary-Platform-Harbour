// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonResourceAnimationInte_6a130357ac INHERIT BaseResourceAnimationInterfaceFa_be522256c2
   MESSAGE initFields_TouchButtonResourceAn_aa08cb7658 METHOD jm1()
   MESSAGE jinit_TouchButtonResourceAnimati_2fae27c503 METHOD jm2(l_name)
   METHOD init_1(l_level)
   METHOD initImageCache_2(l_imageCache, l_level)
   METHOD isLoadingLevel_1(l_level)
   METHOD isFeature_0()
ENDCLASS

CREATE CLASS TouchButtonResourceAnimationInte_6a130357ac_jstatics
   METHOD jclinit()
   MESSAGE createFactory_0 METHOD jm1()
ENDCLASS

FUNCTION TouchButtonResourceAnimationInte_6a130357ac_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonResourceAnimationInte_6a130357ac_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonResourceAnimationInte_6a130357ac_jstatics
   RETURN Self

METHOD jm1() CLASS TouchButtonResourceAnimationInte_6a130357ac
   TouchButtonResourceAnimationInte_6a130357ac_jcls()
   RETURN Self

    
METHOD jm1() CLASS TouchButtonResourceAnimationInte_6a130357ac_jstatics
        RETURN TouchButtonResourceAnimationInte_6a130357ac():jinit_TouchButtonResourceAnimati_2fae27c503( e"TouchButton Animations" )

    
METHOD jm2(l_name) CLASS TouchButtonResourceAnimationInte_6a130357ac
        ::BaseResourceAnimationInterfaceFa_be522256c2:jinit_BaseResourceAnimationInter_34f2e8dcf2( l_name, StdUtil_jcls():getInstance_0():createHashtable_0(), StdUtil_jcls():getInstance_0():createHashtable_0(), StdUtil_jcls():getInstance_0():createHashtable_0() )
        ::initFields_TouchButtonResourceAn_aa08cb7658()
   RETURN Self

    
METHOD init_1(l_level) CLASS TouchButtonResourceAnimationInte_6a130357ac
        ::initImageCache_2( ImageCacheFactory_jcls():getInstance_0(), l_level )
    RETURN NIL

    
METHOD initImageCache_2(l_imageCache, l_level) CLASS TouchButtonResourceAnimationInte_6a130357ac
   LOCAL l_portion, l_loadingString, l_index, l_progressCanvas, l_touchButtonBlankResource, l_touchButtonGenericActionResource, l_touchButtonStartResource, l_touchButtonUpResource, l_touchButtonDownResource, l_touchButtonTurnLeftResource, l_touchButtonTurnRightResource, l_touchButtonStrafeLeftResource, l_touchButtonStrafeRightResource, l_touchButtonBlankResourceImage, l_touchButtonGenericActionResourceImage, l_touchButtonStartResourceImage, l_touchButtonUpResourceImage, l_touchButtonDownResourceImage, l_touchButtonTurnLeftResourceImage, l_touchButtonTurnRightResourceImage, l_touchButtonStrafeLeftResourceImage, l_touchButtonStrafeRightResourceImage, l_nullAnimationFactory, l_imageCompleteUtil, l_touchButtonStartHintResource
        IF ::isInitialized_0()
            RETURN NIL
        ENDIF
        l_portion := 140
        l_loadingString := StringMaker():jinit_StringMaker_0():append_1( ::toString_0() ):append_1( e" Loading: " ):toString_0()
        l_index := 0
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_progressCanvas:addPortion_3( l_portion, l_loadingString, ( l_index++ ) )
        l_touchButtonBlankResource := TouchButtonBlankResource_jcls():getInstance_0()
        l_touchButtonGenericActionResource := TouchButtonGenericActionResource_jcls():getInstance_0()
        l_touchButtonStartResource := TouchButtonStartResource_jcls():getInstance_0()
        l_touchButtonUpResource := TouchButtonUpResource_jcls():getInstance_0()
        l_touchButtonDownResource := TouchButtonDownResource_jcls():getInstance_0()
        l_touchButtonTurnLeftResource := TouchButtonTurnLeftResource_jcls():getInstance_0()
        l_touchButtonTurnRightResource := TouchButtonTurnRightResource_jcls():getInstance_0()
        l_touchButtonStrafeLeftResource := TouchButtonStrafeLeftResource_jcls():getInstance_0()
        l_touchButtonStrafeRightResource := TouchButtonStrafeRightResource_jcls():getInstance_0()
        l_touchButtonBlankResourceImage := l_imageCache:getWithKey_1( l_touchButtonBlankResource:f_RESOURCE )
        l_touchButtonGenericActionResourceImage := l_imageCache:getWithKey_1( l_touchButtonGenericActionResource:f_RESOURCE )
        l_touchButtonStartResourceImage := l_imageCache:getWithKey_1( l_touchButtonStartResource:f_RESOURCE )
        l_touchButtonUpResourceImage := l_imageCache:getWithKey_1( l_touchButtonUpResource:f_RESOURCE )
        l_touchButtonDownResourceImage := l_imageCache:getWithKey_1( l_touchButtonDownResource:f_RESOURCE )
        l_touchButtonTurnLeftResourceImage := l_imageCache:getWithKey_1( l_touchButtonTurnLeftResource:f_RESOURCE )
        l_touchButtonTurnRightResourceImage := l_imageCache:getWithKey_1( l_touchButtonTurnRightResource:f_RESOURCE )
        l_touchButtonStrafeLeftResourceImage := l_imageCache:getWithKey_1( l_touchButtonStrafeLeftResource:f_RESOURCE )
        l_touchButtonStrafeRightResourceImage := l_imageCache:getWithKey_1( l_touchButtonStrafeRightResource:f_RESOURCE )
        l_nullAnimationFactory := NullAnimationFactory_jcls():getFactoryInstance_0()
        IF OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0():isOverScan_0()
            l_imageCache:getWithKey_1( TouchButtonStartResource_jcls():getInstance_0():f_HINT )
        ENDIF
        l_progressCanvas:addPortion_3( l_portion, l_loadingString, ( l_index++ ) )
        l_imageCompleteUtil := ImageCompleteUtil_jcls():getInstance_0()
        l_progressCanvas:addPortion_3( l_portion, l_loadingString, ( l_index++ ) )
        l_imageCompleteUtil:waitForImage_2( l_touchButtonBlankResourceImage, l_touchButtonBlankResource:f_RESOURCE )
        ::add_2( l_touchButtonBlankResource:f_RESOURCE, OneRowSpriteIndexedAnimationFactory_jcls():createFactory_2( l_touchButtonBlankResourceImage, AnimationBehaviorFactory_jcls():getInstance_0() ) )
        ::add_2( l_touchButtonBlankResource:f_HINT, l_nullAnimationFactory )
        l_progressCanvas:addPortion_3( l_portion, l_loadingString, ( l_index++ ) )
        l_imageCompleteUtil:waitForImage_2( l_touchButtonGenericActionResourceImage, l_touchButtonGenericActionResource:f_RESOURCE )
        ::add_2( l_touchButtonGenericActionResource:f_RESOURCE, OneRowSpriteIndexedAnimationFactory_jcls():createFactory_2( l_touchButtonGenericActionResourceImage, AnimationBehaviorFactory_jcls():getInstance_0() ) )
        ::add_2( l_touchButtonGenericActionResource:f_HINT, l_nullAnimationFactory )
        l_progressCanvas:addPortion_3( l_portion, l_loadingString, ( l_index++ ) )
        l_imageCompleteUtil:waitForImage_2( l_touchButtonStartResourceImage, l_touchButtonStartResource:f_RESOURCE )
        ::add_2( l_touchButtonStartResource:f_RESOURCE, OneRowSpriteIndexedAnimationFactory_jcls():createFactory_2( l_touchButtonStartResourceImage, AnimationBehaviorFactory_jcls():getInstance_0() ) )
        l_progressCanvas:addPortion_3( l_portion, l_loadingString, ( l_index++ ) )
        l_imageCompleteUtil:waitForImage_2( l_touchButtonUpResourceImage, l_touchButtonUpResource:f_RESOURCE )
        ::add_2( l_touchButtonUpResource:f_RESOURCE, OneRowSpriteIndexedAnimationFactory_jcls():createFactory_2( l_touchButtonUpResourceImage, AnimationBehaviorFactory_jcls():getInstance_0() ) )
        ::add_2( l_touchButtonUpResource:f_HINT, l_nullAnimationFactory )
        l_progressCanvas:addPortion_3( l_portion, l_loadingString, ( l_index++ ) )
        l_imageCompleteUtil:waitForImage_2( l_touchButtonDownResourceImage, l_touchButtonDownResource:f_RESOURCE )
        ::add_2( l_touchButtonDownResource:f_RESOURCE, OneRowSpriteIndexedAnimationFactory_jcls():createFactory_2( l_touchButtonDownResourceImage, AnimationBehaviorFactory_jcls():getInstance_0() ) )
        ::add_2( l_touchButtonDownResource:f_HINT, l_nullAnimationFactory )
        l_progressCanvas:addPortion_3( l_portion, l_loadingString, ( l_index++ ) )
        l_imageCompleteUtil:waitForImage_2( l_touchButtonTurnLeftResourceImage, l_touchButtonTurnLeftResource:f_RESOURCE )
        ::add_2( l_touchButtonTurnLeftResource:f_RESOURCE, OneRowSpriteIndexedAnimationFactory_jcls():createFactory_2( l_touchButtonTurnLeftResourceImage, AnimationBehaviorFactory_jcls():getInstance_0() ) )
        ::add_2( l_touchButtonTurnLeftResource:f_HINT, l_nullAnimationFactory )
        l_progressCanvas:addPortion_3( l_portion, l_loadingString, ( l_index++ ) )
        l_imageCompleteUtil:waitForImage_2( l_touchButtonTurnRightResourceImage, l_touchButtonTurnRightResource:f_RESOURCE )
        ::add_2( l_touchButtonTurnRightResource:f_RESOURCE, OneRowSpriteIndexedAnimationFactory_jcls():createFactory_2( l_touchButtonTurnRightResourceImage, AnimationBehaviorFactory_jcls():getInstance_0() ) )
        ::add_2( l_touchButtonTurnRightResource:f_HINT, l_nullAnimationFactory )
        l_progressCanvas:addPortion_3( l_portion, l_loadingString, ( l_index++ ) )
        l_imageCompleteUtil:waitForImage_2( l_touchButtonStrafeLeftResourceImage, l_touchButtonStrafeLeftResource:f_RESOURCE )
        ::add_2( l_touchButtonStrafeLeftResource:f_RESOURCE, OneRowSpriteIndexedAnimationFactory_jcls():createFactory_2( l_touchButtonStrafeLeftResourceImage, AnimationBehaviorFactory_jcls():getInstance_0() ) )
        ::add_2( l_touchButtonStrafeLeftResource:f_HINT, l_nullAnimationFactory )
        l_progressCanvas:addPortion_3( l_portion, l_loadingString, ( l_index++ ) )
        l_imageCompleteUtil:waitForImage_2( l_touchButtonStrafeRightResourceImage, l_touchButtonStrafeRightResource:f_RESOURCE )
        ::add_2( l_touchButtonStrafeRightResource:f_RESOURCE, OneRowSpriteIndexedAnimationFactory_jcls():createFactory_2( l_touchButtonStrafeRightResourceImage, AnimationBehaviorFactory_jcls():getInstance_0() ) )
        ::add_2( l_touchButtonStrafeRightResource:f_HINT, l_nullAnimationFactory )
        IF OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0():isOverScan_0()
            l_touchButtonStartHintResource := l_imageCache:getWithKey_1( TouchButtonStartResource_jcls():getInstance_0():f_HINT )
            ::add_2( l_touchButtonStartResource:f_HINT, OneRowSpriteIndexedAnimationFactory_jcls():createFactory_2( l_touchButtonStartHintResource, AnimationBehaviorFactory_jcls():getInstance_0() ) )
        ELSE
            ::add_2( l_touchButtonStartResource:f_HINT, l_nullAnimationFactory )
        ENDIF
        ::BaseResourceAnimationInterfaceFa_be522256c2:init_1( l_level )
    RETURN NIL

    
METHOD isLoadingLevel_1(l_level) CLASS TouchButtonResourceAnimationInte_6a130357ac
   LOCAL l_resourceLoadingLevelFactory
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory_jcls():getInstance_0()
        IF ( l_level == l_resourceLoadingLevelFactory:f_LOAD_TOUCH:getLevel_0() )
            RETURN .T.
        ELSE
            RETURN ::BaseResourceAnimationInterfaceFa_be522256c2:isLoadingLevel_1( l_level )
        ENDIF
    RETURN NIL

    
METHOD isFeature_0() CLASS TouchButtonResourceAnimationInte_6a130357ac
        IF ( ! Features_jcls():getInstance_0():isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



