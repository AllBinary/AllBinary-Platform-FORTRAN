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
module SpecialItemsHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: SpecialItemsHelperFactory
  contains
    procedure :: jm_getInstance_2 => SpecialItemsHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: SpecialItemsHelperFactory_jcell_CLASSNAME
  logical, save :: SpecialItemsHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: SpecialItemsHelperFactory_jcell_FACTORYNAME
  logical, save :: SpecialItemsHelperFactory_jset_FACTORYNAME = .false.

contains

  function SpecialItemsHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpecialItemsHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpecialItemsHelperFactory)
      jresult => object
    end select
  end function

  function SpecialItemsHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SpecialItemsHelperFactory_jset_CLASSNAME) then
      SpecialItemsHelperFactory_jset_CLASSNAME = .true.
      SpecialItemsHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.SpecialItemsHelper'
    end if
    jresult = SpecialItemsHelperFactory_jcell_CLASSNAME
  end function

  subroutine SpecialItemsHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    SpecialItemsHelperFactory_jset_CLASSNAME = .true.
    SpecialItemsHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function SpecialItemsHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SpecialItemsHelperFactory_jset_FACTORYNAME) then
      SpecialItemsHelperFactory_jset_FACTORYNAME = .true.
      SpecialItemsHelperFactory_jcell_FACTORYNAME = 'SpecialItemsHelperFactory'
    end if
    jresult = SpecialItemsHelperFactory_jcell_FACTORYNAME
  end function

  subroutine SpecialItemsHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    SpecialItemsHelperFactory_jset_FACTORYNAME = .true.
    SpecialItemsHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function SpecialItemsHelperFactory_jnew_0() result(this)
    class(SpecialItemsHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'SpecialItemsHelperFactory'
        continue
  end function

  recursive function SpecialItemsHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(SpecialItemsHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(SpecialItemsHelperFactory_jstatic_FACTORYNAME(), SpecialItemsHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module SpecialItemsHelperFactory_m

