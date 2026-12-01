// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction
#include "hbclass.ch"

CREATE CLASS TransactionResult INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_keyValuePairs
   VAR f_result
   METHOD initFields_TransactionResult()
   METHOD jifaces()
   METHOD jinit_TransactionResult_1_String(l_result)
   METHOD jinit_TransactionResult_1_HashMap(l_keyValuePairs)
   METHOD toString_0()
   METHOD toHashMap_0()
   METHOD getAllPossibleKeys_0()
   METHOD getValues_0()
   METHOD getPnRef_0()
   METHOD getRespMsg_0()
   METHOD getResult_0()
   METHOD getScore_0()
   METHOD getStatus_0()
   METHOD getFraudCode_0()
   METHOD getFraudMsg_0()
   METHOD getOrigResult_0()
   METHOD getAvsAddr_0()
   METHOD getAvsZip_0()
   METHOD getErrCode_0()
   METHOD getException1_0()
   METHOD getException2_0()
   METHOD getException3_0()
   METHOD getException4_0()
   METHOD getException5_0()
   METHOD getException6_0()
   METHOD getException7_0()
   METHOD getReason1_0()
   METHOD getReason2_0()
   METHOD getReason3_0()
   METHOD jinit_TransactionResult_1(a1)
ENDCLASS

CREATE CLASS TransactionResult_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransactionResult_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransactionResult_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransactionResult_jstatics
   RETURN Self

METHOD initFields_TransactionResult() CLASS TransactionResult
   TransactionResult_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TransactionResult
   RETURN " TransactionResultInterface " + ::JObject:jifaces()

    
METHOD jinit_TransactionResult_1_String(l_result) CLASS TransactionResult
   LOCAL l_tokenizer, l_tokens, l_tokenizer2, l_hashtable, jvcN69577, l_e, l_exceptionMessage
   ::JObject:jinit_JObject_0()
   ::initFields_TransactionResult()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_result := l_result
            l_tokenizer := Tokenizer():jinit_Tokenizer_1( CommonSeps_jcls():getInstance_0():f_AMPERSAND )
            l_tokens := l_tokenizer:getTokensFromString_2( l_result, BasicArrayListD():jinit_BasicArrayListD_0() )
            l_tokenizer2 := Tokenizer():jinit_Tokenizer_1( CommonSeps_jcls():getInstance_0():f_EQUALS )
            l_hashtable := l_tokenizer2:getTokens_1( l_tokens )
            Self:f_keyValuePairs:putAll_1( l_hashtable )
        RECOVER USING jvcN69577
            IF ValType( jvcN69577 ) != "C"
                jvcN69577 := JR_Caught( jvcN69577 )
                IF JR_InstanceOf( jvcN69577, "Exception" )
                l_e := jvcN69577
            l_exceptionMessage := e"TransactionResult Constructor Failed"
            Self:f_logUtil:putF_3( l_exceptionMessage, Self, Self:f_commonStrings:f_CONSTRUCTOR )
                ELSE
                    Break( jvcN69577 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD jinit_TransactionResult_1_HashMap(l_keyValuePairs) CLASS TransactionResult
   ::JObject:jinit_JObject_0()
   ::initFields_TransactionResult()
        l_keyValuePairs := l_keyValuePairs
        Self:f_result := e"Needs to have the hashmap converted to string for other constructor"
   RETURN Self

    
METHOD toString_0() CLASS TransactionResult
        RETURN Self:f_result

    
METHOD toHashMap_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs

    
METHOD getAllPossibleKeys_0() CLASS TransactionResult
   LOCAL l_paymentTransactionKeysFactory, l_verisignResponseKeys
        l_paymentTransactionKeysFactory := PaymentTransactionKeysFactory_jcls():getInstance_0()
        l_verisignResponseKeys := BasicArrayListD():jinit_BasicArrayListD_0()
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_RESULT:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_PNREF:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_RESPMSG:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_AUTHCODE:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_AVSADDR:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_AVSZIP:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_ORIGRESULT:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_STATUS:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_FRAUDCODE:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_FRAUDMSG:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_ERRCODE:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_SCORE:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_REASON1:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_REASON2:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_REASON3:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_EXCEPTION1:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_EXCEPTION2:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_EXCEPTION3:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_EXCEPTION4:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_EXCEPTION5:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_EXCEPTION6:toString_0() )
        l_verisignResponseKeys:add_1( l_paymentTransactionKeysFactory:f_EXCEPTION7:toString_0() )
        RETURN l_verisignResponseKeys

    
METHOD getValues_0() CLASS TransactionResult
   LOCAL l_keyVector, l_valueVector, l_size, l_i, jvforN71560, l_key, l_stringUtil
        l_keyVector := ::getAllPossibleKeys_0()
        l_valueVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := l_keyVector:size_0()
        l_i := 0
        jvforN71560 := .T.
        DO WHILE IIF( jvforN71560, ( jvforN71560 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_key := l_keyVector:get_1( l_i )
            IF Self:f_keyValuePairs:containsKey_1( l_key )
                l_valueVector:add_1( Self:f_keyValuePairs:get_1( l_key ) )
            ELSE
                l_stringUtil := StringUtil_jcls():getInstance_0()
                l_valueVector:add_1( l_stringUtil:f_EMPTY_STRING )
            ENDIF
        ENDDO
        RETURN l_valueVector

    
METHOD getPnRef_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_PNREF:toString_0() )

    
METHOD getRespMsg_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_RESPMSG:toString_0() )

    
METHOD getResult_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_RESULT:toString_0() )

    
METHOD getScore_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_SCORE:toString_0() )

    
METHOD getStatus_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_STATUS:toString_0() )

    
METHOD getFraudCode_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_FRAUDCODE:toString_0() )

    
METHOD getFraudMsg_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_FRAUDMSG:toString_0() )

    
METHOD getOrigResult_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_ORIGRESULT:toString_0() )

    
METHOD getAvsAddr_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_AVSADDR:toString_0() )

    
METHOD getAvsZip_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_AVSZIP:toString_0() )

    
METHOD getErrCode_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_ERRCODE:toString_0() )

    
METHOD getException1_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_EXCEPTION1:toString_0() )

    
METHOD getException2_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_EXCEPTION2:toString_0() )

    
METHOD getException3_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_EXCEPTION3:toString_0() )

    
METHOD getException4_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_EXCEPTION4:toString_0() )

    
METHOD getException5_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_EXCEPTION5:toString_0() )

    
METHOD getException6_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_EXCEPTION6:toString_0() )

    
METHOD getException7_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_EXCEPTION7:toString_0() )

    
METHOD getReason1_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_REASON1:toString_0() )

    
METHOD getReason2_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_REASON2:toString_0() )

    
METHOD getReason3_0() CLASS TransactionResult
        RETURN Self:f_keyValuePairs:get_1( PaymentTransactionKeysFactory_jcls():getInstance_0():f_REASON3:toString_0() )


METHOD jinit_TransactionResult_1(a1) CLASS TransactionResult
    IF JR_IsStr(a1)
        RETURN ::jinit_TransactionResult_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_TransactionResult_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_TransactionResult_1_String(a1)


