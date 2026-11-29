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
module CustomItemsHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: CustomItemsHelperFactory
  contains
    procedure :: jm_getInstance_2 => CustomItemsHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: CustomItemsHelperFactory_jcell_CLASSNAME
  logical, save :: CustomItemsHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: CustomItemsHelperFactory_jcell_FACTORYNAME
  logical, save :: CustomItemsHelperFactory_jset_FACTORYNAME = .false.

contains

  function CustomItemsHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomItemsHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomItemsHelperFactory)
      jresult => object
    end select
  end function

  function CustomItemsHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CustomItemsHelperFactory_jset_CLASSNAME) then
      CustomItemsHelperFactory_jset_CLASSNAME = .true.
      CustomItemsHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.CustomItemsHelper'
    end if
    jresult = CustomItemsHelperFactory_jcell_CLASSNAME
  end function

  subroutine CustomItemsHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CustomItemsHelperFactory_jset_CLASSNAME = .true.
    CustomItemsHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function CustomItemsHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CustomItemsHelperFactory_jset_FACTORYNAME) then
      CustomItemsHelperFactory_jset_FACTORYNAME = .true.
      CustomItemsHelperFactory_jcell_FACTORYNAME = 'CustomItemselperFactory'
    end if
    jresult = CustomItemsHelperFactory_jcell_FACTORYNAME
  end function

  subroutine CustomItemsHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CustomItemsHelperFactory_jset_FACTORYNAME = .true.
    CustomItemsHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function CustomItemsHelperFactory_jnew_0() result(this)
    class(CustomItemsHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'CustomItemsHelperFactory'
        continue
  end function

  recursive function CustomItemsHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(CustomItemsHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(CustomItemsHelperFactory_jstatic_FACTORYNAME(), CustomItemsHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module CustomItemsHelperFactory_m

