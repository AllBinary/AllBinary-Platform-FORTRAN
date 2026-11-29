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
! package org.allbinary.business.user.subscription
module Subscription_m
  use JR_m
  use Boolean_m
  implicit none

  type, extends(JObject) :: Subscription
  contains
    procedure :: jm_isSubscribed_0 => Subscription_jm_isSubscribed_0
  end type


contains

  function Subscription_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Subscription), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Subscription)
      jresult => object
    end select
  end function

  recursive function Subscription_jnew_0() result(this)
    class(Subscription), pointer :: this
    allocate(this)
    this%jclass = 'Subscription'
        continue
  end function

  recursive function Subscription_jm_isSubscribed_0(this) result(jresult)
    class(Subscription), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function
end module Subscription_m

