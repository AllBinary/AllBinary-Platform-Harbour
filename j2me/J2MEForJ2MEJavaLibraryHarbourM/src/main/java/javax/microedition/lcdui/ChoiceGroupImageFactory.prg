// Generated Code Do Not Modify
// package javax.microedition.lcdui
#include "hbclass.ch"

CREATE CLASS ChoiceGroupImageFactory INHERIT JObject
   VAR f_multiOff
   VAR f_multiOn
   VAR f_radioOff
   VAR f_radioOn
   VAR f_midpUtil
   VAR f_imgMultiOffO
   VAR f_imgMultiOnO
   VAR f_imgRadioOffO
   VAR f_imgRadioOnO
   VAR f_imgMultiOff
   VAR f_imgMultiOn
   VAR f_imgRadioOff
   VAR f_imgRadioOn
   VAR f_imageArray
   METHOD initFields_ChoiceGroupImageFactory()
   METHOD jinit_ChoiceGroupImageFactory_0()
   METHOD getImageArray_0()
   METHOD init_1(l_imageArray)
ENDCLASS

CREATE CLASS ChoiceGroupImageFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ChoiceGroupImageFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ChoiceGroupImageFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ChoiceGroupImageFactory_jstatics
    ::f_instance := ChoiceGroupImageFactory():jinit_ChoiceGroupImageFactory_0()
   RETURN Self

METHOD initFields_ChoiceGroupImageFactory() CLASS ChoiceGroupImageFactory
   ChoiceGroupImageFactory_jcls()
    ::f_multiOff := { JR_I8( JR_I32( - ( 119 ) ) ), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, JR_I8( JR_I32( - ( 12 ) ) ), JR_I8( JR_I32( - ( 117 ) ) ), 0, 0, 0, 6, 80, 76, 84, 69, JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), JR_I8( JR_I32( - ( 57 ) ) ), 75, JR_I8( JR_I32( - ( 33 ) ) ), JR_I8( JR_I32( - ( 8 ) ) ), 0, 0, 0, 30, 73, 68, 65, 84, 120, JR_I8( JR_I32( - ( 38 ) ) ), 99, 96, 96, 96, 96, 12, 101, JR_I8( JR_I32( - ( 8 ) ) ), JR_I8( JR_I32( - ( 51 ) ) ), JR_I8( JR_I32( - ( 32 ) ) ), JR_I8( JR_I32( - ( 64 ) ) ), 32, JR_I8( JR_I32( - ( 64 ) ) ), JR_I8( JR_I32( - ( 60 ) ) ), JR_I8( JR_I32( - ( 64 ) ) ), JR_I8( JR_I32( - ( 64 ) ) ), JR_I8( JR_I32( - ( 128 ) ) ), 11, 51, JR_I8( JR_I32( - ( 122 ) ) ), 50, JR_I8( JR_I32( - ( 4 ) ) ), 6, 0, 63, 116, 3, 1, 53, JR_I8( JR_I32( - ( 108 ) ) ), 39, JR_I8( JR_I32( - ( 26 ) ) ), 0, 0, 0, 0, 73, 69, 78, 68, JR_I8( JR_I32( - ( 82 ) ) ), 66, 96, JR_I8( JR_I32( - ( 126 ) ) ) }
    ::f_multiOn := { JR_I8( JR_I32( - ( 119 ) ) ), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, JR_I8( JR_I32( - ( 12 ) ) ), JR_I8( JR_I32( - ( 117 ) ) ), 0, 0, 0, 12, 80, 76, 84, 69, JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), 106, 106, 106, 2, 2, 2, 106, JR_I8( JR_I32( - ( 103 ) ) ), 14, JR_I8( JR_I32( - ( 47 ) ) ), 0, 0, 0, 53, 73, 68, 65, 84, 120, JR_I8( JR_I32( - ( 38 ) ) ), 99, 96, 96, 124, JR_I8( JR_I32( - ( 64 ) ) ), JR_I8( JR_I32( - ( 16 ) ) ), JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 77 ) ) ), 3, JR_I8( JR_I32( - ( 45 ) ) ), 65, JR_I8( JR_I32( - ( 111 ) ) ), 15, 76, 12, 108, 12, 76, 12, JR_I8( JR_I32( - ( 4 ) ) ), 12, 76, 12, 18, 12, 76, JR_I8( JR_I32( - ( 68 ) ) ), 127, 24, JR_I8( JR_I32( - ( 104 ) ) ), 126, 45, 96, 96, JR_I8( JR_I32( - ( 7 ) ) ), JR_I8( JR_I32( - ( 11 ) ) ), JR_I8( JR_I32( - ( 109 ) ) ), JR_I8( JR_I32( - ( 127 ) ) ), JR_I8( JR_I32( - ( 23 ) ) ), JR_I8( JR_I32( - ( 65 ) ) ), 3, 3, JR_I8( JR_I32( - ( 29 ) ) ), 127, JR_I8( JR_I32( - ( 122 ) ) ), JR_I8( JR_I32( - ( 113 ) ) ), 0, 5, 37, 12, JR_I8( JR_I32( - ( 34 ) ) ), 1, JR_I8( JR_I32( - ( 99 ) ) ), JR_I8( JR_I32( - ( 83 ) ) ), 100, 0, 0, 0, 0, 73, 69, 78, 68, JR_I8( JR_I32( - ( 82 ) ) ), 66, 96, JR_I8( JR_I32( - ( 126 ) ) ) }
    ::f_radioOff := { JR_I8( JR_I32( - ( 119 ) ) ), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, JR_I8( JR_I32( - ( 44 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 97 ) ) ), JR_I8( JR_I32( - ( 75 ) ) ), 0, 0, 0, 9, 80, 76, 84, 69, JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), 106, 106, 106, JR_I8( JR_I32( - ( 44 ) ) ), 13, JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 24 ) ) ), 0, 0, 0, 42, 73, 68, 65, 84, 120, JR_I8( JR_I32( - ( 38 ) ) ), 99, 96, 90, JR_I8( JR_I32( - ( 59 ) ) ), JR_I8( JR_I32( - ( 64 ) ) ), 32, JR_I8( JR_I32( - ( 63 ) ) ), 48, JR_I8( JR_I32( - ( 127 ) ) ), 65, JR_I8( JR_I32( - ( 127 ) ) ), 65, JR_I8( JR_I32( - ( 127 ) ) ), 41, JR_I8( JR_I32( - ( 127 ) ) ), JR_I8( JR_I32( - ( 31 ) ) ), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, JR_I8( JR_I32( - ( 6 ) ) ), JR_I8( JR_I32( - ( 63 ) ) ), 80, JR_I8( JR_I32( - ( 64 ) ) ), JR_I8( JR_I32( - ( 64 ) ) ), JR_I8( JR_I32( - ( 76 ) ) ), JR_I8( JR_I32( - ( 118 ) ) ), 1, 0, 113, 24, 5, 61, 73, JR_I8( JR_I32( - ( 68 ) ) ), JR_I8( JR_I32( - ( 100 ) ) ), 98, 0, 0, 0, 0, 73, 69, 78, 68, JR_I8( JR_I32( - ( 82 ) ) ), 66, 96, JR_I8( JR_I32( - ( 126 ) ) ) }
    ::f_radioOn := { JR_I8( JR_I32( - ( 119 ) ) ), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, JR_I8( JR_I32( - ( 44 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 97 ) ) ), JR_I8( JR_I32( - ( 75 ) ) ), 0, 0, 0, 12, 80, 76, 84, 69, JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 1 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), JR_I8( JR_I32( - ( 69 ) ) ), 106, 106, 106, 2, 2, 2, 106, JR_I8( JR_I32( - ( 103 ) ) ), 14, JR_I8( JR_I32( - ( 47 ) ) ), 0, 0, 0, 50, 73, 68, 65, 84, 120, JR_I8( JR_I32( - ( 38 ) ) ), 5, JR_I8( JR_I32( - ( 63 ) ) ), 65, 13, 0, 32, 12, 4, JR_I8( JR_I32( - ( 63 ) ) ), JR_I8( JR_I32( - ( 19 ) ) ), JR_I8( JR_I32( - ( 11 ) ) ), JR_I8( JR_I32( - ( 117 ) ) ), 1, 18, 68, JR_I8( JR_I32( - ( 100 ) ) ), 10, 52, 19, 94, 72, 64, 17, 101, JR_I8( JR_I32( - ( 122 ) ) ), 44, JR_I8( JR_I32( - ( 44 ) ) ), JR_I8( JR_I32( - ( 29 ) ) ), 98, JR_I8( JR_I32( - ( 52 ) ) ), 89, 77, JR_I8( JR_I32( - ( 102 ) ) ), 40, 2, 85, JR_I8( JR_I32( - ( 95 ) ) ), JR_I8( JR_I32( - ( 73 ) ) ), JR_I8( JR_I32( - ( 63 ) ) ), JR_I8( JR_I32( - ( 104 ) ) ), JR_I8( JR_I32( - ( 63 ) ) ), 37, JR_I8( JR_I32( - ( 117 ) ) ), 15, JR_I8( JR_I32( - ( 40 ) ) ), 119, 10, 41, 78, 26, JR_I8( JR_I32( - ( 79 ) ) ), 59, 0, 0, 0, 0, 73, 69, 78, 68, JR_I8( JR_I32( - ( 82 ) ) ), 66, 96, JR_I8( JR_I32( - ( 126 ) ) ) }
    ::f_midpUtil := MIDPUtil_jcls():getInstance_0()
    ::f_imgMultiOffO := Self:f_midpUtil:createImageFromByteArray_3( Self:f_multiOff, 0, Len( Self:f_multiOff ) )
    ::f_imgMultiOnO := Self:f_midpUtil:createImageFromByteArray_3( Self:f_multiOn, 0, Len( Self:f_multiOn ) )
    ::f_imgRadioOffO := Self:f_midpUtil:createImageFromByteArray_3( Self:f_radioOff, 0, Len( Self:f_radioOff ) )
    ::f_imgRadioOnO := Self:f_midpUtil:createImageFromByteArray_3( Self:f_radioOn, 0, Len( Self:f_radioOn ) )
    ::f_imgMultiOff := Self:f_imgMultiOffO
    ::f_imgMultiOn := Self:f_imgMultiOnO
    ::f_imgRadioOff := Self:f_imgRadioOffO
    ::f_imgRadioOn := Self:f_imgRadioOnO
    ::f_imageArray := { Self:f_imgMultiOff, Self:f_imgMultiOn, Self:f_imgRadioOff, Self:f_imgRadioOn }
   RETURN Self

METHOD jinit_ChoiceGroupImageFactory_0() CLASS ChoiceGroupImageFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ChoiceGroupImageFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ChoiceGroupImageFactory_jstatics
        RETURN ChoiceGroupImageFactory_jcls():f_instance

    
METHOD getImageArray_0() CLASS ChoiceGroupImageFactory
        RETURN Self:f_imageArray

    
METHOD init_1(l_imageArray) CLASS ChoiceGroupImageFactory
        Self:f_imgMultiOff := l_imageArray[ 1 ]
        Self:f_imageArray[ 1 ] := Self:f_imgMultiOff
        Self:f_imgMultiOn := l_imageArray[ 2 ]
        Self:f_imageArray[ 2 ] := Self:f_imgMultiOn
        Self:f_imgRadioOff := l_imageArray[ 3 ]
        Self:f_imageArray[ 3 ] := Self:f_imgRadioOff
        Self:f_imgRadioOn := l_imageArray[ 4 ]
        Self:f_imageArray[ 4 ] := Self:f_imgRadioOn
    RETURN NIL



