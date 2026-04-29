import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/design_system/buttons/app_button.dart';
import '../../widgets/design_system/enums/button_type.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

// ── Data ─────────────────────────────────────────────────────────────────────

const _toc = [
  (id: 'acceptance',   label: 'Aceptación'),
  (id: 'eligibility',  label: 'Quién puede usar One vs One'),
  (id: 'account',      label: 'Tu cuenta'),
  (id: 'content',      label: 'Contenido del usuario'),
  (id: 'conduct',      label: 'Conducta aceptable'),
  (id: 'minors',       label: 'Menores de edad y tutores'),
  (id: 'ip',           label: 'Propiedad intelectual'),
  (id: 'termination',  label: 'Suspensión y terminación'),
  (id: 'liability',    label: 'Responsabilidad'),
  (id: 'changes',      label: 'Cambios a estos términos'),
];

// ── Page ─────────────────────────────────────────────────────────────────────

class TermsPage extends StatefulWidget {
  const TermsPage({super.key});
  @override State<TermsPage> createState() => _TermsPageState();
}

class _TermsPageState extends State<TermsPage> {
  final _scrollCtrl = ScrollController();
  late final List<GlobalKey> _sectionKeys;

  @override
  void initState() {
    super.initState();
    _sectionKeys = List.generate(_toc.length, (_) => GlobalKey());
  }

  @override void dispose() { _scrollCtrl.dispose(); super.dispose(); }

  void _scrollTo(int index) {
    final ctx = _sectionKeys[index].currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBg,
      appBar: _buildAppBar(context),
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollCtrl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _LegalHero(),
                _LegalToc(items: _toc, onItemTap: _scrollTo),
                ..._buildSections(),
                const _ContactCard(),
                const SizedBox(height: 120),
              ],
            ),
          ),
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: _LegalFooter(onBack: () => Navigator.of(context).maybePop()),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildSections() => [
    _Section(key: _sectionKeys[0], index: 0, title: 'Aceptación', blocks: const [
      _ParagraphBlock('Al crear una cuenta o usar One vs One ("la plataforma"), aceptas estos Términos y Condiciones. Si no estás de acuerdo, no uses la plataforma.'),
      _ParagraphBlock('Estos términos forman un acuerdo legal entre tú y One vs One S.A. de C.V. Te pedimos leerlos con cuidado.'),
    ]),
    _Section(key: _sectionKeys[1], index: 1, title: 'Quién puede usar One vs One', eyebrow: 'Edad mínima y registro', blocks: const [
      _ParagraphBlock('Puedes registrarte si tienes 13 años o más. Entre 13 y 17 años necesitas autorización de madre, padre o tutor mediante nuestro Círculo Familiar.'),
      _BulletListBlock(['Jugadores — prepa, universitario, semipro y profesional.', 'Coaches, árbitros y staff — con afiliación a clubes o ligas.', 'Scouts — verificación de organización requerida.', 'Organizaciones — ligas, clubes y academias registradas en México.']),
    ]),
    _Section(key: _sectionKeys[2], index: 2, title: 'Tu cuenta', blocks: const [
      _ParagraphBlock('Eres responsable de la información que proporcionas, de mantener segura tu contraseña, y de toda actividad que ocurra bajo tu cuenta.'),
      _BulletListBlock(['Usa tu nombre real o nombre deportivo. No suplantes a otra persona.', 'Mantén tus datos de perfil actualizados (posición, equipo, liga).', 'Notifícanos si detectas acceso no autorizado a tu cuenta.']),
    ]),
    _Section(key: _sectionKeys[3], index: 3, title: 'Contenido del usuario', blocks: const [
      _ParagraphBlock('Tú eres dueño del contenido que publicas (clips, fotos, textos, estadísticas). Al publicarlo en One vs One, nos otorgas una licencia mundial, no exclusiva y sin regalías.'),
      _CalloutBlock('Respeta derechos de autor. Solo publica clips y media donde seas protagonista, propietario o tengas permiso del creador.', icon: Icons.videocam_outlined),
    ]),
    _Section(key: _sectionKeys[4], index: 4, title: 'Conducta aceptable', blocks: const [
      _ParagraphBlock('Queremos una comunidad segura y competitiva. Está prohibido:'),
      _BulletListBlock(['Acoso, bullying, discriminación o amenazas a otros usuarios.', 'Contenido sexual, violento o que ponga en riesgo a menores.', 'Publicar estadísticas falsas o inflar tu perfil deportivo.', 'Spam, venta de servicios no autorizada, o esquemas de reclutamiento falsos.', 'Usar bots, automatizaciones o scraping sin autorización escrita.']),
    ]),
    _Section(key: _sectionKeys[5], index: 5, title: 'Menores de edad y tutores', blocks: const [
      _ParagraphBlock('Los jugadores menores de 18 años deben registrar al menos a una madre, padre o tutor en su Círculo Familiar.'),
      _CalloutBlock('El tutor autoriza acciones sensibles: contacto con scouts adultos, cambios de equipo, publicaciones públicas y mensajes con desconocidos.', icon: Icons.shield_outlined),
      _BulletListBlock(['El tutor puede revisar actividad, aprobar solicitudes y remover acceso.', 'Scouts y coaches mayores de 18 años no pueden enviar mensajes privados a jugadores menores sin aprobación del tutor.']),
    ]),
    _Section(key: _sectionKeys[6], index: 6, title: 'Propiedad intelectual', blocks: const [
      _ParagraphBlock('La marca One vs One, su logotipo, diseños, código y datos agregados son propiedad de One vs One S.A. de C.V. No están licenciados para reuso comercial sin autorización escrita.'),
    ]),
    _Section(key: _sectionKeys[7], index: 7, title: 'Suspensión y terminación', blocks: const [
      _ParagraphBlock('Podemos suspender o cerrar cuentas que infrinjan estos términos, pongan en riesgo a otros usuarios, o participen en actividad fraudulenta. También puedes cerrar tu cuenta en cualquier momento desde Ajustes.'),
    ]),
    _Section(key: _sectionKeys[8], index: 8, title: 'Responsabilidad', blocks: const [
      _ParagraphBlock('One vs One se ofrece "tal cual". No garantizamos contacto con scouts, ofertas de beca o resultados deportivos. En la medida permitida por la ley, nuestra responsabilidad se limita al uso de la plataforma.'),
    ]),
    _Section(key: _sectionKeys[9], index: 9, title: 'Cambios a estos términos', blocks: const [
      _ParagraphBlock('Podemos actualizar estos términos. Te notificaremos dentro de la app y por correo con al menos 15 días de anticipación. Si sigues usando la plataforma después del cambio, aceptas la nueva versión.'),
    ]),
  ];

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.lightBgElevated,
      centerTitle: true,
      title: const TextLabelLarge('Términos'),
      leading: IconButton(icon: const Icon(Icons.chevron_left, size: 26), onPressed: () => Navigator.of(context).maybePop()),
      actions: [IconButton(icon: const Icon(Icons.ios_share, size: 18), onPressed: () {})],
      bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Container(height: 1, color: AppColors.lightBorder)),
    );
  }
}

// ── Hero ─────────────────────────────────────────────────────────────────────

class _LegalHero extends StatelessWidget {
  const _LegalHero();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.brandNavy, AppColors.neutral950]),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 38, height: 38, decoration: BoxDecoration(color: AppColors.brandOrange, borderRadius: BorderRadius.circular(9), boxShadow: [BoxShadow(color: AppColors.brandOrange.withOpacity(0.35), blurRadius: 16, offset: const Offset(0, 6))]),
            child: const Icon(Icons.sports_basketball, color: Colors.white, size: 22)),
          const SizedBox(height: 12),
          const TextLabelSmall('Legal', color: AppColors.brandOrange),
          const SizedBox(height: 8),
          RichText(text: const TextSpan(style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, height: 1.15, letterSpacing: -0.26, color: Colors.white),
            children: [TextSpan(text: 'Términos y '), TextSpan(text: 'condiciones', style: TextStyle(color: AppColors.brandOrange))])),
          const SizedBox(height: 8),
          Wrap(spacing: 12, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
            Text.rich(TextSpan(style: const TextStyle(color: Color(0xA6FFFFFF), fontSize: 12), children: [const TextSpan(text: 'Versión '), const TextSpan(text: '2.1', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700))])),
            Container(width: 3, height: 3, decoration: BoxDecoration(color: Colors.white.withOpacity(0.4), shape: BoxShape.circle)),
            Text.rich(TextSpan(style: const TextStyle(color: Color(0xA6FFFFFF), fontSize: 12), children: [const TextSpan(text: 'Vigente desde '), const TextSpan(text: '20 abr 2026', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700))])),
            Container(width: 3, height: 3, decoration: BoxDecoration(color: Colors.white.withOpacity(0.4), shape: BoxShape.circle)),
            const Text('7 min de lectura', style: TextStyle(color: Color(0xA6FFFFFF), fontSize: 12)),
          ]),
        ],
      ),
    );
  }
}

// ── TOC ──────────────────────────────────────────────────────────────────────

class _LegalToc extends StatelessWidget {
  const _LegalToc({required this.items, required this.onItemTap});
  final List<({String id, String label})> items;
  final void Function(int index) onItemTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(color: AppColors.lightBgSunk, border: Border(bottom: BorderSide(color: AppColors.lightBorder))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TextLabelSmall('Contenido', color: AppColors.lightFgMuted),
          const SizedBox(height: 12),
          for (int i = 0; i < items.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => onItemTap(i),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Row(children: [
                    Container(width: 22, height: 22, decoration: BoxDecoration(color: AppColors.lightPrimaryTint, borderRadius: BorderRadius.circular(8)),
                      alignment: Alignment.center,
                      child: Text((i + 1).toString().padLeft(2, '0'), style: const TextStyle(color: AppColors.brandNavy, fontSize: 11, fontWeight: FontWeight.w800))),
                    const SizedBox(width: 8),
                    Expanded(child: TextBodyMedium(items[i].label, style: const TextStyle(fontWeight: FontWeight.w500))),
                    const Icon(Icons.chevron_right, size: 14, color: AppColors.lightFgSubtle),
                  ]),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ── Section ──────────────────────────────────────────────────────────────────

class _Section extends StatelessWidget {
  const _Section({super.key, required this.index, required this.title, this.eyebrow, required this.blocks});
  final int index;
  final String title;
  final String? eyebrow;
  final List<Widget> blocks;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Text((index + 1).toString().padLeft(2, '0'), style: const TextStyle(color: AppColors.brandOrange, fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 1.56)),
          const SizedBox(width: 8),
          Expanded(child: TextHeadlineSmall(title.toUpperCase())),
        ]),
        if (eyebrow != null) ...[const SizedBox(height: 8), TextLabelSmall(eyebrow!.toUpperCase(), color: AppColors.lightFgMuted)],
        ...blocks,
      ]),
    );
  }
}

class _ParagraphBlock extends StatelessWidget {
  const _ParagraphBlock(this.text);
  final String text;
  @override Widget build(_) => Padding(padding: const EdgeInsets.only(top: 12), child: TextBodyMedium(text, style: const TextStyle(height: 1.65)));
}

class _BulletListBlock extends StatelessWidget {
  const _BulletListBlock(this.items);
  final List<String> items;
  @override Widget build(_) => Padding(padding: const EdgeInsets.only(top: 12), child: Column(crossAxisAlignment: CrossAxisAlignment.start,
    children: items.map((t) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.only(top: 9, left: 6), child: Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.brandOrange, shape: BoxShape.circle))),
      const SizedBox(width: 10),
      Expanded(child: TextBodyMedium(t, style: const TextStyle(height: 1.55))),
    ]))).toList()));
}

class _CalloutBlock extends StatelessWidget {
  const _CalloutBlock(this.text, {required this.icon});
  final String text; final IconData icon;
  @override Widget build(_) => Padding(padding: const EdgeInsets.only(top: 16, bottom: 8),
    child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.lightPrimaryTint, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0x24032272))),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: 34, height: 34, decoration: BoxDecoration(color: AppColors.brandNavy, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: Colors.white, size: 17)),
        const SizedBox(width: 12),
        Expanded(child: TextBodyMedium(text, style: const TextStyle(height: 1.55))),
      ])));
}

// ── Contact Card ─────────────────────────────────────────────────────────────

class _ContactCard extends StatelessWidget {
  const _ContactCard();
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.lightBgElevated, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.lightBorder, width: 1.5)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const TextLabelSmall('¿Preguntas?', color: AppColors.lightFgMuted),
        const SizedBox(height: 8),
        const TextHeadlineSmall('Contáctanos'),
        const SizedBox(height: 8),
        _ContactRow(icon: Icons.mail_outline, label: 'Correo', value: 'legal@onevsone.mx', isFirst: true),
        _ContactRow(icon: Icons.location_on_outlined, label: 'Dirección', value: 'One vs One S.A. de C.V. · Ciudad de México, MX'),
      ]),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.icon, required this.label, required this.value, this.isFirst = false});
  final IconData icon; final String label, value; final bool isFirst;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: isFirst ? 8 : 12, bottom: 12),
      decoration: isFirst ? null : const BoxDecoration(border: Border(top: BorderSide(color: AppColors.lightBorder))),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: 32, height: 32, decoration: BoxDecoration(color: AppColors.lightMuted, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: AppColors.lightFgMuted, size: 15)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          TextLabelSmall(label.toUpperCase(), color: AppColors.lightFgMuted),
          const SizedBox(height: 2),
          TextBodyMedium(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ])),
      ]),
    );
  }
}

// ── Footer ───────────────────────────────────────────────────────────────────

class _LegalFooter extends StatelessWidget {
  const _LegalFooter({required this.onBack});
  final VoidCallback onBack;
  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).padding.bottom;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + (bottomPad > 0 ? bottomPad : 8)),
          decoration: const BoxDecoration(color: AppColors.lightGlass, border: Border(top: BorderSide(color: AppColors.lightBorder))),
          child: Row(children: [
            Expanded(child: AppButton(text: 'Atrás', type: ButtonType.outlined, icon: Icons.arrow_back, onPressed: onBack)),
            const SizedBox(width: 8),
            Expanded(child: AppButton(text: 'Entendido', icon: Icons.check, onPressed: onBack)),
          ]),
        ),
      ),
    );
  }
}
