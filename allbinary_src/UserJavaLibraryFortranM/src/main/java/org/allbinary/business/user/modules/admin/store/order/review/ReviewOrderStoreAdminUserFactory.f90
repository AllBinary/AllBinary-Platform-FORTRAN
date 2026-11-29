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
! package org.allbinary.business.user.modules.admin.store.order.review
module ReviewOrderStoreAdminUserFactory_m
  use JR_m
  use HashMap_m
  use UserFactoryInterface_m
  use UserInterface_m
  use ReviewOrderStoreAdminUser_m
  implicit none

  type, extends(UserFactoryInterface) :: ReviewOrderStoreAdminUserFactory
  contains
    procedure :: jm_getInstance_0 => ReviewOrderStoreAdminUserFactory_jm_getInstance_0
    procedure :: jm_getInstance_1 => ReviewOrderStoreAdminUserFactory_jm_getInstance_1
  end type


contains

  function ReviewOrderStoreAdminUserFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ReviewOrderStoreAdminUserFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ReviewOrderStoreAdminUserFactory)
      jresult => object
    end select
  end function

  recursive function ReviewOrderStoreAdminUserFactory_jnew_0() result(this)
    class(ReviewOrderStoreAdminUserFactory), pointer :: this
    allocate(this)
    this%jclass = 'ReviewOrderStoreAdminUserFactory'
        continue
  end function

  recursive function ReviewOrderStoreAdminUserFactory_jm_getInstance_0(this) result(jresult)
    class(ReviewOrderStoreAdminUserFactory), target :: this
    class(UserInterface), pointer :: jresult
        jresult => ReviewOrderStoreAdminUser_jnew_0()
        return
  end function

  recursive function ReviewOrderStoreAdminUserFactory_jm_getInstance_1(this, j_hashMap) result(jresult)
    class(ReviewOrderStoreAdminUserFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(UserInterface), pointer :: jresult
        jresult => ReviewOrderStoreAdminUser_jnew_1(j_hashMap)
        return
  end function
end module ReviewOrderStoreAdminUserFactory_m

