import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/beta_api.dart';
import '../theme/comic_theme.dart';

class RadarScreen extends StatefulWidget {
  const RadarScreen({super.key});

  @override
  State<RadarScreen> createState() => _RadarScreenState();
}

class _RadarScreenState extends State<RadarScreen> {
  final _api = const RadarApi();
  final _searchController = TextEditingController();
  late Future<List<BetaOpportunity>> _opportunities;
  late Future<Map<String, dynamic>> _sourceStatus;
  String _status = 'all';

  @override
  void initState() {
    super.initState();
    _reload();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _reload() {
    setState(() {
      _opportunities = _api.opportunities(
        query: _searchController.text,
        status: _status,
      );
      _sourceStatus = _api.sourceStatus();
    });
  }

  String _statusLabel(String status) {
    switch (status) {
      case 'verified':
        return 'VERIFICADO';
      case 'pending_review':
        return 'PENDIENTE DE REVISIÓN';
      case 'unavailable':
        return 'NO DISPONIBLE';
      case 'historical':
        return 'HISTÓRICO';
      default:
        return status.toUpperCase();
    }
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'verified':
        return ComicColors.green;
      case 'unavailable':
        return ComicColors.red;
      case 'historical':
        return ComicColors.blue;
      default:
        return const Color(0xFFFFD51F);
    }
  }

  String _date(DateTime value) {
    final local = value.toLocal();
    return '${local.day.toString().padLeft(2, '0')}/'
        '${local.month.toString().padLeft(2, '0')}/'
        '${local.year} ${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _openSource(String value) async {
    final uri = Uri.tryParse(value);
    if (uri == null || !await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo abrir el enlace de origen.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 850;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('RADAR CÓMICS', style: TextStyle(
              color: ComicColors.red, fontWeight: FontWeight.w900, letterSpacing: 1.5,
            )),
            Text('El Radar', style: Theme.of(context).textTheme.headlineLarge),
            const Text(
              'Exclusivas y cómics registrados. Consulta siempre la fuente original.',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 14),
            FutureBuilder<Map<String, dynamic>>(
              future: _sourceStatus,
              builder: (context, snapshot) {
                final mode = snapshot.data?['mode']?.toString();
                final online = snapshot.hasData;
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: ComicColors.paper,
                    border: Border.all(color: ComicColors.black, width: 2),
                  ),
                  child: Row(children: [
                    Icon(online ? Icons.cloud_done : Icons.cloud_off,
                        color: online ? ComicColors.green : ComicColors.red),
                    const SizedBox(width: 8),
                    Expanded(child: Text(
                      snapshot.hasError
                          ? 'API no disponible · Comprueba que el servidor esté iniciado'
                          : mode == 'manual_curation'
                              ? 'API conectada · Registro manual · Sin tiendas automáticas todavía'
                              : 'Consultando estado de fuentes…',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    )),
                    IconButton(
                      tooltip: 'Actualizar',
                      onPressed: _reload,
                      icon: const Icon(Icons.refresh),
                    ),
                  ]),
                );
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _reload(),
                    decoration: const InputDecoration(
                      hintText: 'Buscar título, editorial o variante',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                if (wide)
                  FilledButton.icon(
                    onPressed: _reload,
                    icon: const Icon(Icons.search),
                    label: const Text('Buscar'),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _status,
              decoration: const InputDecoration(
                labelText: 'Estado de verificación',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
                isDense: true,
              ),
              items: const [
                DropdownMenuItem(value: 'all', child: Text('Todos los estados')),
                DropdownMenuItem(value: 'verified', child: Text('Verificados')),
                DropdownMenuItem(value: 'pending_review', child: Text('Pendientes de revisión')),
                DropdownMenuItem(value: 'unavailable', child: Text('No disponibles')),
                DropdownMenuItem(value: 'historical', child: Text('Históricos')),
              ],
              onChanged: (value) {
                if (value != null) {
                  _status = value;
                  _reload();
                }
              },
            ),
            const SizedBox(height: 12),
            Expanded(
              child: FutureBuilder<List<BetaOpportunity>>(
                future: _opportunities,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return _MessagePanel(
                      icon: Icons.wifi_off,
                      title: 'No se pudo cargar el Radar',
                      message: 'Comprueba que la API esté activa en $radarApiBaseUrl y vuelve a intentarlo.\n\n${snapshot.error}',
                      action: _reload,
                    );
                  }
                  final items = snapshot.data ?? [];
                  if (items.isEmpty) {
                    return const _MessagePanel(
                      icon: Icons.radar,
                      title: 'Todavía no hay cómics registrados',
                      message: 'La conexión funciona. Cuando añadas oportunidades verificadas o pendientes, aparecerán aquí. No mostramos ejemplos ficticios como si fueran exclusivas reales.',
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: () async => _reload(),
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: ComicColors.paper,
                            border: Border.all(color: ComicColors.black, width: 2),
                            boxShadow: const [BoxShadow(
                              color: ComicColors.black, offset: Offset(3, 3),
                            )],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                                    color: _statusColor(item.status),
                                    child: Text(_statusLabel(item.status),
                                      style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 11)),
                                  ),
                                  Text(item.store.toUpperCase(),
                                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text('${item.title} ${item.issue ?? ''}',
                                style: Theme.of(context).textTheme.headlineMedium),
                              const SizedBox(height: 4),
                              Text('${item.publisher} · ${item.artist ?? 'Autor no indicado'}',
                                style: const TextStyle(fontWeight: FontWeight.w700)),
                              if (item.variant != null) ...[
                                const SizedBox(height: 6),
                                Text('Variante: ${item.variant}'),
                              ],
                              if (item.price != null) ...[
                                const SizedBox(height: 6),
                                Text('Precio anunciado: ${item.price} ${item.currency ?? ''}',
                                  style: const TextStyle(fontWeight: FontWeight.w900)),
                              ],
                              if (item.availability != null)
                                Text('Disponibilidad: ${item.availability}'),
                              if (item.notes != null && item.notes!.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(item.notes!),
                              ],
                              const Divider(),
                              Text('Fuente: ${item.sourceName}',
                                style: const TextStyle(fontWeight: FontWeight.w800)),
                              Text('Comprobado: ${_date(item.checkedAt)}',
                                style: const TextStyle(fontSize: 12)),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton.icon(
                                  onPressed: () => _openSource(item.sourceUrl),
                                  icon: const Icon(Icons.open_in_new),
                                  label: const Text('Abrir fuente original'),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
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

class _MessagePanel extends StatelessWidget {
  const _MessagePanel({
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final VoidCallback? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: ComicColors.paper,
            border: Border.all(color: ComicColors.black, width: 2),
          ),
          child: Column(
            children: [
              Icon(icon, size: 48, color: ComicColors.red),
              const SizedBox(height: 12),
              Text(title, style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center),
              const SizedBox(height: 8),
              SelectableText(message, textAlign: TextAlign.center),
              if (action != null) ...[
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: action,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reintentar'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
