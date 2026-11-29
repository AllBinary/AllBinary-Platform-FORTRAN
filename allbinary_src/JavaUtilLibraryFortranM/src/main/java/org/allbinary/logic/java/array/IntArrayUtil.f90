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
! package org.allbinary.logic.java.array
module IntArrayUtil_m
  use JR_m
  use StringMaker_m
  implicit none

  type, extends(JObject) :: IntArrayUtil
  end type


contains

  function IntArrayUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(IntArrayUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (IntArrayUtil)
      jresult => object
    end select
  end function

  recursive function IntArrayUtil_jnew_0() result(this)
    class(IntArrayUtil), pointer :: this
    allocate(this)
    this%jclass = 'IntArrayUtil'
        continue
  end function

  recursive function IntArrayUtil_jm_toString_1(j_array) result(jresult)
    integer(4) :: j_array(:)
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
        j_stringBuffer => StringMaker_jnew_0()
        j_index = 0
        do while ((j_index < size(j_array, 1)))
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_array((j_index) + 1))
            if ((j_index < size(j_array, 1))) then
                jdiscardRef => j_stringBuffer%jm_append_1(', ')
            end if
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function IntArrayUtil_jm_toString_1b(j_array) result(jresult)
    integer(4) :: j_array(:,:)
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_index2
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        j_index = 0
        do while ((j_index < size(j_array, 1)))
            jdiscardRef => j_stringBuffer%jm_append_1('{')
            j_index2 = 0
            do while ((j_index2 < size(j_array((j_index) + 1, :), 1)))
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_array((j_index) + 1, (j_index2) + 1))
                if ((j_index2 < (size(j_array((j_index) + 1, :), 1) - 1))) then
                    jdiscardRef => j_stringBuffer%jm_append_1(', ')
                end if
                j_index2 = j_index2 + 1
            end do
            jdiscardRef => j_stringBuffer%jm_append_1('}')
            if ((j_index < (size(j_array, 1) - 1))) then
                jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape(', \n'))
            end if
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function IntArrayUtil_jm_toString_1c(j_array) result(jresult)
    type(JIntArray2) :: j_array(:)
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_index3
    integer(4) :: j_index2
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        j_index = 0
        do while ((j_index < size(j_array, 1)))
            jdiscardRef => j_stringBuffer%jm_append_1('{')
            j_index2 = 0
            do while ((j_index2 < size(j_array((j_index) + 1)%v, 1)))
                jdiscardRef => j_stringBuffer%jm_append_1('{')
                j_index3 = 0
                do while ((j_index3 < size(j_array((j_index) + 1)%v((j_index2) + 1, :), 1)))
                    jdiscardRef => j_stringBuffer%jm_appendint_1(j_array((j_index) + 1)%v((j_index2) + 1, (j_index3) + 1))
                    if ((j_index3 < (size(j_array((j_index) + 1)%v((j_index2) + 1, :), 1) - 1))) then
                        jdiscardRef => j_stringBuffer%jm_append_1(', ')
                    end if
                    j_index3 = j_index3 + 1
                end do
                jdiscardRef => j_stringBuffer%jm_append_1('}')
                if ((j_index2 < (size(j_array((j_index) + 1)%v, 1) - 1))) then
                    jdiscardRef => j_stringBuffer%jm_append_1(', ')
                end if
                j_index2 = j_index2 + 1
            end do
            jdiscardRef => j_stringBuffer%jm_append_1('}')
            if ((j_index < (size(j_array, 1) - 1))) then
                jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape(', \n'))
            end if
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module IntArrayUtil_m

