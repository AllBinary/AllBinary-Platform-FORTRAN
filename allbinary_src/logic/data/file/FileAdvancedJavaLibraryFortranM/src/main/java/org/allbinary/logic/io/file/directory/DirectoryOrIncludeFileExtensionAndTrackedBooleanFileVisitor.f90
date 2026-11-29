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
! package org.allbinary.logic.io.file.directory
module DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_m
  use JR_m
  use GitProcessHelper_m
  use AbFile_m
  use CommonDataFileStrings_m
  use IncludeFileExtensionsBooleanFileVisitor_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use System_m
  use Boolean_m
  use TrackedStrings_m
  use String_m
  implicit none

  type, extends(IncludeFileExtensionsBooleanFileVisitor) :: DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor
    class(TrackedStrings), pointer :: f_trackedStrings => null()
    class(GitProcessHelper), pointer :: f_gitProcessHelper => null()
    character(len=:), allocatable :: f_includesString
  contains
    procedure :: jm_visit_1 => DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVi_c97155f8
    procedure :: jm_visit_2 => DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVi_c97155f9
  end type


contains

  function DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVi_ab1dbd92(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor)
      jresult => object
    end select
  end function

  recursive function DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVi_b936d55f(j_filterStringBasicArrayList) result(this)
    class(BasicArrayList), target, optional :: j_filterStringBasicArrayList
    class(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor), pointer :: this
    allocate(this)
    this%jclass = 'DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor'
    this%f_includesString = ''
    this%f_trackedStrings => TrackedStrings_jm_getInstance_0()
    this%f_gitProcessHelper => GitProcessHelper_jm_getInstance_0()
    
        continue ! super()
        this%f_includesString = null()
  end function

  recursive function DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVi_b936d560(j_filterStringBasicArrayList, j_includesString) result(this)
    class(BasicArrayList), target, optional :: j_filterStringBasicArrayList
    character(len=*), intent(in) :: j_includesString
    class(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor), pointer :: this
    allocate(this)
    this%jclass = 'DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor'
    this%f_includesString = ''
    this%f_trackedStrings => TrackedStrings_jm_getInstance_0()
    this%f_gitProcessHelper => GitProcessHelper_jm_getInstance_0()
    
        continue ! super()
        this%f_includesString = j_includesString
  end function

  recursive function DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVi_c97155f8(this, j_anyType) result(jresult)
    class(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor), target :: this
    class(AbFile), target, optional :: j_anyType
    logical :: jresult
    character(len=:), allocatable :: jtemp1
    logical :: jsc_N70952
        if (j_anyType%jm_isDirectory_0()) then
            jresult = .true.
            return
        end if
        jsc_N70952 = .false.
        if (.not. jsc_N70952) then
            jtemp1 = j_anyType%jm_getAbsolutePath_0()
            jsc_N70952 = (JR_indexOf(jtemp1, this%f_includesString) >= 0)
        end if
        if (jsc_N70952) then
            jresult = this%IncludeFileExtensionsBooleanFileVisitor%jm_visit_1(j_anyType)
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVi_c97155f9(this, j_file, j_fileNameString) result(jresult)
    class(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor), target :: this
    class(AbFile), target, optional :: j_file
    character(len=*), intent(in) :: j_fileNameString
    logical :: jresult
    character(len=:), allocatable :: j_filePath
    logical :: jsc_N71243
    logical :: jsc_N71247
    logical :: jsc_N71387
        j_filePath = j_file%jm_getPath_0()
        if (this%IncludeFileExtensionsBooleanFileVisitor%jm_visit_2(j_file, j_fileNameString)) then
            jsc_N71247 = JR_contains(j_filePath, this%f_trackedStrings%f_APPLICATION)
            if (.not. jsc_N71247) then
                jsc_N71247 = JR_contains(j_filePath, this%f_trackedStrings%f_APP)
            end if
            jsc_N71243 = jsc_N71247
            if (.not. jsc_N71243) then
                jsc_N71243 = JR_contains(j_filePath, this%f_trackedStrings%f_HTML_TEMP)
            end if
            if ((.not. (jsc_N71243))) then
                jsc_N71387 = JR_contains(j_filePath, this%f_trackedStrings%f_TARGET_PATH_WINDOWS)
                if (.not. jsc_N71387) then
                    jsc_N71387 = JR_contains(j_filePath, this%f_trackedStrings%f_TARGET_PATH_UNIX)
                end if
                if ((.not. (jsc_N71387))) then
                    if (this%f_gitProcessHelper%jm_isTracked_1(j_file)) then
                        jresult = .true.
                        return
                    else
                        continue
                    end if
                else
                    continue
                end if
            else
                continue
            end if
        end if
        jresult = .false.
        return
  end function

  recursive subroutine DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVi_dde88010(j_args)
    type(JString) :: j_args(:)
    class(CommonDataFileStrings), pointer :: j_commonFileStrings
    class(BasicArrayList), pointer :: j_list
    character(len=:), allocatable :: j_filePath
    logical :: j_result
    class(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonFileStrings => CommonDataFileStrings_jm_getInstance_0()
        j_list => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_list%jm_add_1(JR_boxString(j_commonFileStrings%f_JAVA))
        j_filePath = JR_unescape('G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java')
        jtemp2 => DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVi_b936d55f(j_list)
        j_result = jtemp2%jm_visit_1(AbFile_jm_createAbFileFromRawPath_1(j_filePath))
        call JR_println(((j_filePath // ' is Tracked: ') // JR_boolString(j_result)))
  end subroutine
end module DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_m

