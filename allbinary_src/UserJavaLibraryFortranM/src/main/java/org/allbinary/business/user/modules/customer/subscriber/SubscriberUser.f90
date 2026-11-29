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
! package org.allbinary.business.user.modules.customer.subscriber
module SubscriberUser_m
  use JR_m
  use HashMap_m
  use User_m
  use Subscription_m
  use WeblisketSessionInterface_m
  use Boolean_m
  implicit none

  type, extends(User) :: SubscriberUser
    class(Subscription), pointer :: f_subscription => null()
  contains
    procedure :: jm_validateSession_1 => SubscriberUser_jm_validateSession_1
    procedure :: jm_updateSession_1 => SubscriberUser_jm_updateSession_1
    procedure :: jm_isSessionValid_0 => SubscriberUser_jm_isSessionValid_0
  end type


contains

  function SubscriberUser_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SubscriberUser), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SubscriberUser)
      jresult => object
    end select
  end function

  recursive function SubscriberUser_jnew_0() result(this)
    class(SubscriberUser), pointer :: this
    allocate(this)
    this%jclass = 'SubscriberUser'
    
        continue ! super()
        this%f_subscription => Subscription_jnew_0()
  end function

  recursive function SubscriberUser_jnew_1(j_userHashMap) result(this)
    class(HashMap), target, optional :: j_userHashMap
    class(SubscriberUser), pointer :: this
    allocate(this)
    this%jclass = 'SubscriberUser'
    
        continue ! super()
        this%f_subscription => Subscription_jnew_0()
  end function

  recursive subroutine SubscriberUser_jm_validateSession_1(this, j_weblisketSession)
    class(SubscriberUser), target :: this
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

  recursive subroutine SubscriberUser_jm_updateSession_1(this, j_weblisketSession)
    class(SubscriberUser), target :: this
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

  recursive function SubscriberUser_jm_isSessionValid_0(this) result(jresult)
    class(SubscriberUser), target :: this
    logical :: jresult
        jresult = this%f_subscription%jm_isSubscribed_0()
        return
  end function
end module SubscriberUser_m

function SubscriberUser_jnew_0_jext() result(this)
  use SubscriberUser_m, only: JObject, SubscriberUser_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => SubscriberUser_jnew_0()
end function

