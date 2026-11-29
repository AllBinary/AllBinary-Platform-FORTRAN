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
module MethodUtil_m
  use JR_m
  use StringMaker_m
  use ParamsUtil_m
  implicit none

  type, extends(JObject) :: MethodUtil
  end type


contains

  function MethodUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MethodUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MethodUtil)
      jresult => object
    end select
  end function

  recursive function MethodUtil_jnew_0() result(this)
    class(MethodUtil), pointer :: this
    allocate(this)
    this%jclass = 'MethodUtil'
        continue
  end function

  recursive function MethodUtil_jm_viewAll_2(j_myClass, j_lineBreak) result(jresult)
    character(len=*), intent(in) :: j_myClass
    character(len=*), intent(in) :: j_lineBreak
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    type(JRef), allocatable :: j_method(:)
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        j_method = j_myClass%jm_getMethods_0()
        jdiscardRef => j_stringBuffer%jm_append_1('Methods: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
        j_index = 0
        do while ((j_index < size(j_method, 1)))
            associate (jstaticref1 => Method_jcast(j_method((j_index) + 1)%v))
            jtemp1 => jstaticref1%jm_getReturnType_0()
            end associate
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%jm_getName_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' ')
            associate (jstaticref2 => Method_jcast(j_method((j_index) + 1)%v))
            jdiscardRef => j_stringBuffer%jm_append_1(jstaticref2%jm_getName_0())
            end associate
            jdiscardRef => j_stringBuffer%jm_append_1('(')
            associate (jstaticref3 => Method_jcast(j_method((j_index) + 1)%v))
            jdiscardString = ParamsUtil_jm_viewParams_1(jstaticref3%jm_getParameterTypes_0())
            end associate
            jdiscardRef => j_stringBuffer%jm_append_1(')')
            jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module MethodUtil_m

