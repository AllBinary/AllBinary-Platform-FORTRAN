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
! package org.allbinary.data.tables.user.commerce.money.payment.transaction
module TransactionEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransactionEntity_m
  implicit none

  type, extends(JObject) :: TransactionEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getTransactionEntityInstance_0 => TransactionEntityFactory_jm_getTransactionEntityInstance_0
  end type

  class(TransactionEntityFactory), pointer, save :: TransactionEntityFactory_jcell_instance => null()
  logical, save :: TransactionEntityFactory_jset_instance = .false.

contains

  function TransactionEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransactionEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransactionEntityFactory)
      jresult => object
    end select
  end function

  function TransactionEntityFactory_jstatic_instance() result(jresult)
    class(TransactionEntityFactory), pointer :: jresult
    if (.not. TransactionEntityFactory_jset_instance) then
      TransactionEntityFactory_jset_instance = .true.
      TransactionEntityFactory_jcell_instance => TransactionEntityFactory_jnew_0()
    end if
    jresult => TransactionEntityFactory_jcell_instance
  end function

  subroutine TransactionEntityFactory_jsetstatic_instance(jvalue)
    class(TransactionEntityFactory), target, optional :: jvalue
    TransactionEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      TransactionEntityFactory_jcell_instance => jvalue
    else
      TransactionEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TransactionEntityFactory_jnew_0() result(this)
    class(TransactionEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransactionEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function TransactionEntityFactory_jm_getInstance_0() result(jresult)
    class(TransactionEntityFactory), pointer :: jresult
        jresult => TransactionEntityFactory_jstatic_instance()
        return
  end function

  recursive function TransactionEntityFactory_jm_getTransactionEntityInstance_0(this) result(jresult)
    class(TransactionEntityFactory), target :: this
    class(TransactionEntity), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => TransactionEntity_jnew_0()
            return
  end function
end module TransactionEntityFactory_m

