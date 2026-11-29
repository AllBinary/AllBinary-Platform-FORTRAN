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
! package org.allbinary.business.user.modules.admin.store.web.wizard
module WizardWebStoreAdminUserFactory_m
  use JR_m
  use HashMap_m
  use UserFactoryInterface_m
  use UserInterface_m
  use WizardWebStoreAdminUser_m
  implicit none

  type, extends(UserFactoryInterface) :: WizardWebStoreAdminUserFactory
  contains
    procedure :: jm_getInstance_0 => WizardWebStoreAdminUserFactory_jm_getInstance_0
    procedure :: jm_getInstance_1 => WizardWebStoreAdminUserFactory_jm_getInstance_1
  end type


contains

  function WizardWebStoreAdminUserFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WizardWebStoreAdminUserFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WizardWebStoreAdminUserFactory)
      jresult => object
    end select
  end function

  recursive function WizardWebStoreAdminUserFactory_jnew_0() result(this)
    class(WizardWebStoreAdminUserFactory), pointer :: this
    allocate(this)
    this%jclass = 'WizardWebStoreAdminUserFactory'
        continue
  end function

  recursive function WizardWebStoreAdminUserFactory_jm_getInstance_0(this) result(jresult)
    class(WizardWebStoreAdminUserFactory), target :: this
    class(UserInterface), pointer :: jresult
        jresult => WizardWebStoreAdminUser_jnew_0()
        return
  end function

  recursive function WizardWebStoreAdminUserFactory_jm_getInstance_1(this, j_hashMap) result(jresult)
    class(WizardWebStoreAdminUserFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(UserInterface), pointer :: jresult
        jresult => WizardWebStoreAdminUser_jnew_1(j_hashMap)
        return
  end function
end module WizardWebStoreAdminUserFactory_m

