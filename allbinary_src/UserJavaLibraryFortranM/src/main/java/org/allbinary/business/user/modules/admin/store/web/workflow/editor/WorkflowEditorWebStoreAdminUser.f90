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
! package org.allbinary.business.user.modules.admin.store.web.workflow.editor
module WorkflowEditorWebStoreAdminUser_m
  use JR_m
  use HashMap_m
  use User_m
  use WeblisketSessionInterface_m
  implicit none

  type, extends(User) :: WorkflowEditorWebStoreAdminUser
  contains
    procedure :: jm_validateSession_1 => WorkflowEditorWebStoreAdminUser_jm_validateSession_1
    procedure :: jm_updateSession_1 => WorkflowEditorWebStoreAdminUser_jm_updateSession_1
  end type


contains

  function WorkflowEditorWebStoreAdminUser_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkflowEditorWebStoreAdminUser), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkflowEditorWebStoreAdminUser)
      jresult => object
    end select
  end function

  recursive function WorkflowEditorWebStoreAdminUser_jnew_0() result(this)
    class(WorkflowEditorWebStoreAdminUser), pointer :: this
    allocate(this)
    this%jclass = 'WorkflowEditorWebStoreAdminUser'
        continue ! super()
  end function

  recursive function WorkflowEditorWebStoreAdminUser_jnew_1(j_userHashMap) result(this)
    class(HashMap), target, optional :: j_userHashMap
    class(WorkflowEditorWebStoreAdminUser), pointer :: this
    allocate(this)
    this%jclass = 'WorkflowEditorWebStoreAdminUser'
        continue ! super()
  end function

  recursive subroutine WorkflowEditorWebStoreAdminUser_jm_validateSession_1(this, j_weblisketSession)
    class(WorkflowEditorWebStoreAdminUser), target :: this
    class(WeblisketSessionInterface), target, optional :: j_weblisketSession
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%User%jm_validateSession_1(j_weblisketSession)
        call this%jm_updateSession_1(j_weblisketSession)
  end subroutine

  recursive subroutine WorkflowEditorWebStoreAdminUser_jm_updateSession_1(this, j_weblisketSession)
    class(WorkflowEditorWebStoreAdminUser), target :: this
    class(WeblisketSessionInterface), target, optional :: j_weblisketSession
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_weblisketSession%jm_setStoreName_1(this%jm_getPermissions_0())
  end subroutine
end module WorkflowEditorWebStoreAdminUser_m

function WorkflowEditorWebStoreAdminUser_jnew_0_jext() result(this)
  use WorkflowEditorWebStoreAdminUser_m, only: JObject, WorkflowEditorWebStoreAdminUser_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => WorkflowEditorWebStoreAdminUser_jnew_0()
end function

