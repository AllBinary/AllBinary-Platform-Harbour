// Generated Code Do Not Modify
// package org.allbinary.game.init
#include "hbclass.ch"

CREATE CLASS CommonGameInitialization INHERIT BaseGameInitialization
   VAR f_commonStrings
   METHOD initFields_CommonGameInitialization()
   METHOD jinit_CommonGameInitialization_2(l_resourceInitializationArray, l_portion)
   METHOD init_3(l_abeClientInformation, l_commandListener, l_level)
   METHOD initGame_0()
ENDCLASS

CREATE CLASS CommonGameInitialization_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CommonGameInitialization_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommonGameInitialization_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommonGameInitialization_jstatics
   RETURN Self

METHOD initFields_CommonGameInitialization() CLASS CommonGameInitialization
   CommonGameInitialization_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CommonGameInitialization_2(l_resourceInitializationArray, l_portion) CLASS CommonGameInitialization
        ::BaseGameInitialization:jinit_BaseGameInitialization_2( l_resourceInitializationArray, l_portion )
        ::initFields_CommonGameInitialization()
   RETURN Self

    
METHOD init_3(l_abeClientInformation, l_commandListener, l_level) CLASS CommonGameInitialization
   LOCAL l_resourceLoadingLevelFactory, l_progressCanvas
        ::BaseGameInitialization:init_3( l_abeClientInformation, l_commandListener, l_level )
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory_jcls():getInstance_0()
        IF ( ( ! ::isGameInitialized_0() ) .AND. ( l_level == l_resourceLoadingLevelFactory:f_LOAD_ALL:getLevel_0() ) )
            ::setGameInitialized_1( .T. )
            l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
            SmallIntegerSingletonFactory_jcls():getInstance_0():init_0()
            l_progressCanvas:addNormalPortion_2( 50, e"Integers" )
            PointFactory_jcls():getInstance_0():init_0()
            l_progressCanvas:addNormalPortion_2( 50, e"Points" )
            AngleFactory_jcls():getInstance_0()
            l_progressCanvas:addNormalPortion_2( 50, e"Angles" )
            ::initGame_0()
            Self:f_resourceInitializationArray[ Self:f_GAME_RESOURCES + 1 ]:init_0()
        ENDIF
        ::BaseGameInitialization:resourceInitialization_1( l_level )
    RETURN NIL

    
METHOD initGame_0() CLASS CommonGameInitialization
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )



