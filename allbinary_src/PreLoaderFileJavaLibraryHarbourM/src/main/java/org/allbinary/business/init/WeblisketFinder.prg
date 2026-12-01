// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS WeblisketFinder INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_subDirectory
   METHOD initFields_WeblisketFinder()
   METHOD jinit_WeblisketFinder_0()
   METHOD findAll_1(l_path)
   METHOD getInstallationPath_1(l_file)
ENDCLASS

CREATE CLASS WeblisketFinder_jstatics
   VAR f_instance
   VAR f_KEY INIT e"installerdata.dat"
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION WeblisketFinder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WeblisketFinder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WeblisketFinder_jstatics
    ::f_instance := WeblisketFinder():jinit_WeblisketFinder_0()
   RETURN Self

METHOD initFields_WeblisketFinder() CLASS WeblisketFinder
   WeblisketFinder_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_subDirectory := SubDirectory_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS WeblisketFinder_jstatics
        RETURN WeblisketFinder_jcls():f_instance

    
METHOD jinit_WeblisketFinder_0() CLASS WeblisketFinder
   ::JObject:jinit_JObject_0()
   ::initFields_WeblisketFinder()
   RETURN Self

    
METHOD findAll_1(l_path) CLASS WeblisketFinder
   LOCAL jvrv, jvx := "", jvcN70425, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"findAll" )
            jvrv := Self:f_subDirectory:search_2( WeblisketFinder_jcls():f_KEY, AbFile_jcls():createAbFile_1( l_path ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70425
            IF ValType( jvcN70425 ) != "C"
                jvcN70425 := JR_Caught( jvcN70425 )
                IF JR_InstanceOf( jvcN70425, "Exception" )
                l_e := jvcN70425
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"findAll", l_e )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"findAll", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70425 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstallationPath_1(l_file) CLASS WeblisketFinder
   LOCAL l_filePath, l_end, jvrv, jvx := "", jvcN70836, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_filePath := l_file:getPath_0()
            l_end := l_filePath:indexOf_1( WeblisketFinder_jcls():f_KEY )
            IF ( l_end < 0 )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := l_filePath:substring_2( 0, l_end )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70836
            IF ValType( jvcN70836 ) != "C"
                jvcN70836 := JR_Caught( jvcN70836 )
                IF JR_InstanceOf( jvcN70836, "Exception" )
                l_e := jvcN70836
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getInstallationPath", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70836 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD main_1(l_args) CLASS WeblisketFinder_jstatics
   LOCAL l_stringUtil, l_vector
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_vector := WeblisketFinder_jcls():getInstance_0():findAll_1( l_stringUtil:f_EMPTY_STRING )
        System_jcls():f_out:println_1( l_vector:size_0() )
    RETURN NIL



