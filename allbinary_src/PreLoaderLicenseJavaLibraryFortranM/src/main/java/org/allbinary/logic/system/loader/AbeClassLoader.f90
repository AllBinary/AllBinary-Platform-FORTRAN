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
module AbeClassLoader_m
  use JR_m
  use FileInputStream_m
  use IOException_m
  use Map_m
  use StdUtil_m
  use LogBuffer_m
  use LogFactory_m
  use LogUtil_m
  use StreamUtil_m
  use AbPathData_m
  use StringUtil_m
  use AbCryptUtil_m
  use URLGLOBALS_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ClassLoader_m
  use NoClassDefFoundError_m
  implicit none

  type, extends(ClassLoader) :: AbeClassLoader
    class(LogUtil), pointer :: f_logUtil => null()
    class(AbCryptUtil), pointer :: f_abCryptUtil => null()
    character(len=:), allocatable :: f_LOAD_CLASS
    character(len=:), allocatable :: f_ENCRYPTED_EXTENSION
    character(len=:), allocatable :: f_key
  contains
    procedure :: jm_findLoadedClass1_1 => AbeClassLoader_jm_findLoadedClass1_1
    procedure :: jm_loadClass_1 => AbeClassLoader_jm_loadClass_1
    procedure :: jm_loadClass_2 => AbeClassLoader_jm_loadClass_2
    procedure :: jm_loadClassBytesFromFile_1 => AbeClassLoader_jm_loadClassBytesFromFile_1
    procedure :: jm_oldLoadClass_2 => AbeClassLoader_jm_oldLoadClass_2
  end type

  class(JObject), pointer, save :: AbeClassLoader_jcell_classes => null()
  logical, save :: AbeClassLoader_jset_classes = .false.
  character(len=:), allocatable, save :: AbeClassLoader_jcell_PATH
  logical, save :: AbeClassLoader_jset_PATH = .false.

contains

  function AbeClassLoader_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbeClassLoader), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbeClassLoader)
      jresult => object
    end select
  end function

  function AbeClassLoader_jstatic_classes() result(jresult)
    class(JObject), pointer :: jresult
    class(StdUtil), pointer :: jtemp1
    if (.not. AbeClassLoader_jset_classes) then
      AbeClassLoader_jset_classes = .true.
      jtemp1 => StdUtil_jm_getInstance_0()
    AbeClassLoader_jcell_classes => jtemp1%jm_createHashMap_0()
    end if
    jresult => AbeClassLoader_jcell_classes
  end function

  subroutine AbeClassLoader_jsetstatic_classes(jvalue)
    class(JObject), target, optional :: jvalue
    AbeClassLoader_jset_classes = .true.
    if (present(jvalue)) then
      AbeClassLoader_jcell_classes => jvalue
    else
      AbeClassLoader_jcell_classes => null()
    end if
  end subroutine

  function AbeClassLoader_jstatic_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AbeClassLoader_jset_PATH) then
      AbeClassLoader_jset_PATH = .true.
    end if
    jresult = AbeClassLoader_jcell_PATH
  end function

  subroutine AbeClassLoader_jsetstatic_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    AbeClassLoader_jset_PATH = .true.
    AbeClassLoader_jcell_PATH = jvalue
  end subroutine

  recursive function AbeClassLoader_jnew_2(j_parent, j_key) result(this)
    class(ClassLoader), target, optional :: j_parent
    character(len=*), intent(in) :: j_key
    class(AbeClassLoader), pointer :: this
    class(AbPathData), pointer :: jtemp2
    allocate(this)
    this%jclass = 'AbeClassLoader'
    this%f_LOAD_CLASS = ''
    this%f_ENCRYPTED_EXTENSION = ''
    this%f_key = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abCryptUtil => AbCryptUtil_jm_getInstance_0()
    this%f_LOAD_CLASS = 'loadClass'
    jtemp2 => AbPathData_jm_getInstance_0()
    this%f_ENCRYPTED_EXTENSION = (jtemp2%f_EXTENSION_SEP // 'abc')
    
        continue ! super()
        this%f_key = j_key
        call AbeClassLoader_jsetstatic_PATH((URLGLOBALS_jm_getWebappPath_0() // 'WEB-INF/classes/'))
  end function

  recursive function AbeClassLoader_jm_findLoadedClass1_1(this, j_name) result(jresult)
    class(AbeClassLoader), target :: this
    character(len=*), intent(in) :: j_name
    character(len=:), allocatable :: jresult
        associate (jstaticref1 => AbeClassLoader_jstatic_classes())
        jresult = Class_jcast(jstaticref1%jm_get_1(j_name))
        end associate
        return
  end function

  recursive function AbeClassLoader_jm_loadClass_1(this, j_name) result(jresult)
    class(AbeClassLoader), target :: this
    character(len=*), intent(in) :: j_name
    character(len=:), allocatable :: jresult
        jresult = this%jm_loadClass_2(j_name, .false.)
        return
  end function

  recursive function AbeClassLoader_jm_loadClass_2(this, j_name, j_resolve) result(jresult)
    class(AbeClassLoader), target :: this
    character(len=*), intent(in) :: j_name
    logical, value :: j_resolve
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_loadedWith
    class(LogBuffer), pointer :: j_logBuffer
    character(len=:), allocatable :: j_myClass
    character(len=:), allocatable :: j_normalClass
    integer(4), allocatable :: j_classBytes(:)
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_loadedWith = 'findLoadedClass1'
        j_logBuffer => LogBuffer_jnew_0()
        continue ! try
            j_myClass = this%jm_findLoadedClass1_1(j_name)
            if ((.not. associated(j_myClass))) then
                continue ! try
                    j_loadedWith = 'super.loadClass'
                    j_normalClass = this%ClassLoader%jm_loadClass_2(j_name, j_resolve)
                    if (associated(j_normalClass)) then
                        jresult = j_normalClass
                        return
                    end if
                j_classBytes = this%jm_loadClassBytesFromFile_1(j_name)
                if ((.not. allocated(j_classBytes))) then
                    error stop JR_toString(JR_newJObject('ClassNotFoundException'))
                end if
                j_myClass = this%jm_defineClass_4(j_name, j_classBytes, 0, size(j_classBytes, 1))
                if ((.not. associated(j_myClass))) then
                    error stop JR_toString(JR_newJObject('ClassNotFoundException'))
                end if
                associate (jstaticref2 => AbeClassLoader_jstatic_classes())
                jdiscardRef => jstaticref2%jm_put_2(j_name, j_myClass)
                end associate
            else
                call j_logBuffer%jm_add_1(LogFactory_jm_getInstanceF_3(((('Already Loaded: ' // j_name) // JR_unescape('\nwith: ')) // j_loadedWith), this, this%f_LOAD_CLASS))
            end if
            call this%jm_resolveClass_1(j_myClass)
            jresult = j_myClass
            return
  end function

  recursive function AbeClassLoader_jm_loadClassBytesFromFile_1(this, j_name) result(jresult)
    class(AbeClassLoader), target :: this
    character(len=*), intent(in) :: j_name
    integer(4), allocatable :: jresult(:)
    class(FileInputStream), pointer :: j_in
    character(len=:), allocatable :: j_cname
    integer(4), allocatable :: j_decrypted(:)
    character(len=:), allocatable :: j_loadedWith
    class(StringUtil), pointer :: jtemp4
    class(AbPathData), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(StreamUtil), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_in => null()
        jtemp4 => StringUtil_jm_getInstance_0()
        j_cname = jtemp4%f_EMPTY_STRING
        continue ! try
            jtemp5 => AbPathData_jm_getInstance_0()
            j_cname = ((AbeClassLoader_jstatic_PATH() // JR_replace(j_name, iachar('.'), jtemp5%f_SEPARATORCHAR)) // this%f_ENCRYPTED_EXTENSION)
            j_in => FileInputStream_jnew_1(j_cname)
            j_decrypted = this%f_abCryptUtil%jm_decrypt_2(j_in, this%f_key)
            jresult = j_decrypted
            return
        jresult = null()
        return
  end function

  recursive function AbeClassLoader_jm_oldLoadClass_2(this, j_name, j_resolve) result(jresult)
    class(AbeClassLoader), target :: this
    character(len=*), intent(in) :: j_name
    logical, value :: j_resolve
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_loadedWith
    character(len=:), allocatable :: j_myClass
    character(len=:), allocatable :: j_normalClass
    integer(4), allocatable :: j_classBytes(:)
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_loadedWith = 'findLoadedClass1'
        continue ! try
            j_myClass = this%jm_findLoadedClass1_1(j_name)
            if ((.not. associated(j_myClass))) then
                continue ! try
                    j_loadedWith = 'super.loadClass'
                    j_normalClass = this%ClassLoader%jm_loadClass_2(j_name, j_resolve)
                    if (associated(j_normalClass)) then
                        jresult = j_normalClass
                        return
                    end if
                j_loadedWith = 'loadClassBytes'
                j_classBytes = this%jm_loadClassBytesFromFile_1(j_name)
                if ((.not. allocated(j_classBytes))) then
                    error stop JR_toString(JR_newJObject('ClassNotFoundException'))
                end if
                j_myClass = this%jm_defineClass_4(j_name, j_classBytes, 0, size(j_classBytes, 1))
                if ((.not. associated(j_myClass))) then
                    error stop JR_toString(JR_newJObject('ClassNotFoundException'))
                end if
                associate (jstaticref3 => AbeClassLoader_jstatic_classes())
                jdiscardRef => jstaticref3%jm_put_2(j_name, j_myClass)
                end associate
            else
                associate (jstatic_N73706 => LogConfigTypes_jstatic_LOGGING())
                jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73706%jm_contains_1(jtemp10%f_LOADER)) then
                    call this%f_logUtil%jm_putF_3(((('Already Loaded: ' // j_name) // ' with: ') // j_loadedWith), this, this%f_LOAD_CLASS)
                end if
                end associate
            end if
            call this%jm_resolveClass_1(j_myClass)
            jresult = j_myClass
            return
  end function
end module AbeClassLoader_m

