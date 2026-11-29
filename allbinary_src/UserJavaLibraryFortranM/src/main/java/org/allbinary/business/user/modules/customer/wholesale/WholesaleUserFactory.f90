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
! package org.allbinary.business.user.modules.customer.wholesale
module WholesaleUserFactory_m
  use JR_m
  use HashMap_m
  use UserFactoryInterface_m
  use UserInterface_m
  use WholesaleUser_m
  implicit none

  type, extends(UserFactoryInterface) :: WholesaleUserFactory
  contains
    procedure :: jm_getInstance_0 => WholesaleUserFactory_jm_getInstance_0
    procedure :: jm_getInstance_1 => WholesaleUserFactory_jm_getInstance_1
  end type


contains

  function WholesaleUserFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WholesaleUserFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WholesaleUserFactory)
      jresult => object
    end select
  end function

  recursive function WholesaleUserFactory_jnew_0() result(this)
    class(WholesaleUserFactory), pointer :: this
    allocate(this)
    this%jclass = 'WholesaleUserFactory'
        continue
  end function

  recursive function WholesaleUserFactory_jm_getInstance_0(this) result(jresult)
    class(WholesaleUserFactory), target :: this
    class(UserInterface), pointer :: jresult
        jresult => WholesaleUser_jnew_0()
        return
  end function

  recursive function WholesaleUserFactory_jm_getInstance_1(this, j_hashMap) result(jresult)
    class(WholesaleUserFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(UserInterface), pointer :: jresult
        jresult => WholesaleUser_jnew_1(j_hashMap)
        return
  end function
end module WholesaleUserFactory_m

