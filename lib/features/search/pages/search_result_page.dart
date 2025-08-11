import 'package:flutter/material.dart';

class SearchResultPage extends StatelessWidget {
  const SearchResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header: back, search, clear, menu
            _Header(),
            const Divider(height: 1),
            // Search group: recommended keywords + custom filters entry
            const _SearchGroup(),
            const Divider(height: 8),
            // Top bar: count on left, posted date + sort on right
            const _ResultTopBar(),
            const SizedBox(height: 8),
            // Result list placeholder
            const Expanded(child: _ResultListPlaceholder()),
          ],
        ),
      ),
      bottomNavigationBar: const _BottomTabs(),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          IconButton(icon: const Icon(Icons.arrow_back), onPressed: () {}),
          Expanded(
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.centerLeft,
              child: const Text('알바'),
            ),
          ),
          IconButton(icon: const Icon(Icons.clear), onPressed: () {}),
          IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        ],
      ),
    );
  }
}

class _SearchGroup extends StatelessWidget {
  const _SearchGroup();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Chip('초보가능'),
              _Chip('친구와 함께'),
              _Chip('점심제공'),
              _Chip('야간근무'),
              _Chip('재택근무'),
              _Chip('브랜드'),
            ],
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('맞춤조건 설정'),
              TextButton(onPressed: null, child: Text('설정하기')),
            ],
          ),
        ],
      ),
    );
  }
}

class _ResultTopBar extends StatelessWidget {
  const _ResultTopBar();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const Expanded(
            child: Text('119,527건'),
          ),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.calendar_today_outlined, size: 16),
            label: const Text('등록일 전체'),
          ),
          const SizedBox(width: 8),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.sort, size: 16),
            label: const Text('관련도순'),
          ),
        ],
      ),
    );
  }
}

class _ResultListPlaceholder extends StatelessWidget {
  const _ResultListPlaceholder();
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (_, i) => ListTile(
        title: Text('[샘플 공고] 항목 ${i + 1}'),
        subtitle: const Text('기업 · 지역 · 급여'),
        trailing: TextButton(onPressed: () {}, child: const Text('지원하기')),
      ),
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemCount: 20,
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  const _Chip(this.label);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(label),
    );
  }
}

class _BottomTabs extends StatelessWidget {
  const _BottomTabs();
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: '홈'),
        BottomNavigationBarItem(
            icon: Icon(Icons.smart_toy_outlined), label: 'AI추천'),
        BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: '알바지도'),
        BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline), label: '채팅'),
        BottomNavigationBarItem(
            icon: Icon(Icons.person_outline), label: '마이페이지'),
      ],
    );
  }
}
