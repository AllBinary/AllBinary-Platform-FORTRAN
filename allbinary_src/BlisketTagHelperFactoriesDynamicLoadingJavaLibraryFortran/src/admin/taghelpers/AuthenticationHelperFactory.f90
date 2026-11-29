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
module AuthenticationHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: AuthenticationHelperFactory
  contains
    procedure :: jm_getInstance_2 => AuthenticationHelperFactory_jm_getInstance_2
    procedure :: jm_getInstance_2b => AuthenticationHelperFactory_jm_getInstance_2b
  end type

  character(len=:), allocatable, save :: AuthenticationHelperFactory_jcell_CLASSNAME
  logical, save :: AuthenticationHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: AuthenticationHelperFactory_jcell_FACTORYNAME
  logical, save :: AuthenticationHelperFactory_jset_FACTORYNAME = .false.

contains

  function AuthenticationHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AuthenticationHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AuthenticationHelperFactory)
      jresult => object
    end select
  end function

  function AuthenticationHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthenticationHelperFactory_jset_CLASSNAME) then
      AuthenticationHelperFactory_jset_CLASSNAME = .true.
      AuthenticationHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.AuthenticationHelper'
    end if
    jresult = AuthenticationHelperFactory_jcell_CLASSNAME
  end function

  subroutine AuthenticationHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthenticationHelperFactory_jset_CLASSNAME = .true.
    AuthenticationHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function AuthenticationHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthenticationHelperFactory_jset_FACTORYNAME) then
      AuthenticationHelperFactory_jset_FACTORYNAME = .true.
      AuthenticationHelperFactory_jcell_FACTORYNAME = 'AuthenticationHelperFactory'
    end if
    jresult = AuthenticationHelperFactory_jcell_FACTORYNAME
  end function

  subroutine AuthenticationHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthenticationHelperFactory_jset_FACTORYNAME = .true.
    AuthenticationHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function AuthenticationHelperFactory_jnew_0() result(this)
    class(AuthenticationHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'AuthenticationHelperFactory'
        continue
  end function

  recursive function AuthenticationHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(AuthenticationHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(AuthenticationHelperFactory_jstatic_FACTORYNAME(), AuthenticationHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function

  recursive function AuthenticationHelperFactory_jm_getInstance_2b(this, j_hashMap, j_pageContext) result(jresult)
    class(AuthenticationHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(HttpServletRequest), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(AuthenticationHelperFactory_jstatic_FACTORYNAME(), AuthenticationHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module AuthenticationHelperFactory_m

