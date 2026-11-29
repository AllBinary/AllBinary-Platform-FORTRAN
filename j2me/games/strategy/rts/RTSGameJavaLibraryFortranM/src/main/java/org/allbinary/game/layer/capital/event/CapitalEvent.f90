! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
!  
! By agreeing to this license you and any business entity you represent are 
! legally bound to the AllBinary Open License Version 1 legal agreement. 
!  
! You may obtain the AllBinary Open License Version 1 legal agreement from 
! AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
!  
! Created By: Travis Berthelot  
! Generated Code Do Not Modify
! package org.allbinary.game.layer.capital.event
module CapitalEvent_m
  use JR_m
  use StringMaker_m
  use AllBinaryEventObject_m
  implicit none

  type, extends(AllBinaryEventObject) :: CapitalEvent
    integer(4) :: f_value = 0
  contains
    procedure :: jm_toString_0 => CapitalEvent_jm_toString_0
    procedure :: jm_getValue_0 => CapitalEvent_jm_getValue_0
    procedure :: jm_setValue_1 => CapitalEvent_jm_setValue_1
  end type


contains

  function CapitalEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CapitalEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CapitalEvent)
      jresult => object
    end select
  end function

  recursive function CapitalEvent_jnew_1(j_anyType) result(this)
    class(JObject), target, optional :: j_anyType
    class(CapitalEvent), pointer :: this
    allocate(this)
    this%jclass = 'CapitalEvent'
    
        continue ! super()
  end function

  recursive function CapitalEvent_jm_toString_0(this) result(jresult)
    class(CapitalEvent), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('CapitalEvent: Value: \n'))
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getValue_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function CapitalEvent_jm_getValue_0(this) result(jresult)
    class(CapitalEvent), target :: this
    integer(4) :: jresult
        jresult = this%f_value
        return
  end function

  recursive subroutine CapitalEvent_jm_setValue_1(this, j_value)
    class(CapitalEvent), target :: this
    integer(4), value :: j_value
        this%f_value = j_value
  end subroutine
end module CapitalEvent_m

