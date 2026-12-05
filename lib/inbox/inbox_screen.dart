import 'package:flutter/material.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // بيانات وهمية للمحادثات
    final List<Map<String, dynamic>> chats = [
      {
        'name': 'Chat with admin',
        'message': 'saepe eveniet ut et voluptates',
        'time': 'Yesterday',
        'isAdmin': true,
        'isOnline': false,
      },
      {
        'name': 'Jenny Wilson',
        'message': 'saepe eveniet ut et voluptates',
        'time': '12:42 AM',
        'isAdmin': false,
        'isOnline': true,
        'imageUrl': 'https://i.pravatar.cc/150?img=1',
      },
      {
        'name': 'Robert Fox',
        'message': 'saepe eveniet ut et voluptates',
        'time': '12:42 AM',
        'isAdmin': false,
        'isOnline': false,
        'imageUrl': 'https://i.pravatar.cc/150?img=2',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Inbox',
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // شريط البحث
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search name',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),

          // قائمة المحادثات
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: chats.length,
              itemBuilder: (context, index) {
                final chat = chats[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 25),
                  child: Row(
                    children: [
                      // الصورة أو الأيقونة
                      Stack(
                        children: [
                          Container(
                            width: 55,
                            height: 55,
                            decoration: BoxDecoration(
                              color: chat['isAdmin'] ? const Color(0xFFFFEBEE) : Colors.grey.shade200,
                              shape: BoxShape.circle,
                              image: chat['imageUrl'] != null
                                  ? DecorationImage(
                                image: NetworkImage(chat['imageUrl']),
                                fit: BoxFit.cover,
                              )
                                  : null,
                            ),
                            child: chat['isAdmin']
                                ? const Icon(Icons.water_drop, color: Color(0xFFE53935))
                                : null,
                          ),
                          // نقطة الأونلاين الخضراء
                          if (chat['isOnline'])
                            Positioned(
                              bottom: 2,
                              right: 2,
                              child: Container(
                                width: 14,
                                height: 14,
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 2),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: 15),

                      // الاسم والرسالة
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              chat['name'],
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              chat['message'],
                              style: const TextStyle(color: Colors.grey, fontSize: 12),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),

                      // الوقت
                      Text(
                        chat['time'],
                        style: const TextStyle(color: Colors.grey, fontSize: 11),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}