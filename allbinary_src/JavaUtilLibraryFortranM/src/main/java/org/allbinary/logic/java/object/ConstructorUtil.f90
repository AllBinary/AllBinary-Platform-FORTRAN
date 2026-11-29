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
module ConstructorUtil_m
  use JR_m
  use StringMaker_m
  use CommonSeps_m
  implicit none

  type, extends(JObject) :: ConstructorUtil
  end type


contains

  function ConstructorUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ConstructorUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ConstructorUtil)
      jresult => object
    end select
  end function

  recursive function ConstructorUtil_jnew_0() result(this)
    class(ConstructorUtil), pointer :: this
    allocate(this)
    this%jclass = 'ConstructorUtil'
        continue
  end function

  recursive function ConstructorUtil_jm_viewAll_2(j_myClass, j_lineBreak) result(jresult)
    character(len=*), intent(in) :: j_myClass
    character(len=*), intent(in) :: j_lineBreak
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    type(JRef), allocatable :: j_constructor(:)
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
        j_constructor = j_myClass%jm_getConstructors_0()
        jdiscardRef => j_stringBuffer%jm_append_1('Constructors: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
        j_index = 0
        do while ((j_index < size(j_constructor, 1)))
            jdiscardRef => j_stringBuffer%jm_append_1(ConstructorUtil_jm_view_2(Constructor_jcast(j_constructor((j_index) + 1)%v), j_lineBreak))
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function ConstructorUtil_jm_view_2(j_constructor, j_lineBreak) result(jresult)
    class(Constructor), target, optional :: j_constructor
    character(len=*), intent(in) :: j_lineBreak
    character(len=:), allocatable :: jresult
    class(CommonSeps), pointer :: j_commonSeps
    class(StringMaker), pointer :: j_stringBuffer
    type(JRef), allocatable :: j_classes(:)
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (present(j_constructor)) then
            j_commonSeps => CommonSeps_jm_getInstance_0()
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(j_constructor%jm_getName_0())
            j_classes = j_constructor%jm_getParameterTypes_0()
            j_index = 0
            do while ((j_index < size(j_classes, 1)))
                jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_SPACE)
                associate (jstaticref1 => Class_jcast(j_classes((j_index) + 1)%v))
                jdiscardRef => j_stringBuffer%jm_append_1(jstaticref1%jm_getName_0())
                end associate
                jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_COLON)
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_index)
                j_index = j_index + 1
            end do
            jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
            jresult = j_stringBuffer%jm_toString_0()
            return
        else
            jresult = 'Constructor Null'
        return
        end if
  end function
end module ConstructorUtil_m

