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
module TransactionResultInterface_m
  use JR_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: TransactionResultInterface
  contains
    procedure :: jm_toString_0 => TransactionResultInterface_jm_toString_0
    procedure :: jm_getValues_0 => TransactionResultInterface_jm_getValues_0
    procedure :: jm_getResult_0 => TransactionResultInterface_jm_getResult_0
    procedure :: jm_getPnRef_0 => TransactionResultInterface_jm_getPnRef_0
    procedure :: jm_getRespMsg_0 => TransactionResultInterface_jm_getRespMsg_0
    procedure :: jm_getAvsAddr_0 => TransactionResultInterface_jm_getAvsAddr_0
    procedure :: jm_getAvsZip_0 => TransactionResultInterface_jm_getAvsZip_0
    procedure :: jm_getOrigResult_0 => TransactionResultInterface_jm_getOrigResult_0
    procedure :: jm_getStatus_0 => TransactionResultInterface_jm_getStatus_0
    procedure :: jm_getFraudCode_0 => TransactionResultInterface_jm_getFraudCode_0
    procedure :: jm_getFraudMsg_0 => TransactionResultInterface_jm_getFraudMsg_0
    procedure :: jm_getErrCode_0 => TransactionResultInterface_jm_getErrCode_0
    procedure :: jm_getScore_0 => TransactionResultInterface_jm_getScore_0
    procedure :: jm_getReason1_0 => TransactionResultInterface_jm_getReason1_0
    procedure :: jm_getReason2_0 => TransactionResultInterface_jm_getReason2_0
    procedure :: jm_getReason3_0 => TransactionResultInterface_jm_getReason3_0
    procedure :: jm_getException1_0 => TransactionResultInterface_jm_getException1_0
    procedure :: jm_getException2_0 => TransactionResultInterface_jm_getException2_0
    procedure :: jm_getException3_0 => TransactionResultInterface_jm_getException3_0
    procedure :: jm_getException4_0 => TransactionResultInterface_jm_getException4_0
    procedure :: jm_getException5_0 => TransactionResultInterface_jm_getException5_0
    procedure :: jm_getException6_0 => TransactionResultInterface_jm_getException6_0
    procedure :: jm_getException7_0 => TransactionResultInterface_jm_getException7_0
  end type


contains

  function TransactionResultInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransactionResultInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransactionResultInterface)
      jresult => object
    end select
  end function

  function TransactionResultInterface_jnew_0() result(this)
    class(TransactionResultInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransactionResultInterface'
  end function

  recursive function TransactionResultInterface_jm_toString_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.toString'
  end function

  recursive function TransactionResultInterface_jm_getValues_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getValues'
  end function

  recursive function TransactionResultInterface_jm_getResult_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getResult'
  end function

  recursive function TransactionResultInterface_jm_getPnRef_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getPnRef'
  end function

  recursive function TransactionResultInterface_jm_getRespMsg_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getRespMsg'
  end function

  recursive function TransactionResultInterface_jm_getAvsAddr_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getAvsAddr'
  end function

  recursive function TransactionResultInterface_jm_getAvsZip_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getAvsZip'
  end function

  recursive function TransactionResultInterface_jm_getOrigResult_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getOrigResult'
  end function

  recursive function TransactionResultInterface_jm_getStatus_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getStatus'
  end function

  recursive function TransactionResultInterface_jm_getFraudCode_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getFraudCode'
  end function

  recursive function TransactionResultInterface_jm_getFraudMsg_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getFraudMsg'
  end function

  recursive function TransactionResultInterface_jm_getErrCode_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getErrCode'
  end function

  recursive function TransactionResultInterface_jm_getScore_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getScore'
  end function

  recursive function TransactionResultInterface_jm_getReason1_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getReason1'
  end function

  recursive function TransactionResultInterface_jm_getReason2_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getReason2'
  end function

  recursive function TransactionResultInterface_jm_getReason3_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getReason3'
  end function

  recursive function TransactionResultInterface_jm_getException1_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getException1'
  end function

  recursive function TransactionResultInterface_jm_getException2_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getException2'
  end function

  recursive function TransactionResultInterface_jm_getException3_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getException3'
  end function

  recursive function TransactionResultInterface_jm_getException4_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getException4'
  end function

  recursive function TransactionResultInterface_jm_getException5_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getException5'
  end function

  recursive function TransactionResultInterface_jm_getException6_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getException6'
  end function

  recursive function TransactionResultInterface_jm_getException7_0(this) result(jresult)
    class(TransactionResultInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransactionResultInterface.getException7'
  end function
end module TransactionResultInterface_m

