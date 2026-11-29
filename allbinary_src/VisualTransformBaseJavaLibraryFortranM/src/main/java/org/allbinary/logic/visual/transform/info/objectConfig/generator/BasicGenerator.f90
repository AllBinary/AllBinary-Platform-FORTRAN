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
! package org.allbinary.logic.visual.transform.info.objectConfig.generator
module BasicGenerator_m
  use JR_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoObjectConfigGenerator_m
  implicit none

  type, extends(TransformInfoObjectConfigGenerator) :: BasicGenerator
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_process_1 => BasicGenerator_jm_process_1
  end type


contains

  function BasicGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGenerator)
      jresult => object
    end select
  end function

  recursive function BasicGenerator_jnew_0() result(this)
    class(BasicGenerator), pointer :: this
    allocate(this)
    this%jclass = 'BasicGenerator'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function BasicGenerator_jm_process_1(this, j_input) result(jresult)
    class(BasicGenerator), target :: this
    character(len=*), intent(in) :: j_input
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N68162 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68162%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3('Processing', this, this%f_commonStrings%f_PROCESS)
        end if
        end associate
        jresult = j_input
        return
  end function
end module BasicGenerator_m

function BasicGenerator_jnew_0_jext() result(this)
  use BasicGenerator_m, only: JObject, BasicGenerator_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasicGenerator_jnew_0()
end function

