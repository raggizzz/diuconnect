import '/components/autores/autores_widget.dart';
import '/components/landing_screen.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'b_homepage_alternative_model.dart';
export 'b_homepage_alternative_model.dart';

class BHomepageAlternativeWidget extends StatefulWidget {
  const BHomepageAlternativeWidget({super.key});

  @override
  State<BHomepageAlternativeWidget> createState() =>
      _BHomepageAlternativeWidgetState();
}

class _BHomepageAlternativeWidgetState
    extends State<BHomepageAlternativeWidget> {
  late BHomepageAlternativeModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BHomepageAlternativeModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Future<void> _showAuthorsDialog() async {
    await showDialog(
      barrierColor: const Color(0x6C14181B),
      context: context,
      builder: (dialogContext) {
        final size = MediaQuery.sizeOf(dialogContext);

        return Dialog(
          elevation: 0,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 18.0,
            vertical: 24.0,
          ),
          backgroundColor: Colors.transparent,
          alignment: const AlignmentDirectional(0.0, 0.0)
              .resolve(Directionality.of(context)),
          child: GestureDetector(
            onTap: () {
              FocusScope.of(dialogContext).unfocus();
              FocusManager.instance.primaryFocus?.unfocus();
            },
            child: SizedBox(
              height: size.height * 0.48,
              width: size.width < 420.0 ? size.width - 36.0 : 320.0,
              child: const AutoresWidget(),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return LandingScreen(
      title: 'Sua conta esta pronta para continuar.',
      subtitle:
          'Volte para o acompanhamento principal com uma entrada mais clara, mais bonita e com a identidade do projeto mais bem apresentada.',
      primaryLabel: FFLocalizations.of(context).getText(
        'g6ymt4j5' /* ENTRAR */,
      ),
      secondaryLabel: FFLocalizations.of(context).getText(
        'k1oqxfmg' /* AUTORES DO PROJETO */,
      ),
      onPrimaryTap: () => context.pushNamed('c_main'),
      onSecondaryTap: _showAuthorsDialog,
    );
  }
}
