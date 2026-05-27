import '/flutter_flow/flutter_flow_theme.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class DiuSmartImage extends StatelessWidget {
  const DiuSmartImage({
    super.key,
    required this.seed,
    this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.preferLocalOnWeb = false,
    this.preferLocalWhenAvailable = false,
  });

  final String seed;
  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final bool preferLocalOnWeb;
  final bool preferLocalWhenAvailable;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(20.0);
    final hasRemote = imageUrl != null && imageUrl!.trim().isNotEmpty;
    final assetPath = _curatedAssetForSeed(seed);
    final fallbackAssetPath = _legacyAssetForSeed(seed);
    final fallback = _DiuImageFallback(
      seed: seed,
      assetPath: assetPath,
      fallbackAssetPath: fallbackAssetPath,
      width: width,
      height: height,
      fit: fit,
    );

    final shouldForceLocal = assetPath != null ||
        (kIsWeb && preferLocalOnWeb) ||
        preferLocalWhenAvailable;

    if (shouldForceLocal) {
      return ClipRRect(
        borderRadius: radius,
        child: fallback,
      );
    }

    if (!hasRemote) {
      return ClipRRect(
        borderRadius: radius,
        child: fallback,
      );
    }

    if (kIsWeb) {
      return ClipRRect(
        borderRadius: radius,
        child: Image.network(
          imageUrl!,
          width: width,
          height: height,
          fit: fit,
          filterQuality: FilterQuality.low,
          frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
            if (wasSynchronouslyLoaded || frame != null) {
              return child;
            }
            return fallback;
          },
          errorBuilder: (context, error, stackTrace) => fallback,
        ),
      );
    }

    return ClipRRect(
      borderRadius: radius,
      child: CachedNetworkImage(
        imageUrl: imageUrl!,
        width: width,
        height: height,
        fit: fit,
        fadeInDuration: const Duration(milliseconds: 180),
        placeholderFadeInDuration: Duration.zero,
        memCacheWidth: width?.toInt(),
        maxWidthDiskCache: width?.toInt(),
        placeholder: (context, _) => Stack(
          fit: StackFit.expand,
          children: [
            fallback,
            Container(
              color: Colors.white.withValues(alpha: 0.16),
              alignment: Alignment.center,
              child: Container(
                width: 44.0,
                height: 44.0,
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.85),
                  shape: BoxShape.circle,
                ),
                child: const CircularProgressIndicator(
                  strokeWidth: 3.0,
                  color: Color(0xFFC8347D),
                ),
              ),
            ),
          ],
        ),
        errorWidget: (context, _, __) => fallback,
        imageBuilder: (context, imageProvider) => Image(
          image: imageProvider,
          width: width,
          height: height,
          fit: fit,
          filterQuality: FilterQuality.low,
        ),
      ),
    );
  }
}

class _DiuImageFallback extends StatelessWidget {
  const _DiuImageFallback({
    required this.seed,
    this.assetPath,
    this.fallbackAssetPath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  final String seed;
  final String? assetPath;
  final String? fallbackAssetPath;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final accentColor = _accentColorForSeed(seed);
    final badgeLabel = _badgeLabelForSeed(seed);
    final isPhotoAsset = _isPhotoAsset(assetPath ?? fallbackAssetPath);

    return Container(
      width: width,
      height: height,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFF8FB),
            Color(0xFFFFE4EF),
            Color(0xFFF8CFE0),
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (assetPath != null)
            Positioned.fill(
              child: _buildAssetImage(
                path: assetPath!,
                fit: fit,
                padded: false,
              ),
            ),
          if (assetPath != null)
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: isPhotoAsset ? 0.04 : 0.18),
                    Colors.white.withValues(alpha: 0.02),
                    const Color(0xFF241A33)
                        .withValues(alpha: isPhotoAsset ? 0.34 : 0.12),
                  ],
                ),
              ),
            ),
          if (assetPath == null)
            Positioned(
              top: -18.0,
              right: -18.0,
              child: Container(
                width: 92.0,
                height: 92.0,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0x26C8347D),
                ),
              ),
            ),
          if (assetPath == null)
            Positioned(
              bottom: -26.0,
              left: -22.0,
              child: Container(
                width: 110.0,
                height: 110.0,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0x1AA61D62),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (assetPath == null)
                  Image.asset(
                    'assets/images/Beige_Minimal_Company_Logo_.png',
                    width: 94.0,
                    fit: BoxFit.contain,
                  ),
                const Spacer(),
                if (assetPath == null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 8.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white
                          .withValues(alpha: assetPath != null ? 0.92 : 0.85),
                      borderRadius: BorderRadius.circular(999.0),
                    ),
                    child: Text(
                      badgeLabel,
                      style: theme.labelMedium.override(
                        fontFamily: 'Readex Pro',
                        color: accentColor,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                if (assetPath == null) ...[
                  const SizedBox(height: 10.0),
                  Text(
                    seed,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: theme.titleMedium.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF4B2237),
                      fontSize: 18.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAssetImage({
    required String path,
    required BoxFit fit,
    required bool padded,
  }) {
    final image = Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        if (fallbackAssetPath != null && fallbackAssetPath != path) {
          return _buildAssetImage(
            path: fallbackAssetPath!,
            fit: _isPhotoAsset(fallbackAssetPath)
                ? BoxFit.cover
                : BoxFit.contain,
            padded: !_isPhotoAsset(fallbackAssetPath),
          );
        }
        return const SizedBox.shrink();
      },
    );

    if (!padded) {
      return image;
    }

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: image,
    );
  }
}

String? _curatedAssetForSeed(String seed) {
  final specificAsset = _specificAssetForSeed(seed);
  if (specificAsset != null) {
    return specificAsset;
  }

  return _legacyAssetForSeed(seed);
}

String _normalizeAssetSeed(String value) {
  return value
      .replaceAll('\u00e1', 'a')
      .replaceAll('\u00e0', 'a')
      .replaceAll('\u00e2', 'a')
      .replaceAll('\u00e3', 'a')
      .replaceAll('\u00e4', 'a')
      .replaceAll('\u00e9', 'e')
      .replaceAll('\u00ea', 'e')
      .replaceAll('\u00e8', 'e')
      .replaceAll('\u00eb', 'e')
      .replaceAll('\u00ed', 'i')
      .replaceAll('\u00ec', 'i')
      .replaceAll('\u00ee', 'i')
      .replaceAll('\u00ef', 'i')
      .replaceAll('\u00f3', 'o')
      .replaceAll('\u00f4', 'o')
      .replaceAll('\u00f5', 'o')
      .replaceAll('\u00f2', 'o')
      .replaceAll('\u00f6', 'o')
      .replaceAll('\u00fa', 'u')
      .replaceAll('\u00f9', 'u')
      .replaceAll('\u00fb', 'u')
      .replaceAll('\u00fc', 'u')
      .replaceAll('\u00e7', 'c')
      .toLowerCase()
      .replaceAll('á', 'a')
      .replaceAll('à', 'a')
      .replaceAll('â', 'a')
      .replaceAll('ã', 'a')
      .replaceAll('ä', 'a')
      .replaceAll('é', 'e')
      .replaceAll('ê', 'e')
      .replaceAll('è', 'e')
      .replaceAll('ë', 'e')
      .replaceAll('í', 'i')
      .replaceAll('ì', 'i')
      .replaceAll('î', 'i')
      .replaceAll('ï', 'i')
      .replaceAll('ó', 'o')
      .replaceAll('ô', 'o')
      .replaceAll('õ', 'o')
      .replaceAll('ò', 'o')
      .replaceAll('ö', 'o')
      .replaceAll('ú', 'u')
      .replaceAll('ù', 'u')
      .replaceAll('û', 'u')
      .replaceAll('ü', 'u')
      .replaceAll('ç', 'c')
      .replaceAll('Ã¡', 'a')
      .replaceAll('Ã ', 'a')
      .replaceAll('Ã¢', 'a')
      .replaceAll('Ã£', 'a')
      .replaceAll('Ã¤', 'a')
      .replaceAll('Ã©', 'e')
      .replaceAll('Ãª', 'e')
      .replaceAll('Ã¨', 'e')
      .replaceAll('Ã«', 'e')
      .replaceAll('Ã­', 'i')
      .replaceAll('Ã¬', 'i')
      .replaceAll('Ã®', 'i')
      .replaceAll('Ã¯', 'i')
      .replaceAll('Ã³', 'o')
      .replaceAll('Ã´', 'o')
      .replaceAll('Ãµ', 'o')
      .replaceAll('Ã²', 'o')
      .replaceAll('Ã¶', 'o')
      .replaceAll('Ãº', 'u')
      .replaceAll('Ã¹', 'u')
      .replaceAll('Ã»', 'u')
      .replaceAll('Ã¼', 'u')
      .replaceAll('Ã§', 'c')
      .replaceAll('ÃƒÂ¡', 'a')
      .replaceAll('ÃƒÂ ', 'a')
      .replaceAll('ÃƒÂ¢', 'a')
      .replaceAll('ÃƒÂ£', 'a')
      .replaceAll('ÃƒÂ¤', 'a')
      .replaceAll('ÃƒÂ©', 'e')
      .replaceAll('ÃƒÂª', 'e')
      .replaceAll('ÃƒÂ¨', 'e')
      .replaceAll('ÃƒÂ«', 'e')
      .replaceAll('ÃƒÂ­', 'i')
      .replaceAll('ÃƒÂ¬', 'i')
      .replaceAll('ÃƒÂ®', 'i')
      .replaceAll('ÃƒÂ¯', 'i')
      .replaceAll('ÃƒÂ³', 'o')
      .replaceAll('ÃƒÂ´', 'o')
      .replaceAll('ÃƒÂµ', 'o')
      .replaceAll('ÃƒÂ²', 'o')
      .replaceAll('ÃƒÂ¶', 'o')
      .replaceAll('ÃƒÂº', 'u')
      .replaceAll('ÃƒÂ¹', 'u')
      .replaceAll('ÃƒÂ»', 'u')
      .replaceAll('ÃƒÂ¼', 'u')
      .replaceAll('ÃƒÂ§', 'c')
      .replaceAll('_', ' ')
      .replaceAll(RegExp(r'[^a-z0-9 ]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

String? _specificAssetForSeed(String seed) {
  final normalized = _normalizeAssetSeed(seed);
  final original = seed.toLowerCase();

  if (_containsAny(normalized, ['o que e']) || original.contains('o que é')) {
    return 'assets/images/cards/editorial/o_que_e.jpg';
  }
  if (_containsAny(normalized, [
        'vantagem',
        'vantagens',
        'vantagen',
        'quais sao as vantagens',
      ]) ||
      original.contains('vantagens')) {
    return 'assets/images/cards/editorial/quais_sao_as_vantagens.jpg';
  }
  if (_containsAny(normalized, ['quem pode'])) {
    return 'assets/images/cards/editorial/quem_pode_usar.jpg';
  }
  if (_containsAny(
          normalized, ['como funciona', 'diu com cobre', 'diu de cobre']) ||
      original.contains('como funciona')) {
    return 'assets/images/cards/editorial/como_funciona_diu_cobre.jpg';
  }
  if (_containsAny(normalized, ['quando pode ser colocado'])) {
    return 'assets/images/cards/editorial/quando_pode_ser_colocado.jpg';
  }
  if (_containsAny(normalized, ['procedimento', 'como e o procedimento'])) {
    return 'assets/images/cards/editorial/como_e_o_procedimento.jpg';
  }
  if (_containsAny(normalized, ['expuls'])) {
    return 'assets/images/cards/editorial/expulsao_diu.jpg';
  }
  if (_containsAny(normalized, ['relacao sexual', 'atrapalha a relacao']) ||
      original.contains('relação sexual')) {
    return 'assets/images/cards/editorial/relacao_sexual_com_diu.jpg';
  }
  if (_containsAny(normalized, [
    'cuidados',
    'atendimento apos a colocacao',
    'atendimentos apos a colocacao',
    'apos a colocacao',
  ])) {
    return 'assets/images/cards/editorial/cuidados_pos_colocacao.jpg';
  }
  if (_containsAny(normalized, ['efeito', 'colateral'])) {
    return 'assets/images/cards/editorial/efeitos_colaterais.jpg';
  }
  if (_containsAny(normalized, ['mito']) &&
      !_containsAny(normalized, ['verdade'])) {
    return 'assets/images/cards/editorial/mitos.png';
  }
  if (_containsAny(normalized, ['verdade']) &&
      !_containsAny(normalized, ['mito'])) {
    return 'assets/images/cards/editorial/verdades.png';
  }
  if (_containsAny(normalized, ['mito', 'verdade'])) {
    return 'assets/images/cards/editorial/verdades_e_mitos.jpg';
  }

  if (_containsAny(normalized, ['periodo fertil', 'fertil'])) {
    return 'assets/images/cards/cycle/periodo_fertil.png';
  }
  if (_containsAny(normalized, ['ovul'])) {
    return 'assets/images/cards/cycle/ovulacao.png';
  }
  if (_containsAny(
      normalized, ['menstruacao prevista', 'proxima menstruacao'])) {
    return 'assets/images/cards/cycle/menstruacao_prevista.png';
  }
  if (_containsAny(normalized, ['ciclo', 'menstru', 'calend'])) {
    return 'assets/images/cards/cycle/ciclo_calendario.png';
  }

  if (_containsAny(normalized, ['colica'])) {
    return 'assets/images/cards/symptoms/colica.png';
  }
  if (_containsAny(normalized, ['sangramento'])) {
    return 'assets/images/cards/symptoms/sangramento_irregular.png';
  }
  if (_containsAny(normalized, ['mal estar'])) {
    return 'assets/images/cards/symptoms/mal_estar.png';
  }
  if (_containsAny(normalized, ['adapt'])) {
    return 'assets/images/cards/symptoms/adaptacao_diu.png';
  }

  if (_containsAny(normalized, ['preventivo', 'papanicolau'])) {
    return 'assets/images/cards/exams/preventivo.png';
  }
  if (_containsAny(normalized, ['transvaginal'])) {
    return 'assets/images/cards/exams/transvaginal.png';
  }
  if (_containsAny(normalized, ['ultrass'])) {
    return 'assets/images/cards/exams/ultrassom.png';
  }
  if (_containsAny(normalized, ['consulta'])) {
    return 'assets/images/cards/exams/consulta_ginecologica.png';
  }
  if (_containsAny(normalized, ['colocacao', 'colocar'])) {
    return 'assets/images/cards/exams/colocacao_diu.png';
  }

  if (_containsAny(normalized, ['pergunte sobre o diu'])) {
    return 'assets/images/cards/resources/pergunte_sobre_o_diu.png';
  }
  if (_containsAny(normalized, ['diu na adolescencia'])) {
    return 'assets/images/cards/resources/diu_na_adolescencia.png';
  }
  if (_containsAny(normalized, ['manual tecnico'])) {
    return 'assets/images/cards/resources/manual_tecnico.png';
  }
  if (_containsAny(normalized, ['desmistificando o diu'])) {
    return 'assets/images/cards/resources/desmistificando_o_diu.png';
  }

  if (_containsAny(normalized, ['meu diu'])) {
    return 'assets/images/cards/sections/meu_diu.png';
  }
  if (normalized == 'sintomas' ||
      _containsAny(normalized, ['como voce esta hoje'])) {
    return 'assets/images/cards/sections/sintomas.png';
  }
  if (normalized == 'exames') {
    return 'assets/images/cards/sections/exames.png';
  }
  if (_containsAny(normalized, ['guias', 'veja mais'])) {
    return 'assets/images/cards/sections/guias.png';
  }
  if (_containsAny(normalized, ['suporte'])) {
    return 'assets/images/cards/sections/suporte.png';
  }
  if (_containsAny(normalized, ['projeto'])) {
    return 'assets/images/cards/sections/projeto.png';
  }
  if (_containsAny(normalized, ['salvos', 'itens salvos'])) {
    return 'assets/images/cards/sections/salvos.png';
  }

  return null;
}

String? _legacyAssetForSeed(String seed) {
  final normalized = _normalizeSeed(seed);

  if (_containsAny(normalized, [
    'ciclo',
    'menstru',
    'calend',
    'fertil',
    'ovul',
    'fluxo',
  ])) {
    return 'assets/images/26.png';
  }

  if (_containsAny(normalized, [
    'efeito',
    'dor',
    'colica',
    'sangramento',
    'expuls',
    'mal estar',
    'adapt',
    'reacao',
  ])) {
    return 'assets/images/29.png';
  }

  if (_containsAny(normalized, [
    'exame',
    'preventivo',
    'transvaginal',
    'ultrass',
    'procedimento',
    'colocacao',
    'colocar',
    'consulta',
    'retirada',
    'remocao',
  ])) {
    return 'assets/images/28.png';
  }

  if (_containsAny(normalized, [
    'projeto',
    'suporte',
    'salvos',
    'parceiro',
    'time',
    'sobre',
  ])) {
    return 'assets/images/25.png';
  }

  if (_containsAny(normalized, [
    'o que e',
    'vantagem',
    'vantagens',
    'vantagen',
    'quem pode',
    'funciona',
    'verdade',
    'mito',
    'relacao sexual',
    'cuidados',
    'cobre',
    'beneficio',
    'informacao',
    'guia',
    'diu',
  ])) {
    return 'assets/images/25.png';
  }

  return null;
}

String _badgeLabelForSeed(String seed) {
  final normalized = _normalizeSeed(seed);

  if (_containsAny(normalized, [
    'ciclo',
    'menstru',
    'calend',
    'fertil',
    'ovul',
  ])) {
    return 'Ciclo e previsão';
  }

  if (_containsAny(normalized, [
    'efeito',
    'colica',
    'dor',
    'sangramento',
    'expuls',
    'mal estar',
  ])) {
    return 'Sintomas e adaptação';
  }

  if (_containsAny(normalized, [
    'exame',
    'preventivo',
    'transvaginal',
    'ultrass',
    'procedimento',
    'colocacao',
    'consulta',
  ])) {
    return 'Consulta e exames';
  }

  if (_containsAny(normalized, [
    'projeto',
    'suporte',
    'salvos',
    'parceiro',
    'time',
  ])) {
    return 'Projeto e apoio';
  }

  return 'Guia DIU';
}

Color _accentColorForSeed(String seed) {
  final normalized = _normalizeSeed(seed);

  if (_containsAny(normalized, [
    'ciclo',
    'menstru',
    'calend',
    'fertil',
    'ovul',
  ])) {
    return const Color(0xFF2E7D9A);
  }

  if (_containsAny(normalized, [
    'efeito',
    'colica',
    'dor',
    'sangramento',
    'expuls',
    'mal estar',
  ])) {
    return const Color(0xFF9E1F5E);
  }

  if (_containsAny(normalized, [
    'exame',
    'preventivo',
    'transvaginal',
    'ultrass',
    'procedimento',
    'consulta',
  ])) {
    return const Color(0xFF5D5AD4);
  }

  return const Color(0xFF9E1F5E);
}

bool _isPhotoAsset(String? assetPath) {
  if (assetPath == null) {
    return false;
  }

  if (assetPath.contains('assets/images/cards/editorial/')) {
    return false;
  }

  if (assetPath.contains('assets/images/cards/')) {
    return true;
  }

  return assetPath.endsWith('25.png') ||
      assetPath.endsWith('26.png') ||
      assetPath.endsWith('28.png') ||
      assetPath.endsWith('29.png');
}

String _normalizeSeed(String value) {
  return value
      .replaceAll('\u00e1', 'a')
      .replaceAll('\u00e0', 'a')
      .replaceAll('\u00e2', 'a')
      .replaceAll('\u00e3', 'a')
      .replaceAll('\u00e4', 'a')
      .replaceAll('\u00e9', 'e')
      .replaceAll('\u00ea', 'e')
      .replaceAll('\u00e8', 'e')
      .replaceAll('\u00eb', 'e')
      .replaceAll('\u00ed', 'i')
      .replaceAll('\u00ec', 'i')
      .replaceAll('\u00ee', 'i')
      .replaceAll('\u00ef', 'i')
      .replaceAll('\u00f3', 'o')
      .replaceAll('\u00f4', 'o')
      .replaceAll('\u00f5', 'o')
      .replaceAll('\u00f2', 'o')
      .replaceAll('\u00f6', 'o')
      .replaceAll('\u00fa', 'u')
      .replaceAll('\u00f9', 'u')
      .replaceAll('\u00fb', 'u')
      .replaceAll('\u00fc', 'u')
      .replaceAll('\u00e7', 'c')
      .toLowerCase()
      .replaceAll('á', 'a')
      .replaceAll('à', 'a')
      .replaceAll('â', 'a')
      .replaceAll('ã', 'a')
      .replaceAll('ä', 'a')
      .replaceAll('é', 'e')
      .replaceAll('ê', 'e')
      .replaceAll('è', 'e')
      .replaceAll('ë', 'e')
      .replaceAll('í', 'i')
      .replaceAll('ì', 'i')
      .replaceAll('î', 'i')
      .replaceAll('ï', 'i')
      .replaceAll('ó', 'o')
      .replaceAll('ô', 'o')
      .replaceAll('õ', 'o')
      .replaceAll('ò', 'o')
      .replaceAll('ö', 'o')
      .replaceAll('ú', 'u')
      .replaceAll('ù', 'u')
      .replaceAll('û', 'u')
      .replaceAll('ü', 'u')
      .replaceAll('ç', 'c')
      .replaceAll('Ã¡', 'a')
      .replaceAll('Ã ', 'a')
      .replaceAll('Ã¢', 'a')
      .replaceAll('Ã£', 'a')
      .replaceAll('Ã¤', 'a')
      .replaceAll('Ã©', 'e')
      .replaceAll('Ãª', 'e')
      .replaceAll('Ã¨', 'e')
      .replaceAll('Ã«', 'e')
      .replaceAll('Ã­', 'i')
      .replaceAll('Ã¬', 'i')
      .replaceAll('Ã®', 'i')
      .replaceAll('Ã¯', 'i')
      .replaceAll('Ã³', 'o')
      .replaceAll('Ã´', 'o')
      .replaceAll('Ãµ', 'o')
      .replaceAll('Ã²', 'o')
      .replaceAll('Ã¶', 'o')
      .replaceAll('Ãº', 'u')
      .replaceAll('Ã¹', 'u')
      .replaceAll('Ã»', 'u')
      .replaceAll('Ã¼', 'u')
      .replaceAll('Ã§', 'c')
      .replaceAll('Ã¡', 'a')
      .replaceAll('Ã ', 'a')
      .replaceAll('Ã¢', 'a')
      .replaceAll('Ã£', 'a')
      .replaceAll('Ã¤', 'a')
      .replaceAll('Ã©', 'e')
      .replaceAll('Ãª', 'e')
      .replaceAll('Ã¨', 'e')
      .replaceAll('Ã«', 'e')
      .replaceAll('Ã­', 'i')
      .replaceAll('Ã¬', 'i')
      .replaceAll('Ã®', 'i')
      .replaceAll('Ã¯', 'i')
      .replaceAll('Ã³', 'o')
      .replaceAll('Ã´', 'o')
      .replaceAll('Ãµ', 'o')
      .replaceAll('Ã²', 'o')
      .replaceAll('Ã¶', 'o')
      .replaceAll('Ãº', 'u')
      .replaceAll('Ã¹', 'u')
      .replaceAll('Ã»', 'u')
      .replaceAll('Ã¼', 'u')
      .replaceAll('Ã§', 'c')
      .replaceAll('Ã¡', 'a')
      .replaceAll('Ã ', 'a')
      .replaceAll('Ã¢', 'a')
      .replaceAll('Ã£', 'a')
      .replaceAll('Ã©', 'e')
      .replaceAll('Ãª', 'e')
      .replaceAll('Ã­', 'i')
      .replaceAll('Ã³', 'o')
      .replaceAll('Ã´', 'o')
      .replaceAll('Ãµ', 'o')
      .replaceAll('Ãº', 'u')
      .replaceAll('Ã§', 'c')
      .replaceAll('Ã¡', 'a')
      .replaceAll('Ã ', 'a')
      .replaceAll('Ã¢', 'a')
      .replaceAll('Ã£', 'a')
      .replaceAll('Ã¤', 'a')
      .replaceAll('Ã©', 'e')
      .replaceAll('Ãª', 'e')
      .replaceAll('Ã¨', 'e')
      .replaceAll('Ã«', 'e')
      .replaceAll('Ã­', 'i')
      .replaceAll('Ã¬', 'i')
      .replaceAll('Ã®', 'i')
      .replaceAll('Ã¯', 'i')
      .replaceAll('Ã³', 'o')
      .replaceAll('Ã´', 'o')
      .replaceAll('Ãµ', 'o')
      .replaceAll('Ã²', 'o')
      .replaceAll('Ã¶', 'o')
      .replaceAll('Ãº', 'u')
      .replaceAll('Ã¹', 'u')
      .replaceAll('Ã»', 'u')
      .replaceAll('Ã¼', 'u')
      .replaceAll('Ã§', 'c')
      .replaceAll('_', ' ')
      .replaceAll(RegExp(r'[?!.:,;()\\-]+'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

bool _containsAny(String value, List<String> needles) {
  return needles.any(value.contains);
}

class DiuInstructionCard extends StatelessWidget {
  const DiuInstructionCard({
    super.key,
    required this.step,
    required this.title,
    required this.description,
    required this.icon,
  });

  final int step;
  final String title;
  final String description;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 520.0),
      padding: const EdgeInsets.all(22.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(28.0),
        border: Border.all(color: Colors.white.withValues(alpha: 0.65)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14B41E65),
            blurRadius: 24.0,
            offset: Offset(0.0, 12.0),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 54.0,
            height: 54.0,
            decoration: BoxDecoration(
              color: const Color(0xFFC8347D),
              borderRadius: BorderRadius.circular(18.0),
            ),
            child: Center(
              child: Text(
                '$step',
                style: theme.titleLarge.override(
                  fontFamily: 'Outfit',
                  color: Colors.white,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: const Color(0xFFC8347D), size: 20.0),
                    const SizedBox(width: 8.0),
                    Expanded(
                      child: Text(
                        title,
                        style: theme.bodyLarge.override(
                          fontFamily: 'Readex Pro',
                          color: const Color(0xFF4A2C3A),
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                Text(
                  description,
                  style: theme.bodyMedium.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF6E5966),
                    letterSpacing: 0.0,
                    lineHeight: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DiuExternalVideoCard extends StatelessWidget {
  const DiuExternalVideoCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.thumbnailUrl,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String thumbnailUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(28.0),
        onTap: onTap,
        child: Ink(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.76),
            borderRadius: BorderRadius.circular(28.0),
            border: Border.all(color: Colors.white.withValues(alpha: 0.7)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x14B41E65),
                blurRadius: 20.0,
                offset: Offset(0.0, 10.0),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(28.0),
                        topRight: Radius.circular(28.0),
                      ),
                      child: Image.network(
                        thumbnailUrl,
                        fit: BoxFit.cover,
                        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                        errorBuilder: (context, error, stackTrace) =>
                            _DiuImageFallback(
                          seed: title,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(28.0),
                          topRight: Radius.circular(28.0),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x22000000),
                            Color(0x66000000),
                          ],
                        ),
                      ),
                    ),
                    Center(
                      child: Container(
                        width: 68.0,
                        height: 68.0,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: Color(0xFFC8347D),
                          size: 38.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.titleMedium.override(
                        fontFamily: 'Readex Pro',
                        color: const Color(0xFF4B2237),
                        fontSize: 18.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      subtitle,
                      style: theme.bodyMedium.override(
                        fontFamily: 'Readex Pro',
                        color: const Color(0xFF705B68),
                        letterSpacing: 0.0,
                        lineHeight: 1.45,
                      ),
                    ),
                    const SizedBox(height: 14.0),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 10.0,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFC8347D),
                        borderRadius: BorderRadius.circular(999.0),
                      ),
                      child: Text(
                        'Assistir no YouTube',
                        style: theme.labelLarge.override(
                          fontFamily: 'Readex Pro',
                          color: Colors.white,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
