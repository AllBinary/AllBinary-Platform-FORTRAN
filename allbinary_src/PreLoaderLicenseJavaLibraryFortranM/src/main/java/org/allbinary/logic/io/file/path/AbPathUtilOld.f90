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
! package org.allbinary.logic.io.file.path
module AbPathUtilOld_m
  use JR_m
  use LogUtil_m
  use FilePathData_m
  use AbFilePath_m
  use AbPath_m
  use AbPathData_m
  use StringUtil_m
  use StringValidationUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: AbPathUtilOld
    class(LogUtil), pointer :: f_logUtil => null()
    class(AbPathData), pointer :: f_abPathData => null()
    class(FilePathData), pointer :: f_filePathData => null()
  contains
    procedure :: jm_getExtension_1 => AbPathUtilOld_jm_getExtension_1
    procedure :: jm_getExtension_1b => AbPathUtilOld_jm_getExtension_1b
    procedure :: jm_getExtension_1c => AbPathUtilOld_jm_getExtension_1c
    procedure :: jm_getWithoutExtension_1 => AbPathUtilOld_jm_getWithoutExtension_1
    procedure :: jm_getWithoutExtension_1b => AbPathUtilOld_jm_getWithoutExtension_1b
    procedure :: jm_getWithoutExtension_1c => AbPathUtilOld_jm_getWithoutExtension_1c
    procedure :: jm_isValid_1 => AbPathUtilOld_jm_isValid_1
    procedure :: jm_isValidStart_1 => AbPathUtilOld_jm_isValidStart_1
    procedure :: jm_isValidEnd_1 => AbPathUtilOld_jm_isValidEnd_1
    procedure :: jm_adjustStart_1 => AbPathUtilOld_jm_adjustStart_1
    procedure :: jm_adjustEnd_1 => AbPathUtilOld_jm_adjustEnd_1
    procedure :: jm_adjust_1 => AbPathUtilOld_jm_adjust_1
    procedure :: jm_getNameFromPath_1 => AbPathUtilOld_jm_getNameFromPath_1
    procedure :: jm_removeNameFromPath_1 => AbPathUtilOld_jm_removeNameFromPath_1
  end type

  class(AbPathUtilOld), pointer, save :: AbPathUtilOld_jcell_instance => null()
  logical, save :: AbPathUtilOld_jset_instance = .false.
  integer(4), save :: AbPathUtilOld_jcell_MIN
  logical, save :: AbPathUtilOld_jset_MIN = .false.

contains

  function AbPathUtilOld_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbPathUtilOld), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbPathUtilOld)
      jresult => object
    end select
  end function

  function AbPathUtilOld_jstatic_instance() result(jresult)
    class(AbPathUtilOld), pointer :: jresult
    if (.not. AbPathUtilOld_jset_instance) then
      AbPathUtilOld_jset_instance = .true.
      AbPathUtilOld_jcell_instance => AbPathUtilOld_jnew_0()
    end if
    jresult => AbPathUtilOld_jcell_instance
  end function

  subroutine AbPathUtilOld_jsetstatic_instance(jvalue)
    class(AbPathUtilOld), target, optional :: jvalue
    AbPathUtilOld_jset_instance = .true.
    if (present(jvalue)) then
      AbPathUtilOld_jcell_instance => jvalue
    else
      AbPathUtilOld_jcell_instance => null()
    end if
  end subroutine

  function AbPathUtilOld_jstatic_MIN() result(jresult)
    integer(4) :: jresult
    if (.not. AbPathUtilOld_jset_MIN) then
      AbPathUtilOld_jset_MIN = .true.
      AbPathUtilOld_jcell_MIN = 4
    end if
    jresult = AbPathUtilOld_jcell_MIN
  end function

  subroutine AbPathUtilOld_jsetstatic_MIN(jvalue)
    integer(4), value :: jvalue
    AbPathUtilOld_jset_MIN = .true.
    AbPathUtilOld_jcell_MIN = jvalue
  end subroutine

  recursive function AbPathUtilOld_jnew_0() result(this)
    class(AbPathUtilOld), pointer :: this
    allocate(this)
    this%jclass = 'AbPathUtilOld'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abPathData => AbPathData_jm_getInstance_0()
    this%f_filePathData => FilePathData_jm_getInstance_0()
        continue
  end function

  recursive function AbPathUtilOld_jm_getInstance_0() result(jresult)
    class(AbPathUtilOld), pointer :: jresult
        jresult => AbPathUtilOld_jstatic_instance()
        return
  end function

  recursive function AbPathUtilOld_jm_getExtension_1(this, j_abFilePath) result(jresult)
    class(AbPathUtilOld), target :: this
    class(AbFilePath), target, optional :: j_abFilePath
    character(len=:), allocatable :: jresult
        jresult = this%jm_getExtension_1c(j_abFilePath%jm_toString_0())
        return
  end function

  recursive function AbPathUtilOld_jm_getExtension_1b(this, j_abPath) result(jresult)
    class(AbPathUtilOld), target :: this
    class(AbPath), target, optional :: j_abPath
    character(len=:), allocatable :: jresult
        jresult = this%jm_getExtension_1c(j_abPath%jm_toString_0())
        return
  end function

  recursive function AbPathUtilOld_jm_getExtension_1c(this, j_filePath) result(jresult)
    class(AbPathUtilOld), target :: this
    character(len=*), intent(in) :: j_filePath
    character(len=:), allocatable :: jresult
    integer(4) :: j_beginIndex
    character(len=:), allocatable :: j_extension
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((len(j_filePath) < AbPathUtilOld_jstatic_MIN())) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_beginIndex = (len(j_filePath) - AbPathUtilOld_jstatic_MIN())
        j_extension = JR_substring(j_filePath, (j_beginIndex + 1))
        associate (jstatic_N69453 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69453%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('FileExtension: ' // j_extension), this, 'getExtension()')
        end if
        end associate
        jresult = j_extension
        return
  end function

  recursive function AbPathUtilOld_jm_getWithoutExtension_1(this, j_abFilePath) result(jresult)
    class(AbPathUtilOld), target :: this
    class(AbFilePath), target, optional :: j_abFilePath
    character(len=:), allocatable :: jresult
        jresult = this%jm_getWithoutExtension_1c(j_abFilePath%jm_toString_0())
        return
  end function

  recursive function AbPathUtilOld_jm_getWithoutExtension_1b(this, j_abPath) result(jresult)
    class(AbPathUtilOld), target :: this
    class(AbPath), target, optional :: j_abPath
    character(len=:), allocatable :: jresult
        jresult = this%jm_getWithoutExtension_1c(j_abPath%jm_toString_0())
        return
  end function

  recursive function AbPathUtilOld_jm_getWithoutExtension_1c(this, j_filePath) result(jresult)
    class(AbPathUtilOld), target :: this
    character(len=*), intent(in) :: j_filePath
    character(len=:), allocatable :: jresult
    integer(4) :: j_endIndex
    character(len=:), allocatable :: j_pathWithoutExtension
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((len(j_filePath) < AbPathUtilOld_jstatic_MIN())) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_endIndex = (len(j_filePath) - AbPathUtilOld_jstatic_MIN())
        j_pathWithoutExtension = JR_substring(j_filePath, 0, j_endIndex)
        associate (jstatic_N70021 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70021%jm_contains_1(jtemp2%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('FileWithoutExtension: ' // j_pathWithoutExtension), this, 'getWithoutExtension()')
        end if
        end associate
        jresult = j_pathWithoutExtension
        return
  end function

  recursive function AbPathUtilOld_jm_isValid_1(this, j_path) result(jresult)
    class(AbPathUtilOld), target :: this
    character(len=*), intent(in) :: j_path
    logical :: jresult
        if (this%jm_isValidStart_1(j_path)) then
            if (this%jm_isValidEnd_1(j_path)) then
                jresult = .true.
                return
            end if
        end if
        jresult = .false.
        return
  end function

  recursive function AbPathUtilOld_jm_isValidStart_1(this, j_path) result(jresult)
    class(AbPathUtilOld), target :: this
    character(len=*), intent(in) :: j_path
    logical :: jresult
        if ((JR_charAt(j_path, 0) == this%f_abPathData%f_SEPARATORCHAR)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function AbPathUtilOld_jm_isValidEnd_1(this, j_path) result(jresult)
    class(AbPathUtilOld), target :: this
    character(len=*), intent(in) :: j_path
    logical :: jresult
    class(StringValidationUtil), pointer :: jtemp3
        jtemp3 => StringValidationUtil_jm_getInstance_0()
        if (jtemp3%jm_isEmpty_1(j_path)) then
            jresult = .false.
            return
        end if
        if ((JR_charAt(j_path, (len(j_path) - 1)) == this%f_abPathData%f_SEPARATORCHAR)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function AbPathUtilOld_jm_adjustStart_1(this, j_path_jin) result(jresult)
    class(AbPathUtilOld), target :: this
    character(len=*), intent(in) :: j_path_jin
    character(len=:), allocatable :: j_path
    character(len=:), allocatable :: jresult
        j_path = j_path_jin
        if ((.not. this%jm_isValidStart_1(j_path))) then
            j_path = (this%f_abPathData%f_SEPARATOR // j_path)
        end if
        jresult = j_path
        return
  end function

  recursive function AbPathUtilOld_jm_adjustEnd_1(this, j_path_jin) result(jresult)
    class(AbPathUtilOld), target :: this
    character(len=*), intent(in) :: j_path_jin
    character(len=:), allocatable :: j_path
    character(len=:), allocatable :: jresult
        j_path = j_path_jin
        if ((.not. this%jm_isValidEnd_1(j_path))) then
            j_path = (j_path // this%f_abPathData%f_SEPARATOR)
        end if
        jresult = j_path
        return
  end function

  recursive function AbPathUtilOld_jm_adjust_1(this, j_path_jin) result(jresult)
    class(AbPathUtilOld), target :: this
    character(len=*), intent(in) :: j_path_jin
    character(len=:), allocatable :: j_path
    character(len=:), allocatable :: jresult
    class(StringValidationUtil), pointer :: jtemp4
        j_path = j_path_jin
        jtemp4 => StringValidationUtil_jm_getInstance_0()
        if (jtemp4%jm_isEmpty_1(j_path)) then
            jresult = this%f_abPathData%f_SEPARATOR
            return
        end if
        if ((JR_indexOf(j_path, JR_unescape('\\')) >= 0)) then
            j_path = JR_replace(j_path, 92, this%f_abPathData%f_SEPARATORCHAR)
        end if
        jresult = j_path
        return
  end function

  recursive function AbPathUtilOld_jm_getNameFromPath_1(this, j_categoryPath) result(jresult)
    class(AbPathUtilOld), target :: this
    character(len=*), intent(in) :: j_categoryPath
    character(len=:), allocatable :: jresult
    integer(4) :: j_endIndex
    character(len=:), allocatable :: j_categoryName
        j_endIndex = JR_lastIndexOf(j_categoryPath, this%f_abPathData%f_SEPARATOR)
        if ((j_endIndex < 0)) then
            j_endIndex = JR_lastIndexOf(j_categoryPath, this%f_filePathData%f_SEPARATORCHAR)
        end if
        if ((j_endIndex < 0)) then
            jresult = j_categoryPath
        return
        end if
        if ((len(j_categoryPath) == (j_endIndex + 1))) then
            j_categoryName = JR_substring(j_categoryPath, 0, j_endIndex)
            jresult = this%jm_getNameFromPath_1(j_categoryName)
            return
        else
            j_categoryName = JR_substring(j_categoryPath, (j_endIndex + 1))
            jresult = j_categoryName
            return
        end if
  end function

  recursive function AbPathUtilOld_jm_removeNameFromPath_1(this, j_categoryPath) result(jresult)
    class(AbPathUtilOld), target :: this
    character(len=*), intent(in) :: j_categoryPath
    class(AbPath), pointer :: jresult
    integer(4) :: j_endIndex
    character(len=:), allocatable :: j_categoryName
    class(StringUtil), pointer :: jtemp5
        j_endIndex = JR_lastIndexOf(j_categoryPath, this%f_abPathData%f_SEPARATOR)
        if ((j_endIndex < 0)) then
            j_endIndex = JR_lastIndexOf(j_categoryPath, this%f_filePathData%f_SEPARATORCHAR)
        end if
        if ((j_endIndex < 0)) then
            jresult => AbPath_jm_createAbPath_0()
            return
        end if
        if ((len(j_categoryPath) == (j_endIndex + 1))) then
            jresult => this%jm_removeNameFromPath_1(JR_substring(j_categoryPath, 0, (j_endIndex - 1)))
            return
        else
            j_categoryName = JR_substring(j_categoryPath, 0, j_endIndex)
            jtemp5 => StringUtil_jm_getInstance_0()
            jresult => AbPath_jnew_2(j_categoryName, jtemp5%f_EMPTY_STRING)
            return
        end if
  end function
end module AbPathUtilOld_m

