import 'dart:io';
import 'dart:ui';

import 'package:digital_cheque_platform/bloc/process_cheque/_bloc.dart';
import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rive/rive.dart' as Rive;

import '../../bloc/config/_bloc.dart';
import '../../utils/helper.dart';
import '../../utils/styles.dart';
import '../gradientBackground.dart';

class Cheque extends StatefulWidget {
  const Cheque({super.key});

  @override
  State<Cheque> createState() => _ChequeState();
}

DocumentScannerOptions documentOptions = DocumentScannerOptions(
  documentFormat: DocumentFormat.jpeg, // set output document format
  mode: ScannerMode.base, // to control what features are enabled
  pageLimit: 1, // setting a limit to the number of pages scanned
  isGalleryImport: false, // importing from the photo gallery
);

class _ChequeState extends State<Cheque> {
  Map<String, dynamic> chequeImages = {};
  bool showBlurBackground = false;
  bool isLoading = false;
  int currentImageIndex = 0;
  List<File?> imagesFile = [];

  Future<void> captureFirstImage() async {
    try {
      final scanner = DocumentScanner(options: documentOptions);

      final frontImage = await scanner.scanDocument();
      if (frontImage.images.isNotEmpty) {
        File? frontImageFile = frontImage.images.first.isNotEmpty
            ? File(frontImage.images.first)
            : null;

        context
            .read<ProcessChequeBloc>()
            .add(ProcessCheque(file: frontImageFile));

        setState(() {
          chequeImages = {
            'front': frontImage.images.first,
          };
        });
        Helper.showToast(
          context: null,
          message: 'Front Side Cheque Captured',
          icon: Icons.check_circle,
        );
      } else {
        Helper.showToast(
          context: null,
          message: 'Failed to capture cheque image',
          icon: Icons.error,
          primaryColor: Colors.red,
        );
      }
    } catch (e) {
      print("Error in document scanner: $e");
      Helper.showToast(
        context: context,
        message: 'An error occurred during scanning',
        icon: Icons.error,
        primaryColor: Colors.red,
      );
    }
  }

  Future<void> captureSecondImage() async {
    try {
      final scanner = DocumentScanner(options: documentOptions);

      final backImage = await scanner.scanDocument();
      // Future.delayed(const Duration(seconds: 2), () {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(builder: (context) => ReviewCheque(chequeDetails: chequeImages)), // ReviewCheque
      //   );
      // });

      if (backImage?.images.isNotEmpty ?? false) {
        setState(() {
          chequeImages = {
            ...chequeImages,
            'back': backImage.images.first,
          };
        });

        _prepareImages();

        Helper.showToast(
          context: null,
          message: 'Back Side Cheque Captured',
          icon: Icons.check_circle,
        );
      } else {
        Helper.showToast(
          context: null,
          message: 'Failed to capture image',
          icon: Icons.error,
          primaryColor: Colors.red,
        );
      }
    } catch (e) {
      print("Error in document scanner: $e");
      Helper.showToast(
        context: null,
        message: 'An error occurred during scanning',
        icon: Icons.error,
        primaryColor: Colors.red,
      );
    }
  }

  Future<File?> compressImage(File? file, quality) async {
    if (file == null) return null;

    final tempDir = await getTemporaryDirectory();
    final targetPath =
        '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';

    final XFile? compressedXFile =
        await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: quality, // Compression quality (0-100)
    );

    return compressedXFile != null ? File(compressedXFile.path) : null;
  }

  Future<List<File?>> compressImages(List<File?> imageFiles) async {
    List<File?> compressedFiles = [];

    final compressionQualityString = context
        .read<ConfigBloc>()
        .state
        .configStateModel
        .configSetting
        ?.environmentVariables
        ?.imageCompression;

    final compressionQuality =
        int.tryParse(compressionQualityString ?? "60") ?? 60;
    for (File? file in imageFiles) {
      if (file != null) {
        compressedFiles.add(await compressImage(file, compressionQuality));
      }
    }
    return compressedFiles;
  }

  Future<void> _prepareImages() async {
    // Load image paths
    String frontImagePath = chequeImages['front'] ?? '';
    String backImagePath = chequeImages['back'] ?? '';

    // Create File objects
    File? frontImageFile =
        frontImagePath.isNotEmpty ? File(frontImagePath) : null;
    File? backImageFile = backImagePath.isNotEmpty ? File(backImagePath) : null;

    List<File?> imageFiles = [frontImageFile, backImageFile];

    // Compress the images
    List<File?> compressedFiles = await compressImages(imageFiles);

    setState(() {
      imagesFile = compressedFiles;
    });
  }

  Widget riveSuccessAnimation(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Rive.RiveAnimation.asset(
        'assets/animation/loading.riv',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    print("ff ${imagesFile}");

    return GradientBackground(
      child: Stack(
        children: [
          Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                leading: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Icon(
                          Icons.chevron_left,
                          color: Colors.black,
                          size: 24.sp,
                        ),
                      ),
                      Image.asset(
                        'assets/icons/meezanBank.png',
                        width: 136.w,
                      ),
                    ],
                  ),
                ),
                title: SizedBox.shrink(),
                actions: [
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          shape: const CircleBorder(),
                          padding: EdgeInsets.symmetric(
                              horizontal: 10.w, vertical: 10.h),
                          // backgroundColor:                   UtilsColors.primary,
                          overlayColor: UtilsColors.primary),
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          Helper.createRoute(const Service()),
                          (route) => false,
                        );
                      },
                      child: Image.asset(
                        'assets/icons/home.png',
                        width: 24.w,
                        height: 24.h,
                        fit: BoxFit.contain,
                      )),
                ],
              ),
              bottomNavigationBar: Container(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 15.h,
                  ),
                  child: ElevatedButton(
                    onPressed: () async {
                      if (Platform.isIOS) {
                        Helper.showToast(
                            icon: Icons.error,
                            primaryColor: Colors.red,
                            context: context,
                            message: "This feature is not available on IOS");
                      } else {
                        if (chequeImages['front'] == null) {
                          captureFirstImage();
                        } else if (chequeImages['back'] == null) {
                          captureSecondImage();
                        }
                        // else if (chequeImages['front'] != null &&
                        //     chequeImages['back'] != null) {
                        //   Navigator.push(
                        //     context,
                        //     Helper.createRoute(ReviewCheque(
                        //       chequeDetails: chequeImages,
                        //     )),
                        //   );
                        // }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: 16.h, // Adapted vertical padding
                      ),
                      backgroundColor: UtilsColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            12.r), // Adapted border radius
                      ),
                    ),
                    child: Text('Continue',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: UtilsColors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        )),
                  ),
                ),
              ),
              body: (chequeImages['front'] != null &&
                      chequeImages['back'] != null)
                  ? buildReviewChequeScreen()
                  : buildCaptureChequeScreen()),
          if (showBlurBackground || isLoading)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.black.withOpacity(0.3),
                backgroundBlendMode: BlendMode.overlay,
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                  ),
                ),
              ),
            ),
          if (showBlurBackground)
            Positioned(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Center(
                  child: Container(
                    height: 161.h,
                    width: MediaQuery.of(context).size.width,
                    // padding: EdgeInsets.symmetric(
                    //   vertical: 7.h, // Adapted padding
                    //   horizontal: 7.w,
                    // ),
                    decoration: BoxDecoration(
                      color: UtilsColors.lightGray,
                      borderRadius:
                          BorderRadius.circular(12.r), // Adapted radius
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      clipBehavior: Clip.antiAlias,
                      child: Image.file(
                        imagesFile[currentImageIndex] ?? File(''),
                        fit: BoxFit.fill,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                              child: Icon(Icons.error, color: Colors.red));
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          if (showBlurBackground)
            Positioned(
              top: 60.h,
              right: 0.w,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                // Adapted padding
                child: Container(
                  width: 44.w,
                  height: 44.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: UtilsColors.white,
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.close,
                      color: Colors.black,
                    ),
                    onPressed: () {
                      setState(() {
                        showBlurBackground = false;
                      });
                    },
                  ),
                ),
              ),
            ),
          if (showBlurBackground)
            Positioned(
              bottom: 0,
              right: 50,
              left: 50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 44.w,
                        height: 44.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: currentImageIndex < imagesFile.length - 1
                              ? Colors.grey
                              : UtilsColors.white,
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.black,
                            size: 20,
                          ),
                          onPressed: () {
                            setState(() {
                              if (currentImageIndex > 0) {
                                currentImageIndex--;
                              }
                            });
                          },
                        ),
                      ),
                      SizedBox(
                        width: 40.w,
                      ),
                      Container(
                        width: 44.w,
                        height: 44.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: currentImageIndex > 0
                              ? Colors.grey
                              : UtilsColors.white,
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.black,
                            size: 20,
                          ),
                          onPressed: () {
                            setState(() {
                              if (currentImageIndex < imagesFile.length - 1) {
                                currentImageIndex++;
                              }
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 77.h,
                  )
                ],
              ),
            ),
          if (isLoading)
            Positioned(
              child: Center(
                child: riveSuccessAnimation(context),
              ),
            ),
        ],
      ),
    );
  }

  Widget buildCaptureChequeScreen() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
        ),
        child: SizedBox(
          height: 1.sh, // Full screen height
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Capture Cheque \n${chequeImages.length == 0 ? "Front" : "Back"} Side",
                style: GoogleFonts.roboto(
                  fontSize: 30.sp, // Adapted font size
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(
                height: 20.h, // Adapted height
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 20.h, // Adapted vertical padding
                    horizontal: 20.w, // Adapted horizontal padding
                  ),
                  decoration: BoxDecoration(
                    color: UtilsColors.white,
                    border: Border.all(
                      color: Colors.grey.withOpacity(0.4),
                    ),
                    borderRadius:
                        BorderRadius.circular(18.r), // Adapted border radius
                  ),
                  child: Container(
                    height: 1.sh, // Full screen height
                    color: Colors.transparent,
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(20.w),
                            // Adapted padding
                            decoration: BoxDecoration(
                              color: UtilsColors.lightGray,
                              borderRadius: BorderRadius.circular(
                                  12.r), // Adapted border radius
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20.h, // Adapted height
                        ),
                        SizedBox(
                          width: 296.w,
                          height: 90.h,
                          child: Text(
                              'Keep your cheque ready to scan\nTry to scan in the good lighting for better visibility',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                              )),
                        ),
                        SizedBox(
                          width: 46.w, // Adapted width
                          height: 6.h, // Adapted height
                          child: Stack(
                            children: List.generate(5, (index) {
                              return Positioned(
                                left: 10.w * index, // Adapted position
                                top: 0,
                                child: Opacity(
                                  opacity: index == 0 ? 1 : 0.4,
                                  child: Container(
                                    width: 6.w, // Adapted width
                                    height: 6.h, // Adapted height
                                    decoration: ShapeDecoration(
                                      color: Color(0xFFD9D9D9),
                                      shape: OvalBorder(),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildReviewChequeScreen() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        // Adapted padding
        child: SizedBox(
          height: 1.sh, // Full screen height
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocListener<ProcessChequeBloc, ProcessChequeState>(
                  listener: (context, state) {
                    // if (state is ExtractMicrCodeLoading || state is ExtractMicrCodeLoaded ||state is ProcessChequeStateLoaded) {
                    //   setState(() {
                    //     isLoading = false;
                    //     isLoaded = true;
                    //   });
                    // }

                    // if((state is ExtractMicrCodeLoading || state is ExtractMicrCodeLoaded ||state is ProcessChequeStateLoaded) && isLoaded){
                    //   Future.delayed(const Duration(milliseconds: 500),
                    //       () {
                    //     Navigator.push(
                    //         context,
                    //         Helper.createRoute(ChequeDetails()));
                    //   });
                    // }

                    if (state is ExtractMicrCodeFailed) {
                      setState(() {
                        isLoading = false;
                      });
                      Helper.showToast(
                        context: null,
                        message:
                            "${state.processChequeStateModel.errorMessage}",
                        icon: Icons.error,
                        primaryColor: Colors.red,
                      );
                    }

                    if (state is ProcessChequeStateFailed) {
                      setState(() {
                        isLoading = false;
                      });
                      Helper.showToast(
                        context: null,
                        message:
                            "${state.processChequeStateModel.errorMessage}",
                        icon: Icons.error,
                        primaryColor: Colors.red,
                      );
                    }

                    // if (state is ProcessChequeStateLoaded) {
                    //   setState(() {
                    //     isLoading = false;
                    //   });
                    //   // Future.delayed(const Duration(milliseconds: 500),
                    //   //     () {
                    //   //
                    //   // });
                    //
                    //   Navigator.push(
                    //       context,
                    //       Helper.createRoute(ChequeDetails()));
                    // }
                  },
                  child: Container()),
              Text(
                "Review Cheque \nImages",
                style: GoogleFonts.roboto(
                  fontSize: 30.sp, // Adapted font size
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 20.h), // Adapted height
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 20.h, // Adapted padding
                    horizontal: 15.w, // Adapted padding
                  ),
                  decoration: BoxDecoration(
                    color: UtilsColors.white,
                    border: Border.all(color: Colors.grey.withOpacity(0.4)),
                    borderRadius: BorderRadius.circular(18.r), // Adapted radius
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  showBlurBackground = true;
                                });
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width,
                                padding: EdgeInsets.symmetric(
                                  vertical: 7.h,
                                  horizontal: 7.w,
                                ),
                                decoration: BoxDecoration(
                                  color: UtilsColors.lightGray,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12.r),
                                    clipBehavior: Clip.antiAlias,
                                    child: imagesFile.isNotEmpty
                                        ? Image.file(
                                            imagesFile[0] ?? File(''),
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return Center(
                                                  child: Icon(Icons.error,
                                                      color: Colors.red));
                                            },
                                          )
                                        : Center(
                                            child: CircularProgressIndicator(
                                              color: UtilsColors.primary,
                                            ),
                                          )),
                              ),
                            ),
                            Positioned(
                              bottom: 0.h, // Adapted position
                              right: 50.w, // Adapted position
                              left: 50.w, // Adapted position
                              child: Container(
                                width: 36.w, // Adapted size
                                height: 36.h, // Adapted size
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: UtilsColors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      offset: Offset(0, 1),
                                      blurRadius: 2.r, // Adapted blur
                                      spreadRadius: 1.r, // Adapted spread
                                    ),
                                  ],
                                ),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    shape: const CircleBorder(),
                                    overlayColor: UtilsColors.primary,
                                    elevation: 0,
                                  ),
                                  child: Image.asset(
                                    'assets/icons/expand.png',
                                    width: 15.w,
                                    height: 15.h,
                                    fit: BoxFit.contain,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      showBlurBackground = true;
                                    });
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30.h), // Adapted height
                      Expanded(
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  showBlurBackground = true;
                                });
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width,
                                padding: EdgeInsets.symmetric(
                                  vertical: 7.h,
                                  horizontal: 7.w,
                                ),
                                decoration: BoxDecoration(
                                  color: UtilsColors.lightGray,
                                  borderRadius: BorderRadius.circular(
                                      12.r), // Adapted radius
                                ),
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12.r),
                                    clipBehavior: Clip.antiAlias,
                                    child: imagesFile.isNotEmpty
                                        ? Image.file(
                                            imagesFile[1] ?? File(''),
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return Center(
                                                  child: Icon(Icons.error,
                                                      color: Colors.red));
                                            },
                                          )
                                        : Center(
                                            child: CircularProgressIndicator(
                                              color: UtilsColors.primary,
                                            ),
                                          )),
                              ),
                            ),
                            Positioned(
                              bottom: -10.h, // Adapted position
                              right: 50.w, // Adapted position
                              left: 50.w, // Adapted position
                              child: Container(
                                width: 36.w, // Adapted size
                                height: 36.h, // Adapted size
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: UtilsColors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      offset: Offset(0, 1),
                                      blurRadius: 2.r, // Adapted blur
                                      spreadRadius: 1.r, // Adapted spread
                                    ),
                                  ],
                                ),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    shape: const CircleBorder(),
                                    overlayColor: UtilsColors.primary,
                                    elevation: 0,
                                  ),
                                  child: Image.asset(
                                    'assets/icons/expand.png',
                                    width: 15.w, // Adapted width
                                    height: 15.h, // Adapted height
                                    fit: BoxFit.contain,
                                  ),
                                  onPressed: () {
                                    // Expand image action
                                    setState(() {
                                      showBlurBackground = true;
                                    });
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 40.h), // Adapted height
                      SizedBox(
                        width: 296.w, // Adapted width
                        height: 90.h, // Adapted height
                        child: Text(
                          // 'Keep your cheque ready to scan\nTry to scan in good lighting for better visibility',
                          'You\'re almost there!\nTake a moment to review your cheque images before the final submission.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            color: Color(0xFF121212),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
