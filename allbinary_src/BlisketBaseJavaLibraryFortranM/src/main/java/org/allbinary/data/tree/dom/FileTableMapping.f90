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
! package org.allbinary.data.tree.dom
module FileTableMapping_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use TableMappingInterface_m
  use StdUtil_m
  use AbFile_m
  use FileData_m
  use AbPathData_m
  use PathUtil_m
  use Boolean_m
  implicit none

  type, extends(TableMappingInterface) :: FileTableMapping
    class(AbFile), pointer :: f_file => null()
  contains
    procedure :: jm_getKey_0 => FileTableMapping_jm_getKey_0
    procedure :: jm_toVector_0 => FileTableMapping_jm_toVector_0
    procedure :: jm_toHashMap_0 => FileTableMapping_jm_toHashMap_0
  end type


contains

  function FileTableMapping_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileTableMapping), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileTableMapping)
      jresult => object
    end select
  end function

  recursive function FileTableMapping_jnew_1(j_file) result(this)
    class(AbFile), target, optional :: j_file
    class(FileTableMapping), pointer :: this
    allocate(this)
    this%jclass = 'FileTableMapping'
    
        this%f_file => j_file
  end function

  recursive function FileTableMapping_jm_getKey_0(this) result(jresult)
    class(FileTableMapping), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_file%jm_getPath_0()
        return
  end function

  recursive function FileTableMapping_jm_toVector_0(this) result(jresult)
    class(FileTableMapping), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_filePropertyVector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_filePropertyVector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_filePropertyVector%jm_add_1(JR_boxString(this%f_file%jm_getAbsolutePath_0()))
        jdiscardBoolean = j_filePropertyVector%jm_add_1(JR_boxString(this%f_file%jm_getCanonicalPath_0()))
        jdiscardBoolean = j_filePropertyVector%jm_add_1(JR_boxString(this%f_file%jm_getName_0()))
        jdiscardBoolean = j_filePropertyVector%jm_add_1(JR_boxString(this%f_file%jm_getParent_0()))
        jdiscardBoolean = j_filePropertyVector%jm_add_1(JR_boxString(this%f_file%jm_getPath_0()))
        jresult => j_filePropertyVector
        return
  end function

  recursive function FileTableMapping_jm_toHashMap_0(this) result(jresult)
    class(FileTableMapping), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_filePropertyHashMap
    class(AbPathData), pointer :: j_pathData
    class(PathUtil), pointer :: j_pathUtil
    character(len=:), allocatable :: j_rootFileName
    class(FileData), pointer :: j_fileData
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        j_filePropertyHashMap => jtemp1%jm_createHashMap_0()
        j_pathData => AbPathData_jm_getInstance_0()
        j_pathUtil => PathUtil_jm_getInstance_0()
        j_rootFileName = j_pathData%jm_getNameFromPath_1(j_pathUtil%jm_getWithoutExtension_1(this%f_file%jm_getPath_0()))
        j_fileData => FileData_jm_getInstance_0()
        jdiscardRef => j_filePropertyHashMap%jm_put_2(j_fileData%f_ROOT_NAME, j_rootFileName)
        jtemp2 => JR_boolString(this%f_file%jm_isFile_0())
        jdiscardRef => j_filePropertyHashMap%jm_put_2(j_fileData%f_ISFILE, JR_toString(jtemp2))
        jtemp3 => JR_boolString(this%f_file%jm_isDirectory_0())
        jdiscardRef => j_filePropertyHashMap%jm_put_2(j_fileData%f_ISDIRECTORY, JR_toString(jtemp3))
        jtemp4 => JR_boolString(this%f_file%jm_isHidden_0())
        jdiscardRef => j_filePropertyHashMap%jm_put_2(j_fileData%f_ISHIDDEN, JR_toString(jtemp4))
        jtemp5 => JR_boolString(this%f_file%jm_isAbsolute_0())
        jdiscardRef => j_filePropertyHashMap%jm_put_2(j_fileData%f_ISABSOLUTE, JR_toString(jtemp5))
        jdiscardRef => j_filePropertyHashMap%jm_put_2(j_fileData%f_ABSOLUTE_PATH, this%f_file%jm_getAbsolutePath_0())
        jdiscardRef => j_filePropertyHashMap%jm_put_2(j_fileData%f_CANONICAL_PATH, this%f_file%jm_getCanonicalPath_0())
        jdiscardRef => j_filePropertyHashMap%jm_put_2(j_fileData%f_NAME, this%f_file%jm_getName_0())
        jdiscardRef => j_filePropertyHashMap%jm_put_2(j_fileData%f_PARENT, this%f_file%jm_getParent_0())
        jdiscardRef => j_filePropertyHashMap%jm_put_2(j_fileData%f_PATH, this%f_file%jm_getPath_0())
        jresult => j_filePropertyHashMap
        return
  end function
end module FileTableMapping_m

