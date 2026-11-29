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
! package org.allbinary.logic.system.loader
module NativeLibraryHelperWrapper_m
  use JR_m
  use CommonStrings_m
  use System_m
  use ClassLoader_m
  use NativeLibraryClassLoader_m
  use String_m
  use Class_m
  implicit none

  type, extends(JObject) :: NativeLibraryHelperWrapper
    character(len=:), allocatable :: f_libraryName
    class(ClassLoader), pointer :: f_loader => null()
    class(JObject), pointer :: f_anyType => null()
  contains
    procedure :: jm_load_0 => NativeLibraryHelperWrapper_jm_load_0
    procedure :: jm_unload_0 => NativeLibraryHelperWrapper_jm_unload_0
    procedure :: jm_toString_0 => NativeLibraryHelperWrapper_jm_toString_0
    procedure :: jm_getLibraryName_0 => NativeLibraryHelperWrapper_jm_getLibraryName_0
    procedure :: jm_setLibraryName_1 => NativeLibraryHelperWrapper_jm_setLibraryName_1
  end type


contains

  function NativeLibraryHelperWrapper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NativeLibraryHelperWrapper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NativeLibraryHelperWrapper)
      jresult => object
    end select
  end function

  recursive function NativeLibraryHelperWrapper_jnew_1(j_libraryName) result(this)
    character(len=*), intent(in) :: j_libraryName
    class(NativeLibraryHelperWrapper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'NativeLibraryHelperWrapper'
    this%f_libraryName = ''
    
    
    
        call this%jm_setLibraryName_1(j_libraryName)
  end function

  recursive subroutine NativeLibraryHelperWrapper_jm_load_0(this)
    class(NativeLibraryHelperWrapper), target :: this
    type(JRef), allocatable :: j_params(:)
    type(JRef), allocatable :: j_classes(:)
    character(len=:), allocatable :: j_myClass
    class(Constructor), pointer :: j_constructor
    class(CommonStrings), pointer :: j_commonStrings
    class(Method), pointer :: j_method
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_params = JR_newRefArray(1)
        j_params((0) + 1)%v => this%jm_getLibraryName_0()
        j_classes = JR_newStringArray(1)
        jtemp1 = this%jm_getLibraryName_0()
        j_classes((0) + 1)%v => JR_className(jtemp1)
        jtemp2 = JR_className(this)
        this%f_loader => NativeLibraryClassLoader_jnew_1(jtemp2%jm_getClassLoader_0())
        j_myClass = this%f_loader%jm_loadClass_1('dynamic.NativeLibraryHelper')
        j_constructor => j_myClass%jm_getConstructor_1(j_classes)
        this%f_anyType => j_constructor%jm_newInstance_1(j_params)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        jtemp3 = JR_className(this%f_anyType)
        j_method => jtemp3%jm_getMethod_2(j_commonStrings%f_LOAD, null())
        call j_method%jm_invoke_2(this%f_anyType, null())
  end subroutine

  recursive subroutine NativeLibraryHelperWrapper_jm_unload_0(this)
    class(NativeLibraryHelperWrapper), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_anyType => null()
        this%f_loader => null()
        call System_jm_gc_0()
        call System_jm_gc_0()
  end subroutine

  recursive function NativeLibraryHelperWrapper_jm_toString_0(this) result(jresult)
    class(NativeLibraryHelperWrapper), target :: this
    character(len=:), allocatable :: jresult
        jresult = ('Library: ' // JR_toString(this%jm_getLibraryName_0()))
        return
  end function

  recursive function NativeLibraryHelperWrapper_jm_getLibraryName_0(this) result(jresult)
    class(NativeLibraryHelperWrapper), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_libraryName
        return
  end function

  recursive subroutine NativeLibraryHelperWrapper_jm_setLibraryName_1(this, j_libraryName)
    class(NativeLibraryHelperWrapper), target :: this
    character(len=*), intent(in) :: j_libraryName
        this%f_libraryName = j_libraryName
  end subroutine
end module NativeLibraryHelperWrapper_m

