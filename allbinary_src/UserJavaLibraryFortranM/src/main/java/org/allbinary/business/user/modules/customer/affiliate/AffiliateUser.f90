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
! package org.allbinary.business.user.modules.customer.affiliate
module AffiliateUser_m
  use JR_m
  use HashMap_m
  use AffiliateSales_m
  use User_m
  use WeblisketSessionInterface_m
  use Boolean_m
  implicit none

  type, extends(User) :: AffiliateUser
    class(AffiliateSales), pointer :: f_affiliateSales => null()
  contains
    procedure :: jm_validateSession_1 => AffiliateUser_jm_validateSession_1
    procedure :: jm_updateSession_1 => AffiliateUser_jm_updateSession_1
    procedure :: jm_isSessionValid_0 => AffiliateUser_jm_isSessionValid_0
  end type


contains

  function AffiliateUser_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AffiliateUser), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AffiliateUser)
      jresult => object
    end select
  end function

  recursive function AffiliateUser_jnew_0() result(this)
    class(AffiliateUser), pointer :: this
    allocate(this)
    this%jclass = 'AffiliateUser'
    
        continue ! super()
        this%f_affiliateSales => AffiliateSales_jnew_0()
  end function

  recursive function AffiliateUser_jnew_1(j_userHashMap) result(this)
    class(HashMap), target, optional :: j_userHashMap
    class(AffiliateUser), pointer :: this
    allocate(this)
    this%jclass = 'AffiliateUser'
    
        continue ! super()
        this%f_affiliateSales => AffiliateSales_jnew_0()
  end function

  recursive subroutine AffiliateUser_jm_validateSession_1(this, j_weblisketSession)
    class(AffiliateUser), target :: this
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

  recursive subroutine AffiliateUser_jm_updateSession_1(this, j_weblisketSession)
    class(AffiliateUser), target :: this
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

  recursive function AffiliateUser_jm_isSessionValid_0(this) result(jresult)
    class(AffiliateUser), target :: this
    logical :: jresult
        jresult = this%f_affiliateSales%jm_isValid_0()
        return
  end function
end module AffiliateUser_m

function AffiliateUser_jnew_0_jext() result(this)
  use AffiliateUser_m, only: JObject, AffiliateUser_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AffiliateUser_jnew_0()
end function

