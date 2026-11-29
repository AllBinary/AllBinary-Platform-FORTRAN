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
! package taghelpers
module ViewHelperFactory_m
  use JR_m
  use HashMap_m
  use HelperFactory_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: ViewHelperFactory
  contains
    procedure :: jm_getInstance_2 => ViewHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: ViewHelperFactory_jcell_CLASSNAME
  logical, save :: ViewHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: ViewHelperFactory_jcell_FACTORYNAME
  logical, save :: ViewHelperFactory_jset_FACTORYNAME = .false.

contains

  function ViewHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ViewHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ViewHelperFactory)
      jresult => object
    end select
  end function

  function ViewHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ViewHelperFactory_jset_CLASSNAME) then
      ViewHelperFactory_jset_CLASSNAME = .true.
      ViewHelperFactory_jcell_CLASSNAME = 'taghelpers.ViewHelper'
    end if
    jresult = ViewHelperFactory_jcell_CLASSNAME
  end function

  subroutine ViewHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ViewHelperFactory_jset_CLASSNAME = .true.
    ViewHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function ViewHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ViewHelperFactory_jset_FACTORYNAME) then
      ViewHelperFactory_jset_FACTORYNAME = .true.
      ViewHelperFactory_jcell_FACTORYNAME = 'taghelpers.ViewHelperFactory'
    end if
    jresult = ViewHelperFactory_jcell_FACTORYNAME
  end function

  subroutine ViewHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ViewHelperFactory_jset_FACTORYNAME = .true.
    ViewHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function ViewHelperFactory_jnew_0() result(this)
    class(ViewHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'ViewHelperFactory'
        continue
  end function

  recursive function ViewHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(ViewHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(ViewHelperFactory_jstatic_FACTORYNAME(), ViewHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module ViewHelperFactory_m

