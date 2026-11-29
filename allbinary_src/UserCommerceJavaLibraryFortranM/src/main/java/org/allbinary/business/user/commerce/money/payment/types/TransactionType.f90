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
! package org.allbinary.business.user.commerce.money.payment.types
module TransactionType_m
  use JR_m
  use String_m
  implicit none

  type, extends(JObject) :: TransactionType
    character(len=:), allocatable :: f_name
  contains
    procedure :: jm_isEqual_1 => TransactionType_jm_isEqual_1
    procedure :: jm_toString_0 => TransactionType_jm_toString_0
  end type


contains

  function TransactionType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransactionType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransactionType)
      jresult => object
    end select
  end function

  recursive function TransactionType_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(TransactionType), pointer :: this
    allocate(this)
    this%jclass = 'TransactionType'
    this%f_name = ''
    
        this%f_name = j_name
  end function

  recursive function TransactionType_jm_isEqual_1(this, j_transactionType) result(jresult)
    class(TransactionType), target :: this
    class(TransactionType), target, optional :: j_transactionType
    logical :: jresult
    character(len=:), allocatable :: jtemp1
        jtemp1 = this%jm_toString_0()
        if ((JR_compareTo(jtemp1, j_transactionType%jm_toString_0()) == 0)) then
            jresult = .true.
        return
        else
            jresult = .false.
        return
        end if
  end function

  recursive function TransactionType_jm_toString_0(this) result(jresult)
    class(TransactionType), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module TransactionType_m

