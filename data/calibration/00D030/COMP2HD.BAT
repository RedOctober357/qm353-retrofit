@ECHO OFF
SET COPYCMD=/Y
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Ready to copy Compensation parameter file             *
ECHO *                                       to Hard Disk.    *
ECHO *  C:\GEOPAK                                             *
ECHO **********************************************************
PAUSE
IF NOT EXIST A:\CDF\CMMCOMP.DAT GOTO FD_ERR
IF NOT EXIST C:\GEOPAK\NUL GOTO HD_ERR
IF NOT EXIST C:\GEOPAK\CMMCOMP.DAT GOTO CPY
ATTRIB -R C:\GEOPAK\CMMCOMP.DAT
:CPY
COPY A:\CDF\CMMCOMP.DAT C:\GEOPAK
IF ERRORLEVEL 1 GOTO CPY_ERR
ATTRIB +R C:\GEOPAK\CMMCOMP.DAT
CLS
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Parameter file is copied properly.                    *
ECHO *                                                        *
ECHO *   This Diskette is important.                          *
ECHO *    Please keep this Diskette carefully.                *
ECHO *                                                        *
ECHO **********************************************************
GOTO END
:FD_ERR
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Error occurred.                                       *
ECHO *   Parameter file not found in Maintenance Diskette.    *
ECHO *                                                        *
ECHO **********************************************************
GOTO END
:HD_ERR
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Error occurred.                                       *
ECHO *   Directory not found in Hard Disk.                    *
ECHO *                                                        *
ECHO **********************************************************
GOTO END
:CPY_ERR
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Error occurred.                                       *
ECHO *   Can't copy to Hard Disk.                             *
ECHO *                                                        *
ECHO **********************************************************
:END
