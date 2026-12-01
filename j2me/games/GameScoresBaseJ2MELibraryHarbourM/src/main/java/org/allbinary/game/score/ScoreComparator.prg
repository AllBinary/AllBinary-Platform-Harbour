// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS ScoreComparator INHERIT JObject
   VAR f_logUtil
   VAR f_isHighestBest INIT .F.
   METHOD initFields_ScoreComparator()
   METHOD jifaces()
   METHOD jinit_ScoreComparator_1(l_isHighestBest)
   METHOD getBestScore_0()
   METHOD compare_2(l_recordOne, l_recordTwo)
   METHOD getHighTooLow_2(l_scoreOne, l_scoreTwo)
   METHOD getLowTooHigh_2(l_scoreOne, l_scoreTwo)
ENDCLASS

CREATE CLASS ScoreComparator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScoreComparator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScoreComparator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScoreComparator_jstatics
   RETURN Self

METHOD initFields_ScoreComparator() CLASS ScoreComparator
   ScoreComparator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ScoreComparator
   RETURN " RecordComparator " + ::JObject:jifaces()

    
METHOD jinit_ScoreComparator_1(l_isHighestBest) CLASS ScoreComparator
   ::JObject:jinit_JObject_0()
   ::initFields_ScoreComparator()
        Self:f_isHighestBest := l_isHighestBest
   RETURN Self

    
METHOD getBestScore_0() CLASS ScoreComparator
        RETURN IIF( Self:f_isHighestBest, Long_jcls():f_MAX_VALUE, 0 )

    
METHOD compare_2(l_recordOne, l_recordTwo) CLASS ScoreComparator
   LOCAL l_byteArrayInputStreamOne, l_inputStreamOne, l_byteArrayInputStreamTwo, l_inputStreamTwo, l_scoreOne, l_scoreTwo, jvcN69728, l_e, l_commonStrings
        l_byteArrayInputStreamOne := ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_recordOne )
        l_inputStreamOne := DataInputStream():jinit_DataInputStream_1( l_byteArrayInputStreamOne )
        l_byteArrayInputStreamTwo := ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_recordTwo )
        l_inputStreamTwo := DataInputStream():jinit_DataInputStream_1( l_byteArrayInputStreamTwo )
        l_scoreOne := 0
        l_scoreTwo := 0
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inputStreamOne:readUTF_0()
            l_inputStreamTwo:readUTF_0()
            l_scoreOne := l_inputStreamOne:readLong_0()
            l_scoreTwo := l_inputStreamTwo:readLong_0()
        RECOVER USING jvcN69728
            IF ValType( jvcN69728 ) != "C"
                jvcN69728 := JR_Caught( jvcN69728 )
                IF JR_InstanceOf( jvcN69728, "EOFException" )
                l_e := jvcN69728
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"compare", l_e )
                ELSEIF JR_InstanceOf( jvcN69728, "IOException" )
                l_e := jvcN69728
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"compare", l_e )
                ELSEIF JR_InstanceOf( jvcN69728, "Exception" )
                l_e := jvcN69728
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"compare", l_e )
                ELSE
                    Break( jvcN69728 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF Self:f_isHighestBest
            RETURN ::getHighTooLow_2( l_scoreOne, l_scoreTwo )
        ELSE
            RETURN ::getLowTooHigh_2( l_scoreOne, l_scoreTwo )
        ENDIF
    RETURN NIL

    
METHOD getHighTooLow_2(l_scoreOne, l_scoreTwo) CLASS ScoreComparator
        IF ( l_scoreOne > l_scoreTwo )
            RETURN RecordComparator_jcls():f_PRECEDES
        ELSEIF ( l_scoreOne < l_scoreTwo )
            RETURN RecordComparator_jcls():f_FOLLOWS
        ELSE
            RETURN RecordComparator_jcls():f_EQUIVALENT
        ENDIF
    RETURN NIL

    
METHOD getLowTooHigh_2(l_scoreOne, l_scoreTwo) CLASS ScoreComparator
        IF ( l_scoreOne < l_scoreTwo )
            RETURN RecordComparator_jcls():f_PRECEDES
        ELSEIF ( l_scoreOne > l_scoreTwo )
            RETURN RecordComparator_jcls():f_FOLLOWS
        ELSE
            RETURN RecordComparator_jcls():f_EQUIVALENT
        ENDIF
    RETURN NIL



