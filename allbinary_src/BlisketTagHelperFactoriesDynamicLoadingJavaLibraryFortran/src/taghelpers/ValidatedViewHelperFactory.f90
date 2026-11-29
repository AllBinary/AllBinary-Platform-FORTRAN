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
module ValidatedViewHelperFactory_m
  use JR_m
  use HashMap_m
  use HelperFactory_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: ValidatedViewHelperFactory
  contains
    procedure :: jm_getInstance_2 => ValidatedViewHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: ValidatedViewHelperFactory_jcell_CLASSNAME
  logical, save :: ValidatedViewHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: ValidatedViewHelperFactory_jcell_FACTORYNAME
  logical, save :: ValidatedViewHelperFactory_jset_FACTORYNAME = .false.

contains

  function ValidatedViewHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ValidatedViewHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ValidatedViewHelperFactory)
      jresult => object
    end select
  end function

  function ValidatedViewHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ValidatedViewHelperFactory_jset_CLASSNAME) then
      ValidatedViewHelperFactory_jset_CLASSNAME = .true.
      ValidatedViewHelperFactory_jcell_CLASSNAME = 'taghelpers.ValidationViewHelper'
    end if
    jresult = ValidatedViewHelperFactory_jcell_CLASSNAME
  end function

  subroutine ValidatedViewHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ValidatedViewHelperFactory_jset_CLASSNAME = .true.
    ValidatedViewHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function ValidatedViewHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ValidatedViewHelperFactory_jset_FACTORYNAME) then
      ValidatedViewHelperFactory_jset_FACTORYNAME = .true.
      ValidatedViewHelperFactory_jcell_FACTORYNAME = 'taghelpers.ValidationViewHelperFactory'
    end if
    jresult = ValidatedViewHelperFactory_jcell_FACTORYNAME
  end function

  subroutine ValidatedViewHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ValidatedViewHelperFactory_jset_FACTORYNAME = .true.
    ValidatedViewHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function ValidatedViewHelperFactory_jnew_0() result(this)
    class(ValidatedViewHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'ValidatedViewHelperFactory'
        continue
  end function

  recursive function ValidatedViewHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(ValidatedViewHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(ValidatedViewHelperFactory_jstatic_FACTORYNAME(), ValidatedViewHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module ValidatedViewHelperFactory_m

