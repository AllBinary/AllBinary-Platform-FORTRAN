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
! package org.allbinary.business.user.modules.admin.store.web.view.editor
module ViewEditorWebStoreAdminUserFactory_m
  use JR_m
  use HashMap_m
  use UserFactoryInterface_m
  use UserInterface_m
  use ViewEditorWebStoreAdminUser_m
  implicit none

  type, extends(UserFactoryInterface) :: ViewEditorWebStoreAdminUserFactory
  contains
    procedure :: jm_getInstance_0 => ViewEditorWebStoreAdminUserFactory_jm_getInstance_0
    procedure :: jm_getInstance_1 => ViewEditorWebStoreAdminUserFactory_jm_getInstance_1
  end type


contains

  function ViewEditorWebStoreAdminUserFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ViewEditorWebStoreAdminUserFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ViewEditorWebStoreAdminUserFactory)
      jresult => object
    end select
  end function

  recursive function ViewEditorWebStoreAdminUserFactory_jnew_0() result(this)
    class(ViewEditorWebStoreAdminUserFactory), pointer :: this
    allocate(this)
    this%jclass = 'ViewEditorWebStoreAdminUserFactory'
        continue
  end function

  recursive function ViewEditorWebStoreAdminUserFactory_jm_getInstance_0(this) result(jresult)
    class(ViewEditorWebStoreAdminUserFactory), target :: this
    class(UserInterface), pointer :: jresult
        jresult => ViewEditorWebStoreAdminUser_jnew_0()
        return
  end function

  recursive function ViewEditorWebStoreAdminUserFactory_jm_getInstance_1(this, j_hashMap) result(jresult)
    class(ViewEditorWebStoreAdminUserFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(UserInterface), pointer :: jresult
        jresult => ViewEditorWebStoreAdminUser_jnew_1(j_hashMap)
        return
  end function
end module ViewEditorWebStoreAdminUserFactory_m

