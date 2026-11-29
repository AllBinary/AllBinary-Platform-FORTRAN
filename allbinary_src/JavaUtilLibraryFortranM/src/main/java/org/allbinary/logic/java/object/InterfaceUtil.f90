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
module InterfaceUtil_m
  use JR_m
  use StringMaker_m
  use CommonSeps_m
  use Class_m
  use String_m
  implicit none

  type, extends(JObject) :: InterfaceUtil
  end type


contains

  function InterfaceUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InterfaceUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InterfaceUtil)
      jresult => object
    end select
  end function

  recursive function InterfaceUtil_jnew_0() result(this)
    class(InterfaceUtil), pointer :: this
    allocate(this)
    this%jclass = 'InterfaceUtil'
        continue
  end function

  recursive function InterfaceUtil_jm_viewAll_2(j_myClass, j_lineBreak) result(jresult)
    character(len=*), intent(in) :: j_myClass
    character(len=*), intent(in) :: j_lineBreak
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    type(JRef), allocatable :: j_interfaces(:)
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
        j_interfaces = j_myClass%jm_getInterfaces_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
        jdiscardRef => j_stringBuffer%jm_append_1('Interfaces: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
        j_index = 0
        do while ((j_index < size(j_interfaces, 1)))
            jdiscardRef => j_stringBuffer%jm_append_1('Interface: ')
            associate (jstaticref1 => Class_jcast(j_interfaces((j_index) + 1)%v))
            jdiscardRef => j_stringBuffer%jm_append_1(jstaticref1%jm_getName_0())
            end associate
            jdiscardRef => j_stringBuffer%jm_append_1(j_lineBreak)
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function InterfaceUtil_jm_getClass_2(j_interfaceName, j_interfaces) result(jresult)
    character(len=*), intent(in) :: j_interfaceName
    type(JRef) :: j_interfaces(:)
    character(len=:), allocatable :: jresult
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    logical :: jsc_N67187
        jsc_N67187 = (.true. .and. .true.)
        if (jsc_N67187) then
            jsc_N67187 = (size(j_interfaces, 1) > 0)
        end if
        if (jsc_N67187) then
            j_index = 0
            do while ((j_index < size(j_interfaces, 1)))
                associate (jstaticref2 => Class_jcast(j_interfaces((j_index) + 1)%v))
                jtemp1 => jstaticref2%jm_getName_0()
                end associate
                if ((jtemp1%jm_indexOf_1(j_interfaceName) >= 0)) then
                    jresult = Class_jcast(j_interfaces((j_index) + 1)%v)
                    return
                end if
                j_index = j_index + 1
            end do
        end if
        jresult = null()
        return
  end function

  recursive function InterfaceUtil_jm_isImplemented_2(j_clazz, j_anyType) result(jresult)
    character(len=*), intent(in) :: j_clazz
    class(JObject), target, optional :: j_anyType
    logical :: jresult
    type(JRef), allocatable :: j_classes(:)
    integer(4) :: j_index
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
        jtemp2 = JR_className(j_anyType)
        j_classes = jtemp2%jm_getInterfaces_0()
        j_index = 0
        do while ((j_index < size(j_classes, 1)))
            jtemp3 = j_clazz
            associate (jstaticref3 => Class_jcast(j_classes((j_index) + 1)%v))
            if ((JR_compareTo(jtemp3, jstaticref3%jm_getName_0()) == 0)) then
                jresult = .true.
            return
            end if
            end associate
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function

  recursive function InterfaceUtil_jm_isImplemented_2b(j_className, j_anyType) result(jresult)
    character(len=*), intent(in) :: j_className
    class(JObject), target, optional :: j_anyType
    logical :: jresult
    type(JRef), allocatable :: j_classes(:)
    integer(4) :: j_index
    character(len=:), allocatable :: jtemp4
    class(JObject), pointer :: jtemp5
        jtemp4 = JR_className(j_anyType)
        j_classes = jtemp4%jm_getInterfaces_0()
        j_index = 0
        do while ((j_index < size(j_classes, 1)))
            associate (jstaticref4 => Class_jcast(j_classes((j_index) + 1)%v))
            jtemp5 => jstaticref4%jm_getName_0()
            end associate
            if ((jtemp5%jm_indexOf_1(j_className) == 0)) then
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function

  recursive function InterfaceUtil_jm_isImplementedView_2(j_clazz, j_anyType) result(jresult)
    character(len=*), intent(in) :: j_clazz
    class(JObject), target, optional :: j_anyType
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    type(JRef), allocatable :: j_classes(:)
    integer(4) :: j_index
    character(len=:), allocatable :: jtemp6
    class(CommonSeps), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp6 = JR_className(j_anyType)
        j_classes = jtemp6%jm_getInterfaces_0()
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('isImplementedView: \n'))
        j_index = 0
        do while ((j_index < size(j_classes, 1)))
            jdiscardRef => j_stringBuffer%jm_append_1(j_clazz)
            jdiscardRef => j_stringBuffer%jm_append_1(' should be = ')
            associate (jstaticref5 => Class_jcast(j_classes((j_index) + 1)%v))
            jdiscardRef => j_stringBuffer%jm_append_1(jstaticref5%jm_getName_0())
            end associate
            associate (jstaticref6 => Class_jcast(j_classes((j_index) + 1)%v))
            jdiscardRef => j_stringBuffer%jm_append_1(jstaticref6%jm_getName_0())
            end associate
            jtemp7 => CommonSeps_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp7%f_NEW_LINE)
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module InterfaceUtil_m

