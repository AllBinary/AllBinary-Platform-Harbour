// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS BaseGameBehavior INHERIT DemoGameBehavior
   METHOD initFields_BaseGameBehavior()
   METHOD jinit_BaseGameBehavior_0()
   METHOD init_0()
   METHOD pause_1(l_allBinaryGameCanvas)
   METHOD unPause_1(l_allBinaryGameCanvas)
   METHOD updateTouch_1(l_allBinaryGameCanvas)
   METHOD updateScreenButtonPaintable_1(l_allBinaryGameCanvas)
   METHOD setGameState_1(l_allBinaryGameCanvas)
   METHOD removeAllGameKeyInputListeners_1(l_allBinaryGameCanvas)
   METHOD updateEndGameProcessor_1(l_allBinaryGameCanvas)
   METHOD buildGame_1(l_allBinaryGameCanvas)
   METHOD run_1(l_allBinaryGameCanvas)
   METHOD setHighScore_6(l_abeClientInformation, l_allBinaryGameCanvas, l_name, l_score, l_autoSubmit, l_isLast)
ENDCLASS

CREATE CLASS BaseGameBehavior_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BaseGameBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseGameBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseGameBehavior_jstatics
    ::f_instanceC := BaseGameBehavior():jinit_BaseGameBehavior_0()
   RETURN Self

METHOD initFields_BaseGameBehavior() CLASS BaseGameBehavior
   BaseGameBehavior_jcls()
   RETURN Self

METHOD jinit_BaseGameBehavior_0() CLASS BaseGameBehavior
   ::DemoGameBehavior:jinit_DemoGameBehavior_0()
   ::initFields_BaseGameBehavior()
   RETURN Self

    
METHOD getInstance_0() CLASS BaseGameBehavior_jstatics
        RETURN BaseGameBehavior_jcls():f_instanceC

    
METHOD init_0() CLASS BaseGameBehavior
   LOCAL l_gameAdState
        l_gameAdState := GameAdStateFactory_jcls():getInstance_0():getCurrentInstance_0()
        l_gameAdState:playingAdState_0()
    RETURN NIL

    
METHOD pause_1(l_allBinaryGameCanvas) CLASS BaseGameBehavior
   LOCAL l_features, l_currentDisplayableFactory
        l_features := Features_jcls():getInstance_0()
        IF l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL_AS_GAME_THREAD )
            l_currentDisplayableFactory := CurrentDisplayableFactory_jcls():getInstance_0()
            l_currentDisplayableFactory:setRunnable_1( l_allBinaryGameCanvas:f_gamePauseRunnable )
        ENDIF
    RETURN NIL

    
METHOD unPause_1(l_allBinaryGameCanvas) CLASS BaseGameBehavior
   LOCAL l_currentDisplayableFactory
        IF Features_jcls():getInstance_0():isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL_AS_GAME_THREAD )
            l_currentDisplayableFactory := CurrentDisplayableFactory_jcls():getInstance_0()
            l_currentDisplayableFactory:setRunnable_1( l_allBinaryGameCanvas:f_gameRunnable )
            l_currentDisplayableFactory:setDisplayable_1( l_allBinaryGameCanvas )
        ENDIF
    RETURN NIL

    
METHOD updateTouch_1(l_allBinaryGameCanvas) CLASS BaseGameBehavior
        l_allBinaryGameCanvas:updateTouch2_0()
    RETURN NIL

    
METHOD updateScreenButtonPaintable_1(l_allBinaryGameCanvas) CLASS BaseGameBehavior
        l_allBinaryGameCanvas:updateScreenButtonPaintable2_0()
    RETURN NIL

    
METHOD setGameState_1(l_allBinaryGameCanvas) CLASS BaseGameBehavior
        l_allBinaryGameCanvas:updateGameState_0()
    RETURN NIL

    
METHOD removeAllGameKeyInputListeners_1(l_allBinaryGameCanvas) CLASS BaseGameBehavior
        l_allBinaryGameCanvas:removeAllGameKeyInputListeners2_0()
    RETURN NIL

    
METHOD updateEndGameProcessor_1(l_allBinaryGameCanvas) CLASS BaseGameBehavior
        l_allBinaryGameCanvas:updateEndGameProcessor2_0()
    RETURN NIL

    
METHOD buildGame_1(l_allBinaryGameCanvas) CLASS BaseGameBehavior
        l_allBinaryGameCanvas:buildGame2_0()
    RETURN NIL

    
METHOD run_1(l_allBinaryGameCanvas) CLASS BaseGameBehavior
        l_allBinaryGameCanvas:run2_0()
    RETURN NIL

    
METHOD setHighScore_6(l_abeClientInformation, l_allBinaryGameCanvas, l_name, l_score, l_autoSubmit, l_isLast) CLASS BaseGameBehavior
        l_allBinaryGameCanvas:setHighScore2_5( l_abeClientInformation, l_name, l_score, l_autoSubmit, l_isLast )
    RETURN NIL



