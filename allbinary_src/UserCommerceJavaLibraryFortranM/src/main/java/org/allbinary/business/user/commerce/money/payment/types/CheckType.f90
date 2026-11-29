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
module CheckType_m
  use JR_m
  implicit none

  type, extends(JObject) :: CheckType
    type(JString), allocatable :: f_types(:)
  end type


contains

  function CheckType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CheckType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CheckType)
      jresult => object
    end select
  end function

  recursive function CheckType_jnew_0() result(this)
    class(CheckType), pointer :: this
    allocate(this)
    this%jclass = 'CheckType'
    this%f_types = [JString :: JString('Check'), JString('Money Order'), JString('Cashiers Check')]
        continue
  end function
end module CheckType_m

