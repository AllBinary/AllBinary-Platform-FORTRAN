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
module QuoteHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: QuoteHelperFactory
  contains
    procedure :: jm_getInstance_2 => QuoteHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: QuoteHelperFactory_jcell_CLASSNAME
  logical, save :: QuoteHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: QuoteHelperFactory_jcell_FACTORYNAME
  logical, save :: QuoteHelperFactory_jset_FACTORYNAME = .false.

contains

  function QuoteHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(QuoteHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (QuoteHelperFactory)
      jresult => object
    end select
  end function

  function QuoteHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. QuoteHelperFactory_jset_CLASSNAME) then
      QuoteHelperFactory_jset_CLASSNAME = .true.
      QuoteHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.QuoteHelper'
    end if
    jresult = QuoteHelperFactory_jcell_CLASSNAME
  end function

  subroutine QuoteHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    QuoteHelperFactory_jset_CLASSNAME = .true.
    QuoteHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function QuoteHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. QuoteHelperFactory_jset_FACTORYNAME) then
      QuoteHelperFactory_jset_FACTORYNAME = .true.
      QuoteHelperFactory_jcell_FACTORYNAME = 'QuoteHelperFactory'
    end if
    jresult = QuoteHelperFactory_jcell_FACTORYNAME
  end function

  subroutine QuoteHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    QuoteHelperFactory_jset_FACTORYNAME = .true.
    QuoteHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function QuoteHelperFactory_jnew_0() result(this)
    class(QuoteHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'QuoteHelperFactory'
        continue
  end function

  recursive function QuoteHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(QuoteHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(QuoteHelperFactory_jstatic_FACTORYNAME(), QuoteHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module QuoteHelperFactory_m

