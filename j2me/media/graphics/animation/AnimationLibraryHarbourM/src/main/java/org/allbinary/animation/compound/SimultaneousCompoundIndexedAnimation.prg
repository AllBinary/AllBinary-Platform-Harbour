// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS SimultaneousCompoundIndexedAnimation INHERIT IndexedAnimation
   VAR f_animationInterfaceArray
   MESSAGE initFields_SimultaneousCompoundI_408743032a METHOD jm1()
   MESSAGE jinit_SimultaneousCompoundIndexedAnimation_2 METHOD jm2(l_animationInterfaceArray, l_animationBehavior)
   METHOD setFrame_1(l_frameIndex)
   METHOD getFrame_0()
   METHOD getSize_0()
   METHOD previousFrame_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
   MESSAGE getAnimationInterfaceArray_0 METHOD jm3()
   MESSAGE setAnimationInterfaceArray_1 METHOD jm4(l_animationInterfaceArray)
ENDCLASS

CREATE CLASS SimultaneousCompoundIndexedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimultaneousCompoundIndexedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimultaneousCompoundIndexedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimultaneousCompoundIndexedAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS SimultaneousCompoundIndexedAnimation
   SimultaneousCompoundIndexedAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_animationInterfaceArray, l_animationBehavior) CLASS SimultaneousCompoundIndexedAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_SimultaneousCompoundI_408743032a()
        Self:f_animationInterfaceArray := l_animationInterfaceArray
   RETURN Self

    
METHOD setFrame_1(l_frameIndex) CLASS SimultaneousCompoundIndexedAnimation
   LOCAL l_indexedAnimation, l_index
        l_indexedAnimation := NIL
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_indexedAnimation := Self:f_animationInterfaceArray[ l_index + 1 ]
            l_indexedAnimation:setFrame_1( l_frameIndex )
        ENDDO
    RETURN NIL

    
METHOD getFrame_0() CLASS SimultaneousCompoundIndexedAnimation
   LOCAL l_indexedAnimation
        l_indexedAnimation := Self:f_animationInterfaceArray[ 1 ]
        RETURN l_indexedAnimation:getFrame_0()

    
METHOD getSize_0() CLASS SimultaneousCompoundIndexedAnimation
   LOCAL l_indexedAnimation
        l_indexedAnimation := Self:f_animationInterfaceArray[ 1 ]
        RETURN l_indexedAnimation:getSize_0()

    
METHOD previousFrame_0() CLASS SimultaneousCompoundIndexedAnimation
   LOCAL l_indexedAnimation, l_index
        l_indexedAnimation := NIL
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_indexedAnimation := Self:f_animationInterfaceArray[ l_index + 1 ]
            l_indexedAnimation:previousFrame_0()
        ENDDO
    RETURN NIL

    
METHOD setSequence_1(l_sequence) CLASS SimultaneousCompoundIndexedAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS SimultaneousCompoundIndexedAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD nextFrame_0() CLASS SimultaneousCompoundIndexedAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:nextFrame_0()
        ENDDO
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS SimultaneousCompoundIndexedAnimation
   LOCAL l_size, l_index, jvforN69139
        l_size := Len( Self:f_animationInterfaceArray )
        l_index := 0
        jvforN69139 := .T.
        DO WHILE IIF( jvforN69139, ( jvforN69139 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:paintXY_3( l_graphics, l_x, l_y )
        ENDDO
    RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS SimultaneousCompoundIndexedAnimation
   LOCAL l_size, l_index, jvforN69421
        l_size := Len( Self:f_animationInterfaceArray )
        l_index := 0
        jvforN69421 := .T.
        DO WHILE IIF( jvforN69421, ( jvforN69421 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:paintThreedXYZ_4( l_graphics, l_x, l_y, l_z )
        ENDDO
    RETURN NIL

    
METHOD jm3() CLASS SimultaneousCompoundIndexedAnimation
        RETURN Self:f_animationInterfaceArray

    
METHOD jm4(l_animationInterfaceArray) CLASS SimultaneousCompoundIndexedAnimation
        Self:f_animationInterfaceArray := l_animationInterfaceArray
    RETURN NIL



