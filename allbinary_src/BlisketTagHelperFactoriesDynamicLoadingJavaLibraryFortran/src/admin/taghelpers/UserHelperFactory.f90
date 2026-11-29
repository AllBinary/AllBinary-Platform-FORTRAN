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
module UserHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: UserHelperFactory
  contains
    procedure :: jm_getInstance_2 => UserHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: UserHelperFactory_jcell_CLASSNAME
  logical, save :: UserHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: UserHelperFactory_jcell_FACTORYNAME
  logical, save :: UserHelperFactory_jset_FACTORYNAME = .false.

contains

  function UserHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserHelperFactory)
      jresult => object
    end select
  end function

  function UserHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserHelperFactory_jset_CLASSNAME) then
      UserHelperFactory_jset_CLASSNAME = .true.
      UserHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.UserHelper'
    end if
    jresult = UserHelperFactory_jcell_CLASSNAME
  end function

  subroutine UserHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserHelperFactory_jset_CLASSNAME = .true.
    UserHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function UserHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserHelperFactory_jset_FACTORYNAME) then
      UserHelperFactory_jset_FACTORYNAME = .true.
      UserHelperFactory_jcell_FACTORYNAME = 'UserHelperFactory'
    end if
    jresult = UserHelperFactory_jcell_FACTORYNAME
  end function

  subroutine UserHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserHelperFactory_jset_FACTORYNAME = .true.
    UserHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function UserHelperFactory_jnew_0() result(this)
    class(UserHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'UserHelperFactory'
        continue
  end function

  recursive function UserHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(UserHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(UserHelperFactory_jstatic_FACTORYNAME(), UserHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module UserHelperFactory_m

