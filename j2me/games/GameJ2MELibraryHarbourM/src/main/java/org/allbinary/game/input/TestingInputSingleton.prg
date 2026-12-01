// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS TestingInputSingleton INHERIT AllBinaryGameLayer
   VAR f_inputProcessorArray
   VAR f_testInputPaintable
   METHOD initFields_TestingInputSingleton()
   METHOD jifaces()
   METHOD jinit_TestingInputSingleton_0()
   METHOD initInputProcessors_0()
   METHOD initInputProcessorsForTestInput_1(l_aTestInputInterface)
   METHOD processInputList_2(l_allbinaryLayerManager, l_list)
   METHOD processInput_1(l_allbinaryLayerManager)
   METHOD paint_1(l_graphics)
   METHOD implmentsGameInputInterface_0()
ENDCLASS

CREATE CLASS TestingInputSingleton_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TestingInputSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestingInputSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestingInputSingleton_jstatics
    ::f_instance := TestingInputSingleton():jinit_TestingInputSingleton_0()
   RETURN Self

METHOD initFields_TestingInputSingleton() CLASS TestingInputSingleton
   TestingInputSingleton_jcls()
    ::f_inputProcessorArray := JR_NewArray( InputFactory_jcls():getInstance_0():f_MAX, NIL )
    ::f_testInputPaintable := NullPaintable_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TestingInputSingleton
   RETURN " GameInputInterface " + ::AllBinaryGameLayer:jifaces()

    
METHOD getInstance_0() CLASS TestingInputSingleton_jstatics
        RETURN TestingInputSingleton_jcls():f_instance

    
METHOD jinit_TestingInputSingleton_0() CLASS TestingInputSingleton
        ::AllBinaryGameLayer:jinit_AllBinaryGameLayer_3( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, RectangleFactory_jcls():f_SINGLETON, ViewPosition_jcls():getInstanceD_0() )
        ::initFields_TestingInputSingleton()
        GameInputProcessorUtil_jcls():init_1( Self:f_inputProcessorArray )
   RETURN Self

    
METHOD initInputProcessors_0() CLASS TestingInputSingleton
    RETURN NIL

    
METHOD initInputProcessorsForTestInput_1(l_aTestInputInterface) CLASS TestingInputSingleton
   LOCAL l_testInputInterface
        l_testInputInterface := l_aTestInputInterface
        Self:f_testInputPaintable := l_testInputInterface
        Self:f_inputProcessorArray[ Canvas_jcls():f_UP + 1 ] := TestingInputSingleton_TestingInp_cf5590e96a():jinit_TestingInputSingleton_Test_62d8b2a581( l_testInputInterface )
        Self:f_inputProcessorArray[ Canvas_jcls():f_DOWN + 1 ] := TestingInputSingleton_TestingInp_cf5590e96b():jinit_TestingInputSingleton_Test_62d8b2a942( l_testInputInterface )
        Self:f_inputProcessorArray[ Canvas_jcls():f_LEFT + 1 ] := TestingInputSingleton_TestingInp_cf5590e96c():jinit_TestingInputSingleton_Test_62d8b2ad03( l_testInputInterface )
        Self:f_inputProcessorArray[ Canvas_jcls():f_RIGHT + 1 ] := TestingInputSingleton_TestingInp_cf5590e96d():jinit_TestingInputSingleton_Test_62d8b2b0c4( l_testInputInterface )
        Self:f_inputProcessorArray[ Canvas_jcls():f_KEY_NUM7 + 1 ] := TestingInputSingleton_TestingInp_cf5590e96e():jinit_TestingInputSingleton_Test_62d8b2b485( l_testInputInterface )
        Self:f_inputProcessorArray[ Canvas_jcls():f_KEY_NUM9 + 1 ] := TestingInputSingleton_TestingInp_cf5590e96f():jinit_TestingInputSingleton_Test_62d8b2b846( l_testInputInterface )
        GameInputProcessorUtil_jcls():init_1( Self:f_inputProcessorArray )
    RETURN NIL

    
METHOD processInputList_2(l_allbinaryLayerManager, l_list) CLASS TestingInputSingleton
   LOCAL l_key, l_gameKeyEvent, l_size, l_index, jvforN78583
        l_key := 0
        l_gameKeyEvent := NIL
        l_size := l_list:size_0()
        l_index := 0
        jvforN78583 := .T.
        DO WHILE IIF( jvforN78583, ( jvforN78583 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_gameKeyEvent := (l_list:f_objectArray[ l_index + 1 ])
            l_key := l_gameKeyEvent:getKey_0()
            Self:f_inputProcessorArray[ l_key + 1 ]:processEvent_2( l_allbinaryLayerManager, GameKeyEvent_jcls():f_NONE )
        ENDDO
    RETURN NIL

    
METHOD processInput_1(l_allbinaryLayerManager) CLASS TestingInputSingleton
        ::processInputList_2( l_allbinaryLayerManager, ::getGameKeyEventList_0() )
        ::getGameKeyEventList_0():clear_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS TestingInputSingleton
        Self:f_testInputPaintable:paint_1( l_graphics )
    RETURN NIL

    
METHOD implmentsGameInputInterface_0() CLASS TestingInputSingleton
        RETURN .T.


CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96a INHERIT GameInputProcessor
   VAR f_testInputInterface
   MESSAGE initFields_TestingInputSingleton_88eea17f16 METHOD jm1()
   MESSAGE jinit_TestingInputSingleton_Test_62d8b2a581 METHOD jm2(l_testInputInterface)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96a_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestingInputSingleton_TestingInp_cf5590e96a_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestingInputSingleton_TestingInp_cf5590e96a_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestingInputSingleton_TestingInp_cf5590e96a_jstatics
   RETURN Self

METHOD jm1() CLASS TestingInputSingleton_TestingInp_cf5590e96a
   TestingInputSingleton_TestingInp_cf5590e96a_jcls()
   RETURN Self

        
METHOD jm2(l_testInputInterface) CLASS TestingInputSingleton_TestingInp_cf5590e96a
            ::GameInputProcessor:jinit_GameInputProcessor_0(  )
            ::initFields_TestingInputSingleton_88eea17f16()
            Self:f_testInputInterface := l_testInputInterface
   RETURN Self

        
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS TestingInputSingleton_TestingInp_cf5590e96a
            ::f_testInputInterface:up_0()
        RETURN NIL


CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96b INHERIT GameInputProcessor
   VAR f_testInputInterface
   MESSAGE initFields_TestingInputSingleton_88eea17f17 METHOD jm1()
   MESSAGE jinit_TestingInputSingleton_Test_62d8b2a942 METHOD jm2(l_testInputInterface)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96b_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestingInputSingleton_TestingInp_cf5590e96b_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestingInputSingleton_TestingInp_cf5590e96b_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestingInputSingleton_TestingInp_cf5590e96b_jstatics
   RETURN Self

METHOD jm1() CLASS TestingInputSingleton_TestingInp_cf5590e96b
   TestingInputSingleton_TestingInp_cf5590e96b_jcls()
   RETURN Self

        
METHOD jm2(l_testInputInterface) CLASS TestingInputSingleton_TestingInp_cf5590e96b
            ::GameInputProcessor:jinit_GameInputProcessor_0(  )
            ::initFields_TestingInputSingleton_88eea17f17()
            Self:f_testInputInterface := l_testInputInterface
   RETURN Self

        
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS TestingInputSingleton_TestingInp_cf5590e96b
            ::f_testInputInterface:down_0()
        RETURN NIL


CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96c INHERIT GameInputProcessor
   VAR f_testInputInterface
   MESSAGE initFields_TestingInputSingleton_88eea17f18 METHOD jm1()
   MESSAGE jinit_TestingInputSingleton_Test_62d8b2ad03 METHOD jm2(l_testInputInterface)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestingInputSingleton_TestingInp_cf5590e96c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestingInputSingleton_TestingInp_cf5590e96c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestingInputSingleton_TestingInp_cf5590e96c_jstatics
   RETURN Self

METHOD jm1() CLASS TestingInputSingleton_TestingInp_cf5590e96c
   TestingInputSingleton_TestingInp_cf5590e96c_jcls()
   RETURN Self

        
METHOD jm2(l_testInputInterface) CLASS TestingInputSingleton_TestingInp_cf5590e96c
            ::GameInputProcessor:jinit_GameInputProcessor_0(  )
            ::initFields_TestingInputSingleton_88eea17f18()
            Self:f_testInputInterface := l_testInputInterface
   RETURN Self

        
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS TestingInputSingleton_TestingInp_cf5590e96c
            ::f_testInputInterface:left_0()
        RETURN NIL


CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96d INHERIT GameInputProcessor
   VAR f_testInputInterface
   MESSAGE initFields_TestingInputSingleton_88eea17f19 METHOD jm1()
   MESSAGE jinit_TestingInputSingleton_Test_62d8b2b0c4 METHOD jm2(l_testInputInterface)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96d_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestingInputSingleton_TestingInp_cf5590e96d_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestingInputSingleton_TestingInp_cf5590e96d_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestingInputSingleton_TestingInp_cf5590e96d_jstatics
   RETURN Self

METHOD jm1() CLASS TestingInputSingleton_TestingInp_cf5590e96d
   TestingInputSingleton_TestingInp_cf5590e96d_jcls()
   RETURN Self

        
METHOD jm2(l_testInputInterface) CLASS TestingInputSingleton_TestingInp_cf5590e96d
            ::GameInputProcessor:jinit_GameInputProcessor_0(  )
            ::initFields_TestingInputSingleton_88eea17f19()
            Self:f_testInputInterface := l_testInputInterface
   RETURN Self

        
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS TestingInputSingleton_TestingInp_cf5590e96d
            ::f_testInputInterface:right_0()
        RETURN NIL


CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96e INHERIT GameInputProcessor
   VAR f_testInputInterface
   MESSAGE initFields_TestingInputSingleton_88eea17f1a METHOD jm1()
   MESSAGE jinit_TestingInputSingleton_Test_62d8b2b485 METHOD jm2(l_testInputInterface)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96e_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestingInputSingleton_TestingInp_cf5590e96e_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestingInputSingleton_TestingInp_cf5590e96e_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestingInputSingleton_TestingInp_cf5590e96e_jstatics
   RETURN Self

METHOD jm1() CLASS TestingInputSingleton_TestingInp_cf5590e96e
   TestingInputSingleton_TestingInp_cf5590e96e_jcls()
   RETURN Self

        
METHOD jm2(l_testInputInterface) CLASS TestingInputSingleton_TestingInp_cf5590e96e
            ::GameInputProcessor:jinit_GameInputProcessor_0(  )
            ::initFields_TestingInputSingleton_88eea17f1a()
            Self:f_testInputInterface := l_testInputInterface
   RETURN Self

        
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS TestingInputSingleton_TestingInp_cf5590e96e
            ::f_testInputInterface:strafeLeft_0()
        RETURN NIL


CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96f INHERIT GameInputProcessor
   VAR f_testInputInterface
   MESSAGE initFields_TestingInputSingleton_88eea17f1b METHOD jm1()
   MESSAGE jinit_TestingInputSingleton_Test_62d8b2b846 METHOD jm2(l_testInputInterface)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS TestingInputSingleton_TestingInp_cf5590e96f_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestingInputSingleton_TestingInp_cf5590e96f_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestingInputSingleton_TestingInp_cf5590e96f_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestingInputSingleton_TestingInp_cf5590e96f_jstatics
   RETURN Self

METHOD jm1() CLASS TestingInputSingleton_TestingInp_cf5590e96f
   TestingInputSingleton_TestingInp_cf5590e96f_jcls()
   RETURN Self

        
METHOD jm2(l_testInputInterface) CLASS TestingInputSingleton_TestingInp_cf5590e96f
            ::GameInputProcessor:jinit_GameInputProcessor_0(  )
            ::initFields_TestingInputSingleton_88eea17f1b()
            Self:f_testInputInterface := l_testInputInterface
   RETURN Self

        
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS TestingInputSingleton_TestingInp_cf5590e96f
            ::f_testInputInterface:strafeRight_0()
        RETURN NIL



