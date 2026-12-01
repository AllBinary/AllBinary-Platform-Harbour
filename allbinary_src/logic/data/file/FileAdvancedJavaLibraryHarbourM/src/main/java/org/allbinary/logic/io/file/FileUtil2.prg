// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS FileUtil2 INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_streamUtil
   METHOD initFields_FileUtil2()
   METHOD jinit_FileUtil2_0()
   METHOD loadFileAsList_3(l_file, l_max, l_byteArray1)
ENDCLASS

CREATE CLASS FileUtil2_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FileUtil2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileUtil2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileUtil2_jstatics
    ::f_instance := FileUtil2():jinit_FileUtil2_0()
   RETURN Self

METHOD initFields_FileUtil2() CLASS FileUtil2
   FileUtil2_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_streamUtil := StreamUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS FileUtil2_jstatics
        RETURN FileUtil2_jcls():f_instance

    
METHOD jinit_FileUtil2_0() CLASS FileUtil2
   ::JObject:jinit_JObject_0()
   ::initFields_FileUtil2()
   RETURN Self

    
METHOD loadFileAsList_3(l_file, l_max, l_byteArray1) CLASS FileUtil2
   LOCAL l_inputStream, jvcN70930, l_e
        l_inputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inputStream := AbFileInputStream_jcls():createFromAbFile_1( l_file )
        RECOVER USING jvcN70930
            IF ValType( jvcN70930 ) != "C"
                jvcN70930 := JR_Caught( jvcN70930 )
                IF JR_InstanceOf( jvcN70930, "Exception" )
                l_e := jvcN70930
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_ADD, l_e )
                ELSE
                    Break( jvcN70930 )
                ENDIF
            ENDIF
        END SEQUENCE
        RETURN SimpleFileUtil_jcls():getInstance_0():loadFileAsList_3( l_inputStream, l_max, l_byteArray1 )



