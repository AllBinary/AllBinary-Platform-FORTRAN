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
! package org.allbinary.logic.java.anyType.clazz
module ClassUtil_m
  use JR_m
  use ConstructorUtil_m
  use InterfaceUtil_m
  use MethodUtil_m
  use StringMaker_m
  implicit none

  type, extends(JObject) :: ClassUtil
  end type


contains

  function ClassUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ClassUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ClassUtil)
      jresult => object
    end select
  end function

  recursive function ClassUtil_jnew_0() result(this)
    class(ClassUtil), pointer :: this
    allocate(this)
    this%jclass = 'ClassUtil'
        continue
  end function

  recursive function ClassUtil_jm_viewAll_2(j_anyType, j_lineBreak) result(jresult)
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_lineBreak
    character(len=:), allocatable :: jresult
        if (present(j_anyType)) then
            jresult = ClassUtil_jm_viewAll_2(JR_className(j_anyType), j_lineBreak)
            return
        else
            jresult = 'Object Null'
        return
        end if
  end function

  recursive function ClassUtil_jm_viewAll_2b(j_myClass, j_lineBreak) result(jresult)
    character(len=*), intent(in) :: j_myClass
    character(len=*), intent(in) :: j_lineBreak
    character(len=:), allocatable :: jresult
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
        if (present(j_myClass)) then
            j_stringBuffer => StringMaker_jnew_0()
            j_classes = j_myClass%jm_getClasses_0()
            jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
            jdiscardRef => j_stringBuffer%jm_append_1('Class: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_myClass)
            jdiscardRef => j_stringBuffer%jm_append_1(' uses ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(size(j_classes, 1))
            jdiscardRef => j_stringBuffer%jm_append_1(' other classes')
            jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
            jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
            jdiscardRef => j_stringBuffer%jm_append_1('Classes: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
            j_index = 0
            do while ((j_index < size(j_classes, 1)))
                jdiscardRef => j_stringBuffer%jm_append_1('Class: ')
                associate (jstaticref1 => Class_jcast(j_classes((j_index) + 1)%v))
                jdiscardRef => j_stringBuffer%jm_append_1(jstaticref1%jm_getName_0())
                end associate
                jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
                j_index = j_index + 1
            end do
            jdiscardRef => j_stringBuffer%jm_append_1(InterfaceUtil_jm_viewAll_2b(j_myClass, j_lineBreak))
            jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
            jdiscardRef => j_stringBuffer%jm_append_1(ConstructorUtil_jm_viewAll_2b(j_myClass, j_lineBreak))
            jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
            jdiscardRef => j_stringBuffer%jm_append_1(MethodUtil_jm_viewAll_2b(j_myClass, j_lineBreak))
            jresult = j_stringBuffer%jm_toString_0()
            return
        else
            jresult = 'Class Null'
        return
        end if
  end function
end module ClassUtil_m

