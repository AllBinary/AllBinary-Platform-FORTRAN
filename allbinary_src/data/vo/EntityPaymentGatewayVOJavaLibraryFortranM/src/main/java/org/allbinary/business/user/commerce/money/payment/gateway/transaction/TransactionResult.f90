!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.business.user.commerce.money.payment.gateway.transaction
module TransactionResult_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use StringUtil_m
  use Tokenizer_m
  use CommonSeps_m
  use CommonStrings_m
  use ABHashtable_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use TransactionResultInterface_m
  use PaymentTransactionKeysFactory_m
  implicit none

  type, extends(TransactionResultInterface) :: TransactionResult
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(HashMap), pointer :: f_keyValuePairs => null()
    character(len=:), allocatable :: f_result
  contains
    procedure :: jm_toString_0 => TransactionResult_jm_toString_0
    procedure :: jm_toHashMap_0 => TransactionResult_jm_toHashMap_0
    procedure :: jm_getAllPossibleKeys_0 => TransactionResult_jm_getAllPossibleKeys_0
    procedure :: jm_getValues_0 => TransactionResult_jm_getValues_0
    procedure :: jm_getPnRef_0 => TransactionResult_jm_getPnRef_0
    procedure :: jm_getRespMsg_0 => TransactionResult_jm_getRespMsg_0
    procedure :: jm_getResult_0 => TransactionResult_jm_getResult_0
    procedure :: jm_getScore_0 => TransactionResult_jm_getScore_0
    procedure :: jm_getStatus_0 => TransactionResult_jm_getStatus_0
    procedure :: jm_getFraudCode_0 => TransactionResult_jm_getFraudCode_0
    procedure :: jm_getFraudMsg_0 => TransactionResult_jm_getFraudMsg_0
    procedure :: jm_getOrigResult_0 => TransactionResult_jm_getOrigResult_0
    procedure :: jm_getAvsAddr_0 => TransactionResult_jm_getAvsAddr_0
    procedure :: jm_getAvsZip_0 => TransactionResult_jm_getAvsZip_0
    procedure :: jm_getErrCode_0 => TransactionResult_jm_getErrCode_0
    procedure :: jm_getException1_0 => TransactionResult_jm_getException1_0
    procedure :: jm_getException2_0 => TransactionResult_jm_getException2_0
    procedure :: jm_getException3_0 => TransactionResult_jm_getException3_0
    procedure :: jm_getException4_0 => TransactionResult_jm_getException4_0
    procedure :: jm_getException5_0 => TransactionResult_jm_getException5_0
    procedure :: jm_getException6_0 => TransactionResult_jm_getException6_0
    procedure :: jm_getException7_0 => TransactionResult_jm_getException7_0
    procedure :: jm_getReason1_0 => TransactionResult_jm_getReason1_0
    procedure :: jm_getReason2_0 => TransactionResult_jm_getReason2_0
    procedure :: jm_getReason3_0 => TransactionResult_jm_getReason3_0
  end type


contains

  function TransactionResult_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransactionResult), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransactionResult)
      jresult => object
    end select
  end function

  recursive function TransactionResult_jnew_1(j_result) result(this)
    character(len=*), intent(in) :: j_result
    class(TransactionResult), pointer :: this
    class(Tokenizer), pointer :: j_tokenizer
    class(BasicArrayList), pointer :: j_tokens
    class(Tokenizer), pointer :: j_tokenizer2
    class(ABHashtable), pointer :: j_hashtable
    character(len=:), allocatable :: j_exceptionMessage
    class(CommonSeps), pointer :: jtemp1
    class(CommonSeps), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransactionResult'
    this%f_result = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        continue ! try
            this%f_result = j_result
            jtemp1 => CommonSeps_jm_getInstance_0()
            j_tokenizer => Tokenizer_jnew_1(jtemp1%f_AMPERSAND)
            j_tokens => j_tokenizer%jm_getTokensFromString_2(j_result, BasicArrayListD_jnew_0())
            jtemp2 => CommonSeps_jm_getInstance_0()
            j_tokenizer2 => Tokenizer_jnew_1(jtemp2%f_EQUALS)
            j_hashtable => j_tokenizer2%jm_getTokens_1(j_tokens)
            call this%f_keyValuePairs%jm_putAll_1(j_hashtable)
  end function

  recursive function TransactionResult_jnew_1b(j_keyValuePairs) result(this)
    class(HashMap), target, optional :: j_keyValuePairs
    class(HashMap), pointer :: j_keyValuePairs_jlocal
    class(TransactionResult), pointer :: this
    j_keyValuePairs_jlocal => null()
    if (present(j_keyValuePairs)) j_keyValuePairs_jlocal => j_keyValuePairs
    allocate(this)
    this%jclass = 'TransactionResult'
    this%f_result = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        j_keyValuePairs_jlocal => j_keyValuePairs_jlocal
        this%f_result = 'Needs to have the hashmap converted to string for other constructor'
  end function

  recursive function TransactionResult_jm_toString_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_result
        return
  end function

  recursive function TransactionResult_jm_toHashMap_0(this) result(jresult)
    class(TransactionResult), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_keyValuePairs
        return
  end function

  recursive function TransactionResult_jm_getAllPossibleKeys_0(this) result(jresult)
    class(TransactionResult), target :: this
    class(BasicArrayList), pointer :: jresult
    class(PaymentTransactionKeysFactory), pointer :: j_paymentTransactionKeysFactory
    class(BasicArrayList), pointer :: j_verisignResponseKeys
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_paymentTransactionKeysFactory => PaymentTransactionKeysFactory_jm_getInstance_0()
        j_verisignResponseKeys => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_RESULT)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_PNREF)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_RESPMSG)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_AUTHCODE)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_AVSADDR)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_AVSZIP)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_ORIGRESULT)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_STATUS)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_FRAUDCODE)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_FRAUDMSG)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_ERRCODE)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_SCORE)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_REASON1)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_REASON2)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_REASON3)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION1)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION2)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION3)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION4)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION5)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION6)))
        jdiscardBoolean = j_verisignResponseKeys%jm_add_1(JR_boxString(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION7)))
        jresult => j_verisignResponseKeys
        return
  end function

  recursive function TransactionResult_jm_getValues_0(this) result(jresult)
    class(TransactionResult), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_keyVector
    class(BasicArrayList), pointer :: j_valueVector
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    class(StringUtil), pointer :: j_stringUtil
    integer(4) :: j_i
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_keyVector => this%jm_getAllPossibleKeys_0()
        j_valueVector => BasicArrayListD_jnew_0()
        j_size = j_keyVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_key = JR_toString(j_keyVector%jm_get_1(j_i))
            if (this%f_keyValuePairs%jm_containsKey_1(j_key)) then
                jdiscardBoolean = j_valueVector%jm_add_1(this%f_keyValuePairs%jm_get_1(j_key))
            else
                j_stringUtil => StringUtil_jm_getInstance_0()
                jdiscardBoolean = j_valueVector%jm_add_1(JR_boxString(j_stringUtil%f_EMPTY_STRING))
            end if
            j_i = j_i + 1
        end do
        jresult => j_valueVector
        return
  end function

  recursive function TransactionResult_jm_getPnRef_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp3
        jtemp3 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp3%f_PNREF)))
        return
  end function

  recursive function TransactionResult_jm_getRespMsg_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp4
        jtemp4 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp4%f_RESPMSG)))
        return
  end function

  recursive function TransactionResult_jm_getResult_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp5
        jtemp5 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp5%f_RESULT)))
        return
  end function

  recursive function TransactionResult_jm_getScore_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp6
        jtemp6 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp6%f_SCORE)))
        return
  end function

  recursive function TransactionResult_jm_getStatus_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp7
        jtemp7 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp7%f_STATUS)))
        return
  end function

  recursive function TransactionResult_jm_getFraudCode_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp8
        jtemp8 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp8%f_FRAUDCODE)))
        return
  end function

  recursive function TransactionResult_jm_getFraudMsg_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp9
        jtemp9 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp9%f_FRAUDMSG)))
        return
  end function

  recursive function TransactionResult_jm_getOrigResult_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp10
        jtemp10 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp10%f_ORIGRESULT)))
        return
  end function

  recursive function TransactionResult_jm_getAvsAddr_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp11
        jtemp11 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp11%f_AVSADDR)))
        return
  end function

  recursive function TransactionResult_jm_getAvsZip_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp12
        jtemp12 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp12%f_AVSZIP)))
        return
  end function

  recursive function TransactionResult_jm_getErrCode_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp13
        jtemp13 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp13%f_ERRCODE)))
        return
  end function

  recursive function TransactionResult_jm_getException1_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp14
        jtemp14 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp14%f_EXCEPTION1)))
        return
  end function

  recursive function TransactionResult_jm_getException2_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp15
        jtemp15 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp15%f_EXCEPTION2)))
        return
  end function

  recursive function TransactionResult_jm_getException3_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp16
        jtemp16 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp16%f_EXCEPTION3)))
        return
  end function

  recursive function TransactionResult_jm_getException4_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp17
        jtemp17 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp17%f_EXCEPTION4)))
        return
  end function

  recursive function TransactionResult_jm_getException5_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp18
        jtemp18 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp18%f_EXCEPTION5)))
        return
  end function

  recursive function TransactionResult_jm_getException6_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp19
        jtemp19 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp19%f_EXCEPTION6)))
        return
  end function

  recursive function TransactionResult_jm_getException7_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp20
        jtemp20 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp20%f_EXCEPTION7)))
        return
  end function

  recursive function TransactionResult_jm_getReason1_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp21
        jtemp21 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp21%f_REASON1)))
        return
  end function

  recursive function TransactionResult_jm_getReason2_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp22
        jtemp22 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp22%f_REASON2)))
        return
  end function

  recursive function TransactionResult_jm_getReason3_0(this) result(jresult)
    class(TransactionResult), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: jtemp23
        jtemp23 => PaymentTransactionKeysFactory_jm_getInstance_0()
        jresult = JR_toString(this%f_keyValuePairs%jm_get_1(JR_toString(jtemp23%f_REASON3)))
        return
  end function
end module TransactionResult_m

