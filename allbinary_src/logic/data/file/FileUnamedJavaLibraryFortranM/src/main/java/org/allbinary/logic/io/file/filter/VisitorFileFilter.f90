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
! package org.allbinary.logic.io.file.filter
module VisitorFileFilter_m
  use JR_m
  use File_m
  use FileFilter_m
  use AbFile_m
  use FileWrapperUtil_m
  use VisitorInterface_m
  use Boolean_m
  implicit none

  type, extends(FileFilter) :: VisitorFileFilter
    class(VisitorInterface), pointer :: f_booleanVisitorInterface => null()
  contains
    procedure :: jm_accept_1 => VisitorFileFilter_jm_accept_1
    procedure :: jm_accept_1b => VisitorFileFilter_jm_accept_1b
  end type


contains

  function VisitorFileFilter_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VisitorFileFilter), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VisitorFileFilter)
      jresult => object
    end select
  end function

  recursive function VisitorFileFilter_jnew_1(j_booleanVisitorInterface) result(this)
    class(VisitorInterface), target, optional :: j_booleanVisitorInterface
    class(VisitorFileFilter), pointer :: this
    allocate(this)
    this%jclass = 'VisitorFileFilter'
    
        this%f_booleanVisitorInterface => j_booleanVisitorInterface
  end function

  recursive function VisitorFileFilter_jm_accept_1(this, j_file) result(jresult)
    class(VisitorFileFilter), target :: this
    class(File), target, optional :: j_file
    logical :: jresult
    class(AbFile), pointer :: j_abFile
    logical :: j_isFileAcceptable
    logical :: jsc_N67515
        j_abFile => FileWrapperUtil_jm_wrapFile_1(j_file)
        j_isFileAcceptable = JR_unboxBoolean(this%f_booleanVisitorInterface%jm_visit_1(j_abFile))%jm_booleanValue_0()
        jsc_N67515 = j_isFileAcceptable
        if (.not. jsc_N67515) then
            jsc_N67515 = j_file%jm_isDirectory_0()
        end if
        jresult = jsc_N67515
        return
  end function

  recursive function VisitorFileFilter_jm_accept_1b(this, j_file) result(jresult)
    class(VisitorFileFilter), target :: this
    class(AbFile), target, optional :: j_file
    logical :: jresult
    logical :: j_isFileAcceptable
    logical :: jsc_N67679
        j_isFileAcceptable = JR_unboxBoolean(this%f_booleanVisitorInterface%jm_visit_1(j_file))%jm_booleanValue_0()
        jsc_N67679 = j_isFileAcceptable
        if (.not. jsc_N67679) then
            jsc_N67679 = j_file%jm_isDirectory_0()
        end if
        jresult = jsc_N67679
        return
  end function
end module VisitorFileFilter_m

