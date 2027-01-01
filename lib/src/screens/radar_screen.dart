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

  Future<void> _reload() async {
    final opportunities = _api.opportunities(
      query: _searchController.text,
      status: _status,
    );
    final sourceStatus = _api.sourceStatus();
    if (mounted) {
      setState(() {
        _opportunities = opportunities;
        _sourceStatus = sourceStatus;
      });
    }
    // Keep pull-to-refresh visible until both requests have settled. The
    // FutureBuilders below remain responsible for presenting any errors.
    try {
      await Future.wait([
        opportunities.then<void>((_) {}),
        sourceStatus.then<void>((_) {}),
      ]);
    } catch (_) {
      // Errors are surfaced by the corresponding FutureBuilder.
    }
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
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: () async {
                  final saved = await showDialog<bool>(
                    context: context,
                    builder: (_) => _AddOpportunityDialog(api: _api),
                  );
                  if (saved == true) _reload();
                },
                icon: const Icon(Icons.add),
                label: const Text('Añadir cómic'),
              ),
            ),
            const SizedBox(height: 10),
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
              initialValue: _status,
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
                    onRefresh: _reload,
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


class _AddOpportunityDialog extends StatefulWidget {
  const _AddOpportunityDialog({required this.api});
  final RadarApi api;

  @override
  State<_AddOpportunityDialog> createState() => _AddOpportunityDialogState();
}

class _AddOpportunityDialogState extends State<_AddOpportunityDialog> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _issue = TextEditingController();
  final _publisher = TextEditingController();
  final _artist = TextEditingController();
  final _store = TextEditingController();
  final _variant = TextEditingController();
  final _price = TextEditingController();
  final _currency = TextEditingController(text: 'USD');
  final _availability = TextEditingController();
  final _sourceUrl = TextEditingController();
  final _sourceName = TextEditingController();
  final _notes = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    for (final controller in [
      _title, _issue, _publisher, _artist, _store, _variant, _price,
      _currency, _availability, _sourceUrl, _sourceName, _notes,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'Campo obligatorio' : null;

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final price = _price.text.trim().isEmpty ? null : num.tryParse(_price.text.trim().replaceAll(',', '.'));
    if (_price.text.trim().isNotEmpty && price == null) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('El precio no tiene un formato válido.')),
      );
      return;
    }
    try {
      await widget.api.createOpportunity({
        'title': _title.text.trim(),
        'issue': _issue.text.trim().isEmpty ? null : _issue.text.trim(),
        'publisher': _publisher.text.trim(),
        'artist': _artist.text.trim().isEmpty ? null : _artist.text.trim(),
        'store': _store.text.trim(),
        'variant': _variant.text.trim().isEmpty ? null : _variant.text.trim(),
        'price': price,
        'currency': price == null ? null : _currency.text.trim().toUpperCase(),
        'availability': _availability.text.trim().isEmpty ? null : _availability.text.trim(),
        'source_url': _sourceUrl.text.trim(),
        'source_name': _sourceName.text.trim(),
        'checked_at': DateTime.now().toUtc().toIso8601String(),
        'status': 'pending_review',
        'notes': _notes.text.trim().isEmpty ? null : _notes.text.trim(),
      });
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al guardar: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Registrar cómic'),
      content: SizedBox(
        width: 520,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Se guardará como PENDIENTE DE REVISIÓN. Añade siempre la página original como fuente.',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                _field(_title, 'Título *', validator: _required),
                _field(_issue, 'Número / edición'),
                _field(_publisher, 'Editorial *', validator: _required),
                _field(_artist, 'Autor / artista'),
                _field(_store, 'Tienda *', validator: _required),
                _field(_variant, 'Variante / portada'),
                Row(children: [
                  Expanded(child: _field(_price, 'Precio anunciado', keyboard: TextInputType.number)),
                  const SizedBox(width: 8),
                  SizedBox(width: 100, child: _field(_currency, 'Moneda')),
                ]),
                _field(_availability, 'Disponibilidad indicada'),
                _field(_sourceName, 'Nombre de la fuente *', validator: _required),
                _field(_sourceUrl, 'URL de la página original *',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return 'Campo obligatorio';
                    final uri = Uri.tryParse(value.trim());
                    if (uri == null || !uri.hasScheme || (uri.scheme != 'https' && uri.scheme != 'http')) {
                      return 'Introduce una URL http o https válida';
                    }
                    return null;
                  },
                  keyboard: TextInputType.url),
                _field(_notes, 'Notas / evidencia', maxLines: 3),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: _saving
              ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : const Text('Guardar pendiente'),
        ),
      ],
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    String? Function(String?)? validator,
    TextInputType? keyboard,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboard,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
      ),
    );
  }
}
