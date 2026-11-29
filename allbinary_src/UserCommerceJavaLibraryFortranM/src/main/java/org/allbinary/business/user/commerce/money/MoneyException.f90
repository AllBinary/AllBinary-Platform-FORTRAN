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
! package org.allbinary.business.user.commerce.money
module MoneyException_m
  use JR_m
  implicit none

  type, extends(JObject) :: MoneyException
  end type


contains

  function MoneyException_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MoneyException), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MoneyException)
      jresult => object
    end select
  end function

  recursive function MoneyException_jnew_0() result(this)
    class(MoneyException), pointer :: this
    allocate(this)
    this%jclass = 'MoneyException'
        continue
  end function
end module MoneyException_m

function MoneyException_jnew_0_jext() result(this)
  use MoneyException_m, only: JObject, MoneyException_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => MoneyException_jnew_0()
end function

