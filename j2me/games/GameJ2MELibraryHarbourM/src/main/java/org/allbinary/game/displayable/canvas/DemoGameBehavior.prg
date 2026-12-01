// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS DemoGameBehavior INHERIT JObject
   VAR f_logUtil
   METHOD initFields_DemoGameBehavior()
   METHOD jinit_DemoGameBehavior_0()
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

CREATE CLASS DemoGameBehavior_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DemoGameBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoGameBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoGameBehavior_jstatics
    ::f_instance := DemoGameBehavior():jinit_DemoGameBehavior_0()
   RETURN Self

METHOD initFields_DemoGameBehavior() CLASS DemoGameBehavior
   DemoGameBehavior_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_DemoGameBehavior_0() CLASS DemoGameBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_DemoGameBehavior()
   RETURN Self

    
METHOD getInstance_0() CLASS DemoGameBehavior_jstatics
        RETURN DemoGameBehavior_jcls():f_instance

    
METHOD init_0() CLASS DemoGameBehavior
    RETURN NIL

    
METHOD pause_1(l_allBinaryGameCanvas) CLASS DemoGameBehavior
    RETURN NIL

    
METHOD unPause_1(l_allBinaryGameCanvas) CLASS DemoGameBehavior
    RETURN NIL

    
METHOD updateTouch_1(l_allBinaryGameCanvas) CLASS DemoGameBehavior
    RETURN NIL

    
METHOD updateScreenButtonPaintable_1(l_allBinaryGameCanvas) CLASS DemoGameBehavior
        l_allBinaryGameCanvas:setTouchPaintableP_1( NullPaintable_jcls():getInstance_0() )
    RETURN NIL

    
METHOD setGameState_1(l_allBinaryGameCanvas) CLASS DemoGameBehavior
    RETURN NIL

    
METHOD removeAllGameKeyInputListeners_1(l_allBinaryGameCanvas) CLASS DemoGameBehavior
    RETURN NIL

    
METHOD updateEndGameProcessor_1(l_allBinaryGameCanvas) CLASS DemoGameBehavior
    RETURN NIL

    
METHOD buildGame_1(l_allBinaryGameCanvas) CLASS DemoGameBehavior
    RETURN NIL

    
METHOD run_1(l_allBinaryGameCanvas) CLASS DemoGameBehavior
   LOCAL l_commonStrings
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( GameTypeFactory_jcls():getInstance_0():f_BOT:toString_0(), Self, l_commonStrings:f_RUN )
    RETURN NIL

    
METHOD setHighScore_6(l_abeClientInformation, l_allBinaryGameCanvas, l_name, l_score, l_autoSubmit, l_isLast) CLASS DemoGameBehavior
    RETURN NIL



