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
module TransactionResultEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransactionResultEntity_m
  implicit none

  type, extends(JObject) :: TransactionResultEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getTransactionResultEntityInstance_0 => TransactionResultEntityFactory_jm_getTransactionResult_c0546477
  end type

  class(TransactionResultEntityFactory), pointer, save :: TransactionResultEntityFactory_jcell_instance => null()
  logical, save :: TransactionResultEntityFactory_jset_instance = .false.

contains

  function TransactionResultEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransactionResultEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransactionResultEntityFactory)
      jresult => object
    end select
  end function

  function TransactionResultEntityFactory_jstatic_instance() result(jresult)
    class(TransactionResultEntityFactory), pointer :: jresult
    if (.not. TransactionResultEntityFactory_jset_instance) then
      TransactionResultEntityFactory_jset_instance = .true.
      TransactionResultEntityFactory_jcell_instance => TransactionResultEntityFactory_jnew_0()
    end if
    jresult => TransactionResultEntityFactory_jcell_instance
  end function

  subroutine TransactionResultEntityFactory_jsetstatic_instance(jvalue)
    class(TransactionResultEntityFactory), target, optional :: jvalue
    TransactionResultEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      TransactionResultEntityFactory_jcell_instance => jvalue
    else
      TransactionResultEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TransactionResultEntityFactory_jnew_0() result(this)
    class(TransactionResultEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransactionResultEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function TransactionResultEntityFactory_jm_getInstance_0() result(jresult)
    class(TransactionResultEntityFactory), pointer :: jresult
        jresult => TransactionResultEntityFactory_jstatic_instance()
        return
  end function

  recursive function TransactionResultEntityFactory_jm_getTransactionResult_c0546477(this) result(jresult)
    class(TransactionResultEntityFactory), target :: this
    class(TransactionResultEntity), pointer :: jresult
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
            jresult => TransactionResultEntity_jnew_0()
            return
  end function
end module TransactionResultEntityFactory_m

