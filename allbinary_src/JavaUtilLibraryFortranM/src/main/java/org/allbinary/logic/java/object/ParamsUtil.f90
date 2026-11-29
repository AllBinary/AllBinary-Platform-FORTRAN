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
! package org.allbinary.logic.java.anyType
module ParamsUtil_m
  use JR_m
  use StringMaker_m
  implicit none

  type, extends(JObject) :: ParamsUtil
  end type


contains

  function ParamsUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ParamsUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ParamsUtil)
      jresult => object
    end select
  end function

  recursive function ParamsUtil_jnew_0() result(this)
    class(ParamsUtil), pointer :: this
    allocate(this)
    this%jclass = 'ParamsUtil'
        continue
  end function

  recursive function ParamsUtil_jm_viewParams_1(j_params) result(jresult)
    type(JRef) :: j_params(:)
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (.true.) then
            j_stringBuffer => StringMaker_jnew_0()
            j_index = 0
            do while ((j_index < size(j_params, 1)))
                jdiscardRef => j_stringBuffer%jm_append_1(' ')
                associate (jstaticref1 => Class_jcast(j_params((j_index) + 1)%v))
                jdiscardRef => j_stringBuffer%jm_append_1(jstaticref1%jm_getName_0())
                end associate
                j_index = j_index + 1
            end do
            jresult = j_stringBuffer%jm_toString_0()
            return
        else
            jresult = 'Params Null'
        return
        end if
  end function
end module ParamsUtil_m

