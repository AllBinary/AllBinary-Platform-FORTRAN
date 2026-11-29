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
module InitHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: InitHelperFactory
  contains
    procedure :: jm_getInstance_2 => InitHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: InitHelperFactory_jcell_CLASSNAME
  logical, save :: InitHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: InitHelperFactory_jcell_FACTORYNAME
  logical, save :: InitHelperFactory_jset_FACTORYNAME = .false.

contains

  function InitHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitHelperFactory)
      jresult => object
    end select
  end function

  function InitHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InitHelperFactory_jset_CLASSNAME) then
      InitHelperFactory_jset_CLASSNAME = .true.
      InitHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.InitHelper'
    end if
    jresult = InitHelperFactory_jcell_CLASSNAME
  end function

  subroutine InitHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InitHelperFactory_jset_CLASSNAME = .true.
    InitHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function InitHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InitHelperFactory_jset_FACTORYNAME) then
      InitHelperFactory_jset_FACTORYNAME = .true.
      InitHelperFactory_jcell_FACTORYNAME = 'InitHelperFactory'
    end if
    jresult = InitHelperFactory_jcell_FACTORYNAME
  end function

  subroutine InitHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InitHelperFactory_jset_FACTORYNAME = .true.
    InitHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function InitHelperFactory_jnew_0() result(this)
    class(InitHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'InitHelperFactory'
        continue
  end function

  recursive function InitHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(InitHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(InitHelperFactory_jstatic_FACTORYNAME(), InitHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module InitHelperFactory_m

