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
! package org.allbinary.data.tables.advertisement.sales
module AffiliateSalesEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AffiliateSalesEntity_m
  use AffiliateSalesEntityInterface_m
  implicit none

  type, extends(JObject) :: AffiliateSalesEntityFactory
  end type

  character(len=:), allocatable, save :: AffiliateSalesEntityFactory_jcell_CLASSNAME
  logical, save :: AffiliateSalesEntityFactory_jset_CLASSNAME = .false.

contains

  function AffiliateSalesEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AffiliateSalesEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AffiliateSalesEntityFactory)
      jresult => object
    end select
  end function

  function AffiliateSalesEntityFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AffiliateSalesEntityFactory_jset_CLASSNAME) then
      AffiliateSalesEntityFactory_jset_CLASSNAME = .true.
      AffiliateSalesEntityFactory_jcell_CLASSNAME = 'org.allbinary.data.tables.AffiliatesSalesEntity'
    end if
    jresult = AffiliateSalesEntityFactory_jcell_CLASSNAME
  end function

  subroutine AffiliateSalesEntityFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AffiliateSalesEntityFactory_jset_CLASSNAME = .true.
    AffiliateSalesEntityFactory_jcell_CLASSNAME = jvalue
  end subroutine

  recursive function AffiliateSalesEntityFactory_jnew_0() result(this)
    class(AffiliateSalesEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'AffiliateSalesEntityFactory'
        continue
  end function

  recursive function AffiliateSalesEntityFactory_jm_getInstance_0() result(jresult)
    class(AffiliateSalesEntityInterface), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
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
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            jresult => AffiliateSalesEntityInterface_jcast(AffiliateSalesEntity_jnew_0())
            return
  end function
end module AffiliateSalesEntityFactory_m

