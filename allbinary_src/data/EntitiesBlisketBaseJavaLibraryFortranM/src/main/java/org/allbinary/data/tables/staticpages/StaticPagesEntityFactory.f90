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
! package org.allbinary.data.tables.staticpages
module StaticPagesEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use StaticPagesEntity_m
  implicit none

  type, extends(JObject) :: StaticPagesEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getStaticPagesEntityInstance_0 => StaticPagesEntityFactory_jm_getStaticPagesEntityInstance_0
  end type

  class(StaticPagesEntityFactory), pointer, save :: StaticPagesEntityFactory_jcell_instance => null()
  logical, save :: StaticPagesEntityFactory_jset_instance = .false.

contains

  function StaticPagesEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StaticPagesEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StaticPagesEntityFactory)
      jresult => object
    end select
  end function

  function StaticPagesEntityFactory_jstatic_instance() result(jresult)
    class(StaticPagesEntityFactory), pointer :: jresult
    if (.not. StaticPagesEntityFactory_jset_instance) then
      StaticPagesEntityFactory_jset_instance = .true.
      StaticPagesEntityFactory_jcell_instance => StaticPagesEntityFactory_jnew_0()
    end if
    jresult => StaticPagesEntityFactory_jcell_instance
  end function

  subroutine StaticPagesEntityFactory_jsetstatic_instance(jvalue)
    class(StaticPagesEntityFactory), target, optional :: jvalue
    StaticPagesEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      StaticPagesEntityFactory_jcell_instance => jvalue
    else
      StaticPagesEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function StaticPagesEntityFactory_jnew_0() result(this)
    class(StaticPagesEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'StaticPagesEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function StaticPagesEntityFactory_jm_getInstance_0() result(jresult)
    class(StaticPagesEntityFactory), pointer :: jresult
        jresult => StaticPagesEntityFactory_jstatic_instance()
        return
  end function

  recursive function StaticPagesEntityFactory_jm_getStaticPagesEntityInstance_0(this) result(jresult)
    class(StaticPagesEntityFactory), target :: this
    class(StaticPagesEntity), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => StaticPagesEntity_jnew_0()
            return
  end function
end module StaticPagesEntityFactory_m

