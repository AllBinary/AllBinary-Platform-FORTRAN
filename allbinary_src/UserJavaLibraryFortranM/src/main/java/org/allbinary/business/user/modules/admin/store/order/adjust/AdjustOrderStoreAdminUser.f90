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
! package org.allbinary.business.user.modules.admin.store.order.adjust
module AdjustOrderStoreAdminUser_m
  use JR_m
  use HashMap_m
  use User_m
  use WeblisketSessionInterface_m
  implicit none

  type, extends(User) :: AdjustOrderStoreAdminUser
  contains
    procedure :: jm_validateSession_1 => AdjustOrderStoreAdminUser_jm_validateSession_1
    procedure :: jm_updateSession_1 => AdjustOrderStoreAdminUser_jm_updateSession_1
  end type


contains

  function AdjustOrderStoreAdminUser_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdjustOrderStoreAdminUser), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdjustOrderStoreAdminUser)
      jresult => object
    end select
  end function

  recursive function AdjustOrderStoreAdminUser_jnew_0() result(this)
    class(AdjustOrderStoreAdminUser), pointer :: this
    allocate(this)
    this%jclass = 'AdjustOrderStoreAdminUser'
        continue ! super()
  end function

  recursive function AdjustOrderStoreAdminUser_jnew_1(j_userHashMap) result(this)
    class(HashMap), target, optional :: j_userHashMap
    class(AdjustOrderStoreAdminUser), pointer :: this
    allocate(this)
    this%jclass = 'AdjustOrderStoreAdminUser'
        continue ! super()
  end function

  recursive subroutine AdjustOrderStoreAdminUser_jm_validateSession_1(this, j_weblisketSession)
    class(AdjustOrderStoreAdminUser), target :: this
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

  recursive subroutine AdjustOrderStoreAdminUser_jm_updateSession_1(this, j_weblisketSession)
    class(AdjustOrderStoreAdminUser), target :: this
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
end module AdjustOrderStoreAdminUser_m

function AdjustOrderStoreAdminUser_jnew_0_jext() result(this)
  use AdjustOrderStoreAdminUser_m, only: JObject, AdjustOrderStoreAdminUser_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AdjustOrderStoreAdminUser_jnew_0()
end function

