part of 'components.dart';


class ImagePickerWidget extends StatefulWidget {
  final Widget child;
  final bool multiSelect;
  final bool fromCamera;
  final void Function(XFile file)? onSelect;
  final void Function(List<XFile> files)? onMultiSelect;
  final int? selectionLimit;
  final bool isEnable;
  final int? sizeLimit;

  ImagePickerWidget({
    super.key,
    required this.child,
    this.multiSelect = false,
    this.fromCamera = false,
    this.onSelect,
    this.onMultiSelect,
    this.selectionLimit,
    this.isEnable = true,
    this.sizeLimit,
  }) {
    if (onSelect != null && onMultiSelect != null) {
      throw ArgumentError("Only one callback function can be provided.");
    }
    if (multiSelect && fromCamera) {
      throw ArgumentError("Multi select work on only from gallery");
    }
  }

  @override
  State<ImagePickerWidget> createState() => _ImagePickerWidgetState();
}

class _ImagePickerWidgetState extends State<ImagePickerWidget> {
  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: widget.isEnable
          ? () {


        ImagePickerHelper().pickImage(
          multiSelect: widget.multiSelect,
          context: context,
          source: widget.fromCamera ? ImageSource.camera : ImageSource.gallery,
          onMultiSelect: widget.onMultiSelect,
          onSelect: widget.onSelect,
          sizeLimit: widget.sizeLimit,
          selectionLimit: widget.selectionLimit,
        );

      }
          : null,
      child: widget.child,
    );
  }
}

class ImagePickerHelper {
  ImagePickerHelper._();

  static final ImagePickerHelper instance = ImagePickerHelper._();

  factory ImagePickerHelper() => instance;

  Future<void> pickImage({
    bool multiSelect = false,
    Function(XFile file)? onSelect,
    Function(List<XFile> files)? onMultiSelect,
    required BuildContext context,
    required ImageSource source,
    required int? sizeLimit,
    int? selectionLimit,
  }) async {
    if (onSelect != null && onMultiSelect != null) {
      throw ArgumentError("Only one callback function can be provided.");
    }

    if (await _resolvePermission(source, context)) {
      final ImagePicker picker = ImagePicker();

      if (multiSelect) {
        final List<XFile> images = await picker.pickMultiImage(
            imageQuality: 60,limit: 3
        );

        if (images.isNotEmpty) {
          List<XFile> finalImages = images;

          if (selectionLimit != null && images.length > selectionLimit) {
            finalImages = images.take(selectionLimit).toList();
          }

          if (await checkSizeLimit(files: finalImages, sizeLimit: sizeLimit)) {
            if (onMultiSelect != null) {
              onMultiSelect(finalImages);
            } else if (onSelect != null) {
              for (final file in finalImages) {
                onSelect(file);
              }
            }
          } else {
            context.showErrorMessage(
              title: "Image size must be less than $sizeLimit MB",
            );
          }
        }
      } else {
        final XFile? image =
        await picker.pickImage(source: source, imageQuality: 60);

        if (image != null && context.mounted) {
          if (await checkSizeLimit(files: [image], sizeLimit: sizeLimit)) {
            onSelect?.call(image);
          } else {
            context.showErrorMessage(
              title: "Image size must be less than $sizeLimit MB",
            );
          }
        }
      }
    }
  }

  Future<bool> checkSizeLimit({
    int? sizeLimit,
    required List<XFile> files,
  }) async {
    if (sizeLimit == null) return true;

    var maxFileSizeInBytes = sizeLimit * 1048576;

    for (int i = 0; i < files.length; i++) {
      var fileSize = await files[i].length();
      if (fileSize > maxFileSizeInBytes) {
        return false;
      }
    }
    return true;
  }

  Future<bool> _resolvePermission(
      ImageSource source, BuildContext context) async {
    switch (source) {
      case ImageSource.camera:
        return _requestPermissionStatus(
            PermissionHelper.camera, "Camera", context);

      case ImageSource.gallery:
        if (!kIsWeb && Platform.isAndroid) {
          if (await CommonFunctions.getAndroidVersion() < 33 &&
              context.mounted) {
            return _requestPermissionStatus(
                PermissionHelper.storage, "Storage", context);
          }
        }
        return _requestPermissionStatus(
            PermissionHelper.photos, "Photos", context);
    }
  }

  Future<bool> _requestPermissionStatus(
      PermissionHelper permissionHelper,
      String permissionName,
      BuildContext context,
      ) async {
    PermissionResult permissionResult =
    await permissionHelper.requestPermission();

    switch (permissionResult) {
      case PermissionResult.granted:
        return true;

      case PermissionResult.denied:
      case PermissionResult.permanentlyDenied:
        if (context.mounted) {
          PermissionHelper.showPermissionDeniedDialog(
            context: context,
            permissionName: permissionName,
          );
        }
    }
    return false;
  }
}