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
! package org.allbinary.business.user.modules.admin
module AdminUserFactory_m
  use JR_m
  use HashMap_m
  use UserFactoryInterface_m
  use UserInterface_m
  use AdminUser_m
  implicit none

  type, extends(UserFactoryInterface) :: AdminUserFactory
  contains
    procedure :: jm_getInstance_0 => AdminUserFactory_jm_getInstance_0
    procedure :: jm_getInstance_1 => AdminUserFactory_jm_getInstance_1
  end type


contains

  function AdminUserFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdminUserFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdminUserFactory)
      jresult => object
    end select
  end function

  recursive function AdminUserFactory_jnew_0() result(this)
    class(AdminUserFactory), pointer :: this
    allocate(this)
    this%jclass = 'AdminUserFactory'
        continue
  end function

  recursive function AdminUserFactory_jm_getInstance_0(this) result(jresult)
    class(AdminUserFactory), target :: this
    class(UserInterface), pointer :: jresult
        jresult => AdminUser_jnew_0()
        return
  end function

  recursive function AdminUserFactory_jm_getInstance_1(this, j_hashMap) result(jresult)
    class(AdminUserFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(UserInterface), pointer :: jresult
        jresult => AdminUser_jnew_1(j_hashMap)
        return
  end function
end module AdminUserFactory_m

