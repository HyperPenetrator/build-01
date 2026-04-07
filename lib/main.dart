import 'package:flutter/material.dart';

void main() {
  runApp(const OmniGuardApp());
}

class OmniGuardApp extends StatelessWidget {
  const OmniGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OmniGuard Crisis (placeholder)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFE53935), // brighter red accent
        scaffoldBackgroundColor: const Color(0xFF071018), // slightly darker
        cardColor: const Color(0xFF0F1416),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70, fontSize: 14, height: 1.3),
          titleMedium: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
        ),
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Builder(builder: (ctx) {
              return Row(children: [
                SizedBox(
                  width: 36,
                  height: 36,
                  child: Image.asset('assets/images/logo.png', fit: BoxFit.contain, errorBuilder: (_,__,___) {
                    return Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(color: Theme.of(ctx).primaryColor, borderRadius: BorderRadius.circular(6)),
                      child: const Icon(Icons.shield, color: Colors.white, size: 20),
                    );
                  }),
                ),
                const SizedBox(width: 12),
                Text('OmniGuard Crisis', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18)),
              ]);
            }),
        ],
        ),
        // removed action icons for a cleaner, unified header per design
        actions: [],
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 900;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const StatusBanner(),
              const SizedBox(height: 12),
              const TopStatsRow(),
              const SizedBox(height: 12),
              if (isNarrow) ...[
                _MapPlaceholder(),
                const SizedBox(height: 12),
                SizedBox(height: 300, child: _IncidentList()),
              ] else ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _IncidentList()),
                    const SizedBox(width: 16),
                    Expanded(flex: 4, child: _MapPlaceholder()),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              const TacticalStreamCard(),
              const SizedBox(height: 12),
              _EmergencyActions(),
            ],
          ),
        );
      }),
    );
  }
}

class StatusBanner extends StatelessWidget {
  const StatusBanner({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF073226),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: const [
          Icon(Icons.check_circle, color: Colors.greenAccent),
          SizedBox(width: 8),
          Text('SYSTEM STATUS: ACTIVE', style: TextStyle(fontWeight: FontWeight.bold)),
          Spacer(),
          Text('Crisis Dispatching In Progress', style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

class TopStatsRow extends StatelessWidget {
  const TopStatsRow({super.key});
  @override
  Widget build(BuildContext context) {
    // compact horizontal stats area that collapses gracefully on narrow layouts
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
            decoration: BoxDecoration(color: const Color(0xFF072E24), borderRadius: BorderRadius.circular(8)),
            child: Row(children: [
              const Text('ACTIVE RESPONDERS', style: TextStyle(fontSize: 12, color: Colors.white70)),
              const Spacer(),
              Text('12', style: Theme.of(context).textTheme.titleMedium),
            ]),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            decoration: BoxDecoration(color: const Color(0xFF072E24), borderRadius: BorderRadius.circular(8)),
            child: Row(children: [
              const Text('Tactical', style: TextStyle(fontSize: 12, color: Colors.white70)),
              const Spacer(),
              ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).primaryColor, padding: const EdgeInsets.symmetric(horizontal:12, vertical:8)), child: const Text('Incident Stream')),
            ]),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal:8.0, vertical:8),
          decoration: BoxDecoration(color: const Color(0xFF072E24), borderRadius: BorderRadius.circular(8)),
          child: Row(children: [
            TextButton(onPressed: () {}, child: const Text('EXPORT', style: TextStyle(color: Colors.white70))),
            const SizedBox(width:8),
            TextButton(onPressed: () {}, child: const Text('PHYSICAL_LOG', style: TextStyle(color: Colors.white70))),
          ]),
        ),
      ],
    );
  }
}

class TacticalStreamCard extends StatelessWidget {
  const TacticalStreamCard({super.key});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Tactical Incident Stream', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
            const SizedBox(height: 8),
            SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, idx) {
                  return Container(
                    width: 140,
                    decoration: BoxDecoration(color: const Color(0xFF0E1113), borderRadius: BorderRadius.circular(6)),
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Unit ${idx+1}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text('Status: Active', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IncidentList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final incidents = List.generate(5, (i) => {
      'title': 'Incident #${i + 1}',
      'subtitle': 'Reported • ${['Critical','High','Medium','Low','Info'][i%5]}'
    });

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Active Incidents', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                itemCount: incidents.length,
                separatorBuilder: (_, __) => const Divider(height: 12),
                itemBuilder: (context, idx) {
                  final it = incidents[idx];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(backgroundColor: const Color(0xFFB00020), child: Text('${idx+1}')),
                    title: Text(it['title']!),
                    subtitle: Text(it['subtitle']!),
                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFB00020)),
                      onPressed: () {},
                      child: const Text('Open'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        height: 360,
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Map', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF0A0D10),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white12),
                ),
                child: const Center(child: Text('Map placeholder', style: TextStyle(color: Colors.white54))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmergencyActions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.call, color: Colors.white),
              label: const Text('Call Emergency'),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFB00020), padding: const EdgeInsets.symmetric(vertical:16, horizontal:20)),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.person_search),
              label: const Text('Dispatch Team'),
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical:16, horizontal:20)),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.upload_file),
              label: const Text('Report'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700], padding: const EdgeInsets.symmetric(vertical:16, horizontal:20)),
            ),
          ],
        ),
      ),
    );
  }
}

