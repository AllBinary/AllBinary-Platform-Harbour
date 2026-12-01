// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS CurrentlyPressedTouchButtonSingleton INHERIT JObject
   VAR f_list
   MESSAGE initFields_CurrentlyPressedTouch_01d6ebca87 METHOD jm1()
   MESSAGE jinit_CurrentlyPressedTouchButtonSingleton_0 METHOD jm2()
   METHOD size_0()
   METHOD removeAt_1(l_index)
   METHOD remove_1(l_touchButtonInput)
   METHOD get_1(l_index)
   METHOD contains_1(l_touchButtonInput)
   METHOD add_1(l_touchButtonInput)
ENDCLASS

CREATE CLASS CurrentlyPressedTouchButtonSingleton_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CurrentlyPressedTouchButtonSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CurrentlyPressedTouchButtonSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CurrentlyPressedTouchButtonSingleton_jstatics
    ::f_instance := CurrentlyPressedTouchButtonSingleton():jinit_CurrentlyPressedTouchButtonSingleton_0()
   RETURN Self

METHOD jm1() CLASS CurrentlyPressedTouchButtonSingleton
   CurrentlyPressedTouchButtonSingleton_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS CurrentlyPressedTouchButtonSingleton_jstatics
        RETURN CurrentlyPressedTouchButtonSingleton_jcls():f_instance

    
METHOD jm2() CLASS CurrentlyPressedTouchButtonSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_CurrentlyPressedTouch_01d6ebca87()
   RETURN Self

    
METHOD size_0() CLASS CurrentlyPressedTouchButtonSingleton
        RETURN Self:f_list:size_0()

    
METHOD removeAt_1(l_index) CLASS CurrentlyPressedTouchButtonSingleton
        RETURN Self:f_list:removeAt_1( l_index )

    
METHOD remove_1(l_touchButtonInput) CLASS CurrentlyPressedTouchButtonSingleton
        RETURN Self:f_list:remove_1( l_touchButtonInput )

    
METHOD get_1(l_index) CLASS CurrentlyPressedTouchButtonSingleton
        RETURN Self:f_list:f_objectArray[ l_index + 1 ]

    
METHOD contains_1(l_touchButtonInput) CLASS CurrentlyPressedTouchButtonSingleton
        RETURN Self:f_list:contains_1( l_touchButtonInput )

    
METHOD add_1(l_touchButtonInput) CLASS CurrentlyPressedTouchButtonSingleton
        Self:f_list:add_1( l_touchButtonInput )
    RETURN NIL



