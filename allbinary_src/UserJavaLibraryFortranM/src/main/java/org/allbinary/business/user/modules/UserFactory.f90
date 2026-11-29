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
! package org.allbinary.business.user.modules
module UserFactory_m
  use JR_m
  use HashMap_m
  use UserFactoryInterface_m
  use UserInterface_m
  use User_m
  implicit none

  type, extends(UserFactoryInterface) :: UserFactory
  contains
    procedure :: jm_getInstance_1 => UserFactory_jm_getInstance_1
  end type


contains

  function UserFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserFactory)
      jresult => object
    end select
  end function

  recursive function UserFactory_jnew_0() result(this)
    class(UserFactory), pointer :: this
    allocate(this)
    this%jclass = 'UserFactory'
        continue
  end function

  recursive function UserFactory_jm_getInstance_1(this, j_hashMap) result(jresult)
    class(UserFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(UserInterface), pointer :: jresult
        jresult => User_jnew_1(j_hashMap)
        return
  end function
end module UserFactory_m

