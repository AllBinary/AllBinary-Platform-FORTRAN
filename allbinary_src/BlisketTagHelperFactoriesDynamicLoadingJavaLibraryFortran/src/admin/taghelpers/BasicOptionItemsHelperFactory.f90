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
module BasicOptionItemsHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: BasicOptionItemsHelperFactory
  contains
    procedure :: jm_getInstance_2 => BasicOptionItemsHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: BasicOptionItemsHelperFactory_jcell_CLASSNAME
  logical, save :: BasicOptionItemsHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: BasicOptionItemsHelperFactory_jcell_FACTORYNAME
  logical, save :: BasicOptionItemsHelperFactory_jset_FACTORYNAME = .false.

contains

  function BasicOptionItemsHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicOptionItemsHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicOptionItemsHelperFactory)
      jresult => object
    end select
  end function

  function BasicOptionItemsHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemsHelperFactory_jset_CLASSNAME) then
      BasicOptionItemsHelperFactory_jset_CLASSNAME = .true.
      BasicOptionItemsHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.BasicOptionItemsHelper'
    end if
    jresult = BasicOptionItemsHelperFactory_jcell_CLASSNAME
  end function

  subroutine BasicOptionItemsHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemsHelperFactory_jset_CLASSNAME = .true.
    BasicOptionItemsHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function BasicOptionItemsHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemsHelperFactory_jset_FACTORYNAME) then
      BasicOptionItemsHelperFactory_jset_FACTORYNAME = .true.
      BasicOptionItemsHelperFactory_jcell_FACTORYNAME = 'BasicOptionItemsHelperFactory'
    end if
    jresult = BasicOptionItemsHelperFactory_jcell_FACTORYNAME
  end function

  subroutine BasicOptionItemsHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemsHelperFactory_jset_FACTORYNAME = .true.
    BasicOptionItemsHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function BasicOptionItemsHelperFactory_jnew_0() result(this)
    class(BasicOptionItemsHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicOptionItemsHelperFactory'
        continue
  end function

  recursive function BasicOptionItemsHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(BasicOptionItemsHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(BasicOptionItemsHelperFactory_jstatic_FACTORYNAME(), BasicOptionItemsHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module BasicOptionItemsHelperFactory_m

