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
! package org.allbinary.business.user.role
module UserRoleFactory_m
  use JR_m
  use UserFactory_m
  use AdminUserFactory_m
  use StoreAdminUserFactory_m
  use CustomerStoreAdminUserFactory_m
  use OrderStoreAdminUserFactory_m
  use AdjustOrderStoreAdminUserFactory_m
  use ReviewOrderStoreAdminUserFactory_m
  use ShipOrderStoreAdminUserFactory_m
  use PaymentStoreAdminUserFactory_m
  use ProductStoreAdminUserFactory_m
  use WebStoreAdminUserFactory_m
  use ViewEditorWebStoreAdminUserFactory_m
  use WizardWebStoreAdminUserFactory_m
  use WorkflowEditorWebStoreAdminUserFactory_m
  use SubscriberUserFactory_m
  use WholesaleUserFactory_m
  use BasicUserRoleFactory_m
  use UserRoleB_m
  use UserRole_m
  implicit none

  type, extends(JObject) :: UserRoleFactory
    class(BasicUserRoleFactory), pointer :: f_basicUserRoleFactory => null()
    class(UserRole), pointer :: f_INSTALLER => null()
    class(UserRole), pointer :: f_ADMINISTRATOR => null()
    class(UserRole), pointer :: f_CUSTOMER => null()
    class(UserRole), pointer :: f_SUBSCRIBERCUSTOMER => null()
    class(UserRole), pointer :: f_WHOLESALECUSTOMER => null()
    class(UserRole), pointer :: f_STOREMANAGER => null()
    class(UserRole), pointer :: f_PRODUCTMANAGER => null()
    class(UserRole), pointer :: f_CUSTOMERMANAGER => null()
    class(UserRole), pointer :: f_PAYMENTMANAGER => null()
    class(UserRole), pointer :: f_ORDERMANAGER => null()
    class(UserRole), pointer :: f_WEBMANAGER => null()
    class(UserRole), pointer :: f_REVIEWER => null()
    class(UserRole), pointer :: f_SHIPPING => null()
    class(UserRole), pointer :: f_ADJUSTER => null()
    class(UserRole), pointer :: f_WORKFLOWEDITOR => null()
    class(UserRole), pointer :: f_WIZARD => null()
    class(UserRole), pointer :: f_VIEWEDITOR => null()
  end type

  class(UserRoleFactory), pointer, save :: UserRoleFactory_jcell_instance => null()
  logical, save :: UserRoleFactory_jset_instance = .false.

contains

  function UserRoleFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserRoleFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserRoleFactory)
      jresult => object
    end select
  end function

  function UserRoleFactory_jstatic_instance() result(jresult)
    class(UserRoleFactory), pointer :: jresult
    if (.not. UserRoleFactory_jset_instance) then
      UserRoleFactory_jset_instance = .true.
      UserRoleFactory_jcell_instance => UserRoleFactory_jnew_0()
    end if
    jresult => UserRoleFactory_jcell_instance
  end function

  subroutine UserRoleFactory_jsetstatic_instance(jvalue)
    class(UserRoleFactory), target, optional :: jvalue
    UserRoleFactory_jset_instance = .true.
    if (present(jvalue)) then
      UserRoleFactory_jcell_instance => jvalue
    else
      UserRoleFactory_jcell_instance => null()
    end if
  end subroutine

  function UserRoleFactory_jnew_0() result(this)
    class(UserRoleFactory), pointer :: this
    allocate(this)
    this%jclass = 'UserRoleFactory'
    this%f_basicUserRoleFactory => BasicUserRoleFactory_jm_getInstance_0()
    this%f_INSTALLER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_INSTALLER, null())
    this%f_ADMINISTRATOR => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_ADMINISTRATOR, AdminUserFactory_jnew_0())
    this%f_CUSTOMER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_CUSTOMER, UserFactory_jnew_0())
    this%f_SUBSCRIBERCUSTOMER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_SUBSCRIBERCUSTOMER, SubscriberUserFactory_jnew_0())
    this%f_WHOLESALECUSTOMER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_WHOLESALECUSTOMER, WholesaleUserFactory_jnew_0())
    this%f_STOREMANAGER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_STOREMANAGER, StoreAdminUserFactory_jnew_0())
    this%f_PRODUCTMANAGER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_PRODUCTMANAGER, ProductStoreAdminUserFactory_jnew_0())
    this%f_CUSTOMERMANAGER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_CUSTOMERMANAGER, CustomerStoreAdminUserFactory_jnew_0())
    this%f_PAYMENTMANAGER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_PAYMENTMANAGER, PaymentStoreAdminUserFactory_jnew_0())
    this%f_ORDERMANAGER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_ORDERMANAGER, OrderStoreAdminUserFactory_jnew_0())
    this%f_WEBMANAGER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_WEBMANAGER, WebStoreAdminUserFactory_jnew_0())
    this%f_REVIEWER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_REVIEWER, ReviewOrderStoreAdminUserFactory_jnew_0())
    this%f_SHIPPING => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_SHIPPING, ShipOrderStoreAdminUserFactory_jnew_0())
    this%f_ADJUSTER => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_ADJUSTER, AdjustOrderStoreAdminUserFactory_jnew_0())
    this%f_WORKFLOWEDITOR => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_WORKFLOWEDITOR, WorkflowEditorWebStoreAdminUserFactory_jnew_0())
    this%f_WIZARD => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_WIZARD, WizardWebStoreAdminUserFactory_jnew_0())
    this%f_VIEWEDITOR => UserRoleB_jnew_2(this%f_basicUserRoleFactory%f_VIEWEDITOR, ViewEditorWebStoreAdminUserFactory_jnew_0())
  end function

  recursive function UserRoleFactory_jm_getInstance_0() result(jresult)
    class(UserRoleFactory), pointer :: jresult
        jresult => UserRoleFactory_jstatic_instance()
        return
  end function
end module UserRoleFactory_m

