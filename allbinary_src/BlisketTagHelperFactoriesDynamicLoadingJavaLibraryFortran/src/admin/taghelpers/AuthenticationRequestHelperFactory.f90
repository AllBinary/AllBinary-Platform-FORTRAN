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
! package admin.taghelpers
module AuthenticationRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: AuthenticationRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => AuthenticationRequestHelperFactory_jm_getInstance_2
    procedure :: jm_getInstance_2b => AuthenticationRequestHelperFactory_jm_getInstance_2b
  end type

  character(len=:), allocatable, save :: AuthenticationRequestHelperFactory_jcell_CLASSNAME
  logical, save :: AuthenticationRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: AuthenticationRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: AuthenticationRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function AuthenticationRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AuthenticationRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AuthenticationRequestHelperFactory)
      jresult => object
    end select
  end function

  function AuthenticationRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthenticationRequestHelperFactory_jset_CLASSNAME) then
      AuthenticationRequestHelperFactory_jset_CLASSNAME = .true.
      AuthenticationRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.AuthenticationRequestHelper'
    end if
    jresult = AuthenticationRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine AuthenticationRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthenticationRequestHelperFactory_jset_CLASSNAME = .true.
    AuthenticationRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function AuthenticationRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthenticationRequestHelperFactory_jset_FACTORYNAME) then
      AuthenticationRequestHelperFactory_jset_FACTORYNAME = .true.
      AuthenticationRequestHelperFactory_jcell_FACTORYNAME = 'AuthenticationRequestHelperFactory'
    end if
    jresult = AuthenticationRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine AuthenticationRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthenticationRequestHelperFactory_jset_FACTORYNAME = .true.
    AuthenticationRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function AuthenticationRequestHelperFactory_jnew_0() result(this)
    class(AuthenticationRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'AuthenticationRequestHelperFactory'
        continue
  end function

  recursive function AuthenticationRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(AuthenticationRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(AuthenticationRequestHelperFactory_jstatic_FACTORYNAME(), AuthenticationRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function

  recursive function AuthenticationRequestHelperFactory_jm_getInstance_2b(this, j_hashMap, j_pageContext) result(jresult)
    class(AuthenticationRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(HttpServletRequest), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(AuthenticationRequestHelperFactory_jstatic_FACTORYNAME(), AuthenticationRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module AuthenticationRequestHelperFactory_m

