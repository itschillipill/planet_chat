// ignore_for_file: unused_local_variable

part of '../pages/chat_room_page.dart';

void _attachFile(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (BuildContext context) {
      return LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;
          final cubit = context.read<ChatCubit>();
          final id = context.read<AuthCubit>().currentUser()!.id;

          final List<Map<String, dynamic>> items = [
            {
              "icon": Icons.image,
              "label": "Image",
              "onTap": () {
                // cubit.addMessage(ImageMessage(messageId: "0",
                // senderId: id,
                // timestamp: DateTime.now(),
                // imageUrls: ["https://storage.googleapis.com/cms-storage-bucket/lockup_flutter_vertical.a9d6ce81aee44ae017ee.png",
                // "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOZwsUSEsAA4aiuDbOZG3YOFfEysAt3eFMBQ&s",
                // "https://storage.googleapis.com/cms-storage-bucket/lockup_flutter_horizontal.c823e53b3a1a7b0d36a9.png"]));
                Navigator.pop(context);
              },
            },
            {
              "icon": Icons.camera_alt,
              "label": "Video",
              "onTap": () => Navigator.pop(context),
            },
            {
              "icon": Icons.insert_drive_file,
              "label": "Document",
              "onTap": () => Navigator.pop(context),
            },
            {
              "icon": Icons.mic,
              "label": "Audio",
              "onTap": () => Navigator.pop(context),
            },
          ];

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: GridView.builder(
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return InkWell(
                  onTap: item["onTap"] as VoidCallback,
                  borderRadius: BorderRadius.circular(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.grey[200],
                        child: Icon(
                          item["icon"] as IconData,
                          color: Colors.grey[800],
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item["label"] as String,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      );
    },
  );
}
