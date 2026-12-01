// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS IndexedAnimationToImageArrayUtil INHERIT JObject
   MESSAGE initFields_IndexedAnimationToImageArrayUtil METHOD jm1()
   MESSAGE jinit_IndexedAnimationToImageArrayUtil_0 METHOD jm2()
ENDCLASS

CREATE CLASS IndexedAnimationToImageArrayUtil_jstatics
   METHOD jclinit()
   METHOD getInstance_3(l_width, l_height, l_sequentialAnimationInterface)
ENDCLASS

FUNCTION IndexedAnimationToImageArrayUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IndexedAnimationToImageArrayUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IndexedAnimationToImageArrayUtil_jstatics
   RETURN Self

METHOD jm1() CLASS IndexedAnimationToImageArrayUtil
   IndexedAnimationToImageArrayUtil_jcls()
   RETURN Self

METHOD jm2() CLASS IndexedAnimationToImageArrayUtil
   ::JObject:jinit_JObject_0()
   ::initFields_IndexedAnimationToImageArrayUtil()
   RETURN Self

    
METHOD getInstance_3(l_width, l_height, l_sequentialAnimationInterface) CLASS IndexedAnimationToImageArrayUtil_jstatics
   LOCAL l_size, l_imageArray, l_index, jvforN71238
        l_size := l_sequentialAnimationInterface:getAnimationSize_0()
        l_imageArray := JR_NewArray( l_size, NIL )
        l_index := 0
        jvforN71238 := .T.
        DO WHILE IIF( jvforN71238, ( jvforN71238 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_sequentialAnimationInterface:setFrame_1( l_index )
            l_imageArray[ l_index + 1 ] := AnimationFrameToImageUtil_jcls():getInstance_0():getInstanceWH_3( l_width, l_height, l_sequentialAnimationInterface )
        ENDDO
        RETURN l_imageArray



