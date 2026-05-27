import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) {
    final localizations = Localizations.of<FFLocalizations>(
      context,
      FFLocalizations,
    );
    if (localizations != null) {
      return localizations;
    }

    final fallbackLocale = WidgetsBinding.instance.platformDispatcher.locale;
    final fallbackCode = languages().contains(fallbackLocale.languageCode)
        ? fallbackLocale.languageCode
        : 'pt';
    return FFLocalizations(createLocale(fallbackCode));
  }

  static List<String> languages() => ['pt', 'es'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? ptText = '',
    String? esText = '',
  }) =>
      [ptText, esText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // z_side_support
  {
    'mcf3qzlz': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    'wtrd8vyb': {
      'pt': 'Como podemos te ajudar?',
      'es': 'Como podemos ayudarte?',
    },
    'wzjp20dk': {
      'pt': 'Reportar erro',
      'es': 'Informar error',
    },
    'sx6medwt': {
      'pt': 'Contate-nos',
      'es': 'Contáctenos',
    },
    'jf9u59np': {
      'pt': 'Confira algumas perguntas frequentes',
      'es': 'Consulte algunas preguntas frecuentes',
    },
    'c69gezui': {
      'pt': 'Como salvar um post?',
      'es': '¿Cómo guardar una publicación?',
    },
    '81fum01c': {
      'pt':
          'Aprenda como salvar e acessar seus posts favoritos para acessá-los facilmente depois.',
      'es':
          'Aprenda cómo guardar y acceder a sus publicaciones favoritas para poder acceder a ellas fácilmente más tarde.',
    },
    '1ytvwkj9': {
      'pt': 'Por que criar uma conta?',
      'es': '¿Por qué crear una cuenta?',
    },
    '910o9zli': {
      'pt':
          'Descubra os benefícios de ter uma conta personalizada e de acesso a recursos compartilhados entre os seus dispositivos.',
      'es':
          'Descubra los beneficios de tener una cuenta personalizada y acceso a recursos compartidos en sus dispositivos.',
    },
    'jp3npz8c': {
      'pt': 'Meus dados são compartilhados?',
      'es': '¿Se comparten mis datos?',
    },
    'vhz7la2c': {
      'pt':
          'Entenda como protegemos sua privacidade e mantemos seus dados seguros.',
      'es':
          'Comprenda cómo protegemos su privacidad y mantenemos sus datos seguros.',
    },
    'wvm4ck49': {
      'pt': 'Reportar um bug',
      'es': 'Reportar un error',
    },
    '7nfdxyv2': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // z-side_projeto
  {
    'zjsynnt7': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    's12nj4kf': {
      'pt': 'O Projeto',
      'es': 'El proyecto',
    },
    'vdb4ozvp': {
      'pt': 'Instituições de fomento',
      'es': 'Instituciones de desarrollo',
    },
    'cetj9j5n': {
      'pt':
          'Coordenação de Aperfeiçoamento de Pessoal de Nível Superior - CAPES',
      'es':
          'Coordinación para el Perfeccionamiento del Personal de Educación Superior - CAPES',
    },
    'bf5hqwgi': {
      'pt': 'Conselho Federal de Enfermagem - COFEN',
      'es': 'Consejo Federal de Enfermería - COFEN',
    },
    'ci4sahdg': {
      'pt': 'Afiliações',
      'es': 'Afiliaciones',
    },
    'zwfkbkmj': {
      'pt': 'Escola Superior de Ciências da Saúde - ESCS',
      'es': 'Escuela Superior de Ciencias de la Salud - ESCS',
    },
    '7go8lzuh': {
      'pt': 'Universidade do Distrito Federal - UnDF',
      'es': 'Universidad del Distrito Federal - UnDF',
    },
    'z76qatt4': {
      'pt':
          'Coordenação de Aperfeiçoamento de Pessoal de Nível Superior - CAPES',
      'es':
          'Coordinación para el Perfeccionamiento del Personal de Educación Superior - CAPES',
    },
    '4t6kpod5': {
      'pt': 'Conselho Federal de Enfermagem - COFEN',
      'es': 'Consejo Federal de Enfermería - COFEN',
    },
    'n88vi3lg': {
      'pt': 'Fundação de Ensino e Pesquisa em Ciências de Saúde - FEPECS',
      'es':
          'Fundación para la Docencia y la Investigación en Ciencias de la Salud - FEPECS',
    },
    'fv5a77ug': {
      'pt': 'Escola de Saúde Pública do Distrito Federal - ESPDF',
      'es': 'Escuela de Salud Pública del Distrito Federal - ESPD',
    },
    'bftdt2nw': {
      'pt': 'Sobre o projeto',
      'es': 'Sobre el proyecto',
    },
    'mr0tcac3': {
      'pt':
          'Produto desenvolvido no mestrado de Alany Pereira de Castro com apoio de mestre Débora Aparecida de Oliveira Leão e Profa. Dra. Luciana Melo de Moura, sob orientação da Profa. Dra. Ângela Ferreira Barros no Programa de Pós-Graduação do Mestrado Profissional em Ciências para a Saúde da Fundação de Ensino e Pesquisa em Ciências da Saúde (FEPECS), Brasília, Distrito Federal. Recebeu fomento do Acordo CAPES/COFEN Edital nº 08/2021, processo 23038.004048/2021-06. SEI nº 1573541.\n\nEquipe técnica: Prof. Msc. Antônio Augusto Martins Pereira Júnior e Karoline Rodrigues Costa',
      'es':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
    },
    'u9tvxdqz': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // z-side_savedItems
  {
    'hbtnb9wb': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    'ch7bxu0o': {
      'pt': 'Itens salvos',
      'es': 'Elementos guardados',
    },
    'yzw91eqk': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // z-side_saibaMais
  {
    'hvulflrh': {
      'pt': 'Voltar',
      'es': 'para volver',
    },
    '75178hm8': {
      'pt': 'Veja mais (links externos)',
      'es': 'Ver más (enlaces externos)',
    },
    'vrsglt8n': {
      'pt': '• Vídeos',
      'es': '• Vídeos',
    },
    '2bvlvmcj': {
      'pt':
      'DIU de cobre – Aprenda sobre esse \nmétodo para prevenir a gravidez.',
      'es':
          'DIU de cobre – Infórmese sobre esto \nMétodo para prevenir el embarazo.',
    },
    'ps993e43': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    'xeicmdiq': {
      'pt': 'Animação DIU',
      'es': 'animación del DIU',
    },
    '917x9l8c': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    'b25rz4ex': {
      'pt': 'Animação DIU Catarina',
      'es': 'Animación del DIU Catarina',
    },
    '5d2b8w78': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    '3vj8vvsp': {
      'pt': '• Cartilha para usuárias dos serviços de saúde',
      'es': '• Folleto para usuarios de servicios de salud.',
    },
    'im4oein9': {
      'pt': 'Cartilha para usuárias dos serviços \nde saúde',
      'es': 'Folleto para usuarios del servicio. \nDe salud',
    },
    '7grxfdbh': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    'i47ztdy4': {
      'pt': '• Notícias e reportagens',
      'es': '• Noticias y reportajes',
    },
    '3lb8ytog': {
      'pt': 'Anticoncepcional de longa duração: \nvocê usaria?',
      'es': 'Anticonceptivo de acción prolongada: \nusarías?',
    },
    'w3fblwnu': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    'g7vgswvm': {
      'pt': 'DIU na adolescência? ',
      'es': '¿DIU en la adolescencia?',
    },
    'bg5gba6x': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    '0hendmut': {
      'pt':
          'Ministério da Saúde recomenda \ncolocação do DIU por enfermeiros \nno SUS.',
      'es':
          'Ministerio de Salud recomienda \nColocación del DIU por parte de enfermeras. \nen el SUS.',
    },
    '0i7wujdq': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    'm955umv1': {
      'pt':
          'Inserção de DIU aumenta 38,7% após \nprocedimento ser realizado por \nenfermeiros da rede pública.',
      'es':
          'La inserción del DIU aumenta un 38,7% después \nprocedimiento a realizar por \nenfermeras de la red pública.',
    },
    '24wo29y3': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    'rytx6xb5': {
      'pt': '• Folder',
      'es': '• Carpeta',
    },
    '6l2meyq4': {
      'pt': 'DIU mitos e verdades',
      'es': 'Mitos y verdades del DIU',
    },
    'kjwgjjat': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    'scs5mein': {
      'pt': 'Informações sobre o DIU de cobre',
      'es': 'Información sobre el DIU de cobre',
    },
    'iscwa8sj': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    'k7bji8do': {
      'pt':
          '• Cartilha, manual e capítulo de livro para profissionais de saúde',
      'es':
          '• Folleto, manual y capítulo de libro para profesionales sanitarios.',
    },
    '3gsttt5l': {
      'pt': 'Manual técnico para profissionais \nde saúde',
      'es': 'Manual técnico para profesionales. \nDe salud',
    },
    'znh14r8k': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    'gfe3myo7': {
      'pt': 'Desmistificando o DIU',
      'es': 'Desmitificando el DIU',
    },
    'hl7i1ezq': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    '9sosonbr': {
      'pt': 'Dispositivo intrauterino com cobre',
      'es': 'Dispositivo intrauterino de cobre',
    },
    'ucfb8dm7': {
      'pt': 'Ir',
      'es': 'Ir',
    },
    '9oycl2nd': {
      'pt': '• Animação - informações sobre o DIU\ncom cobre',
      'es': '• Animación: información sobre el DIU\ncon cobre',
    },
    '50v1ovyx': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // a_acesso_adm
  {
    'gi2sx3xx': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    '2wfu4r5t': {
      'pt': 'Acesso de\nAdministrador',
      'es': 'Acceso desde\nAdministrador',
    },
    'fj5cp7d3': {
      'pt': 'CPF',
      'es': 'CPF',
    },
    '5rccfj6v': {
      'pt': 'Senha',
      'es': 'Contraseña',
    },
    'l7nhylai': {
      'pt': 'Campo obrigatório.',
      'es': 'Campo obligatorio.',
    },
    '2385nsvn': {
      'pt': 'Please choose an option from the dropdown',
      'es': 'Por favor elija una opción del menú desplegable',
    },
    'i4d6yy84': {
      'pt': 'Campo obrigatório.',
      'es': 'Campo obligatorio.',
    },
    '9fvxxwn2': {
      'pt': 'Mínimo de 6 (letras, números ou símbolos)',
      'es': 'Mínimo de 6 (letras, números o símbolos)',
    },
    'y5mshndk': {
      'pt': 'Please choose an option from the dropdown',
      'es': 'Por favor elija una opción del menú desplegable',
    },
    '6q2b5x1t': {
      'pt': '',
      'es': '',
    },
    '6ohnswws': {
      'pt': 'ENTRAR',
      'es': 'ENTRAR',
    },
    'hut8pv10': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // c_main
  {
    'bcxzbb5o': {
      'pt': 'Clique aqui para ajustar suas informações!',
      'es': '¡Haz clic aquí para ajustar tu información!',
    },
    'ay558z99': {
      'pt': 'Menstruação prevista para: ',
      'es': 'Menstruación esperada para:',
    },
    '9i0bhpps': {
      'pt': 'Meu DIU • Informações',
      'es': 'Mi DIU • Información',
    },
    'ybnkivg9': {
      'pt': 'Aperte no botão acima para personalizar a sua experência',
      'es': 'Presiona el botón de arriba para personalizar tu experiencia.',
    },
    'anidtsjg': {
      'pt': 'Data de inserção:',
      'es': 'Fecha de inserción:',
    },
    'ja8rsfdn': {
      'pt': 'Data prevista de remoção:',
      'es': 'Fecha prevista de eliminación:',
    },
    'u1k5w222': {
      'pt': 'Fabricante:',
      'es': 'Fabricante:',
    },
    'dmnlhze5': {
      'pt': 'Como eu me sinto hoje?',
      'es': '¿Cómo me siento hoy?',
    },
    '075gaq5p': {
      'pt': 'Registre um\nsintoma',
      'es': 'Registra uno\nsíntoma',
    },
    'zeg4vuyk': {
      'pt': 'Cólica',
      'es': 'Cólico',
    },
    '2c6jmb2j': {
      'pt': 'Sangramento irregular',
      'es': 'Sangrado irregular',
    },
    'yysqdbq2': {
      'pt': 'Mal-estar físico',
      'es': 'Malestar físico',
    },
    'pk34050h': {
      'pt': 'Emocional',
      'es': 'Emocional',
    },
    't2z88mrr': {
      'pt': 'Minhas notificações',
      'es': 'Mis Notificaciones',
    },
    'ggu6cmd8': {
      'pt': 'Adicione uma notificação',
      'es': 'Agregar una notificación',
    },
    '5cdoqzhn': {
      'pt': 'Checar fios',
      'es': 'comprobar los cables',
    },
    '7zvh4797': {
      'pt': 'Consulta',
      'es': 'Consulta',
    },
    'h3eqsyj1': {
      'pt': 'Meus exames',
      'es': 'Mis exámenes',
    },
    'og14d7mm': {
      'pt': 'Outro exame',
      'es': 'Otro examen',
    },
    '4nkhz708': {
      'pt': 'Preventivo',
      'es': 'Preventivo',
    },
    'ftmwc38z': {
      'pt': 'Transvaginal',
      'es': 'transvaginal',
    },
    's96vkwz6': {
      'pt': 'Histórico de registros',
      'es': 'Historial de registros',
    },
    '2plhciz5': {
      'pt': 'Como eu me senti?',
      'es': '¿Cómo me sentí?',
    },
    'eid06mb2': {
      'pt': 'Minhas notificações',
      'es': 'Mis Notificaciones',
    },
    '22imekzj': {
      'pt': 'Meus \nexames',
      'es': 'Mios \nexámenes',
    },
    'f82zdy6e': {
      'pt': 'Veja mais',
      'es': '',
    },
    'g8co80fa': {
      'pt': 'O Projeto',
      'es': '',
    },
    '37revp89': {
      'pt': 'Itens salvos',
      'es': '',
    },
    'ggbuxm4p': {
      'pt': 'Veja mais (links externos)',
      'es': '',
    },
    'nk2p0fic': {
      'pt': 'Suporte',
      'es': '',
    },
    'y4lpu4os': {
      'pt': 'Acesso de administrador',
      'es': '',
    },
    '6fy5e3m4': {
      'pt': 'Sair',
      'es': '',
    },
    'sd02b0dd': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // b_homepage
  {
    't90use9b': {
      'pt': 'Bem-vinda!',
      'es': '¡Bienvenida!',
    },
    '3uz4m2dc': {
      'pt': 'Um guia que informa e conecta você ao seu DIU',
      'es': 'Una guía que te informa y te conecta con tu DIU',
    },
    'zuntqnwm': {
      'pt': '',
      'es': '',
    },
    'fwmc9hvj': {
      'pt': 'ENTRAR',
      'es': 'ENTRAR',
    },
    'xhvu9zv7': {
      'pt': '',
      'es': '',
    },
    '0asmxib3': {
      'pt': 'AUTORES DO PROJETO',
      'es': 'AUTORES DEL PROYECTO',
    },
    'sdxjkcug': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // b_homepage_alternative
  {
    '3ptm842x': {
      'pt': 'Bem-vinda!',
      'es': '¡Bienvenida!',
    },
    'uze5qnuw': {
      'pt': 'Um guia que informa e conecta você ao seu DIU',
      'es': 'Una guía que te informa y te conecta con tu DIU',
    },
    'dduy2pvy': {
      'pt': '',
      'es': '',
    },
    'g6ymt4j5': {
      'pt': 'ENTRAR',
      'es': 'ENTRAR',
    },
    '78u34y3r': {
      'pt': '',
      'es': '',
    },
    'k1oqxfmg': {
      'pt': 'AUTORES DO PROJETO',
      'es': 'AUTORES DEL PROYECTO',
    },
    'rq7rh87p': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // b_change_password
  {
    '71kgc82g': {
      'pt': 'Voltar',
      'es': 'para volver',
    },
    'vtjpu2ab': {
      'pt': 'Preencha o campo abaixo',
      'es': 'Complete el campo a continuación',
    },
    'sxs5b9d3': {
      'pt': 'Email',
      'es': 'Correo electrónico',
    },
    'j2n5d4or': {
      'pt': 'Campo obrigatório.',
      'es': 'Campo obligatorio.',
    },
    'mt3awc0y': {
      'pt': 'Insira um email válido.',
      'es': 'Introduzca un correo electrónico válido.',
    },
    'wi85fmu3': {
      'pt': 'Please choose an option from the dropdown',
      'es': 'Por favor elija una opción del menú desplegable',
    },
    'b1jc51ft': {
      'pt': 'Campo obrigatório',
      'es': 'Campo obligatorio',
    },
    'kjvodw7q': {
      'pt': 'Mínimo de 6 (letras, números ou símbolos)',
      'es': 'Mínimo de 6 (letras, números o símbolos)',
    },
    'gb7nrvld': {
      'pt': 'Please choose an option from the dropdown',
      'es': 'Por favor elija una opción del menú desplegable',
    },
    'hguiwdxj': {
      'pt': '',
      'es': '',
    },
    '7h8mu34x': {
      'pt': 'ENVIAR',
      'es': 'MANDAR',
    },
    '5fu5sq6y': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // b_homepageCredencials
  {
    'pvh03u7x': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    'p36iaszh': {
      'pt': 'Login',
      'es': 'Acceso',
    },
    'g3nochxx': {
      'pt': 'Preencha os campos abaixo',
      'es': 'Complete los campos a continuación',
    },
    'oqvzza9v': {
      'pt': 'Email',
      'es': 'Correo electrónico',
    },
    '8fp8kk82': {
      'pt': 'Senha',
      'es': 'Contraseña',
    },
    'yc3qwtka': {
      'pt': 'Campo obrigatório.',
      'es': 'Campo obligatorio.',
    },
    '1swr597y': {
      'pt': 'Insira um email válido.',
      'es': 'Introduzca un correo electrónico válido.',
    },
    'hf6zwlgc': {
      'pt': 'Please choose an option from the dropdown',
      'es': 'Por favor elija una opción del menú desplegable',
    },
    'cdytjrtx': {
      'pt': 'Campo obrigatório',
      'es': 'Campo obligatorio',
    },
    '2k0ymvu3': {
      'pt': 'Mínimo de 6 (letras, números ou símbolos)',
      'es': 'Mínimo de 6 (letras, números o símbolos)',
    },
    'u7i1xv3a': {
      'pt': 'Please choose an option from the dropdown',
      'es': 'Por favor elija una opción del menú desplegable',
    },
    'pz2c5j2l': {
      'pt': '',
      'es': '',
    },
    '4ktlsx36': {
      'pt': 'ENTRAR',
      'es': 'ENTRAR',
    },
    '555k4vdx': {
      'pt': '',
      'es': '',
    },
    '2z3ejln9': {
      'pt': 'ACESSAR COMO CONVIDADO',
      'es': 'ACCEDE COMO INVITADO',
    },
    'siqvf4i4': {
      'pt': 'Esqueci minha senha',
      'es': 'Olvide mi contraseña',
    },
    'rfnlk32p': {
      'pt': 'Cadastre-se',
      'es': 'Registro',
    },
    'rxp1muh3': {
      'pt': 'Preencha os campos abaixo',
      'es': 'Complete los campos a continuación',
    },
    'rhr4ijdj': {
      'pt': 'Email',
      'es': 'Correo electrónico',
    },
    's8vdgl4z': {
      'pt': 'Senha',
      'es': 'Contraseña',
    },
    'lisprwwt': {
      'pt': 'Confirmar Senha',
      'es': 'Confirmar seña',
    },
    '9fc6wypb': {
      'pt': 'Por que criar uma conta?',
      'es': '¿Por qué crear una cuenta?',
    },
    'n11hqri2': {
      'pt': 'Campo obrigatório.',
      'es': 'Campo obligatorio.',
    },
    'lmm97ied': {
      'pt': 'Insira um email válido.',
      'es': 'Introduzca un correo electrónico válido.',
    },
    'q7rymxyg': {
      'pt': 'Please choose an option from the dropdown',
      'es': 'Por favor elija una opción del menú desplegable',
    },
    't1l0bhlo': {
      'pt': 'Campo obrigatório.',
      'es': 'Campo obligatorio.',
    },
    '9n14aksz': {
      'pt': 'Mínimo de 6 (letras, números ou símbolos)',
      'es': 'Mínimo de 6 (letras, números o símbolos)',
    },
    'cdz4hh1q': {
      'pt': 'Please choose an option from the dropdown',
      'es': 'Por favor elija una opción del menú desplegable',
    },
    'isyn05su': {
      'pt': 'Campo obrigatório.',
      'es': 'Campo obligatorio.',
    },
    'ylwhtvr7': {
      'pt': 'Mínimo de 6 (letras, números ou símbolos)',
      'es': 'Mínimo de 6 (letras, números o símbolos)',
    },
    'kcq233ae': {
      'pt': 'Please choose an option from the dropdown',
      'es': 'Por favor elija una opción del menú desplegable',
    },
    '7jndh8sn': {
      'pt': '',
      'es': '',
    },
    '5yzulix7': {
      'pt': 'CADASTRAR',
      'es': 'REGISTRAR',
    },
    'v3yb6qjv': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // d_aba_info
  {
    'kjblghjw': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    'uc9f6m6t': {
      'pt': 'Modificado em:',
      'es': 'Modificado en:',
    },
    'rcbhcki1': {
      'pt': 'Por:',
      'es': 'Por:',
    },
    '7v517dev': {
      'pt': 'Veja mais',
      'es': '',
    },
    'ib6k9v8i': {
      'pt': 'O Projeto',
      'es': '',
    },
    'bilbzghk': {
      'pt': 'Itens salvos',
      'es': '',
    },
    'lw80tyhp': {
      'pt': 'Veja mais (links externos)',
      'es': '',
    },
    '4790hxn0': {
      'pt': 'Suporte',
      'es': '',
    },
    'ggy12pwc': {
      'pt': 'Acesso de administrador',
      'es': '',
    },
    'n4ep3wio': {
      'pt': 'Sair',
      'es': '',
    },
    'yi6agqoh': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // a_adm_main
  {
    'atb90oge': {
      'pt': 'Clique aqui para ajustar suas informações!',
      'es': '¡Haz clic aquí para ajustar tu información!',
    },
    'ckltf9j2': {
      'pt': 'Meu DIU • Informações',
      'es': 'Mi DIU • Información',
    },
    'dzqzdjks': {
      'pt': 'Data de inserção:',
      'es': 'Fecha de inserción:',
    },
    '7ryr5sw2': {
      'pt': 'XX/XX/XX',
      'es': '',
    },
    'qqui7hjc': {
      'pt': 'Data prevista de remoção:',
      'es': 'Fecha prevista de eliminación:',
    },
    'ztzm1m9o': {
      'pt': 'XX/XX/XX',
      'es': '',
    },
    'galiv1bc': {
      'pt': 'Fabricante:',
      'es': 'Fabricante:',
    },
    'kwb7ewq6': {
      'pt': 'XXXXX',
      'es': '',
    },
    'murv4kyk': {
      'pt': 'Como eu me sinto hoje?',
      'es': '¿Cómo me siento hoy?',
    },
    'es8zak8n': {
      'pt': 'Registre um\nsintoma',
      'es': 'Registra uno\nsíntoma',
    },
    'dzud4t8k': {
      'pt': 'Cólica',
      'es': 'Cólico',
    },
    '2s4eo8um': {
      'pt': 'Sangramento irregular',
      'es': 'Sangrado irregular',
    },
    'olfkzl4k': {
      'pt': 'Mal-estar físico',
      'es': 'Malestar físico',
    },
    'rkjsu3gn': {
      'pt': 'Emocional',
      'es': 'Emocional',
    },
    's8uuccs6': {
      'pt': 'Minhas notificações',
      'es': 'Mis Notificaciones',
    },
    'uocezm4k': {
      'pt': 'Adicione uma notificação',
      'es': 'Agregar una notificación',
    },
    '9uv86cq5': {
      'pt': 'Checar fios',
      'es': 'comprobar los cables',
    },
    'gv110jvg': {
      'pt': 'Consulta',
      'es': 'Consulta',
    },
    'poibrglf': {
      'pt': 'Meus exames',
      'es': 'Mis exámenes',
    },
    'xugm4ruq': {
      'pt': 'Outro exame',
      'es': 'Otro examen',
    },
    'lnpz9cjx': {
      'pt': 'Preventivo',
      'es': 'Preventivo',
    },
    'nda7814b': {
      'pt': 'Transvaginal',
      'es': 'Transvaginal',
    },
    'sag0ficf': {
      'pt': 'Histórico de registros',
      'es': 'Historial de registros',
    },
    'r72jv9vh': {
      'pt': 'Como eu me sinto hoje?',
      'es': '¿Cómo me siento hoy?',
    },
    'hwmt6glw': {
      'pt': 'Minhas notificações',
      'es': 'Mis Notificaciones',
    },
    '4e2cf8b6': {
      'pt': 'Meus \nexames',
      'es': 'Mios \nexámenes',
    },
    '0subzvhm': {
      'pt': 'Veja mais',
      'es': '',
    },
    'a5fjkjpp': {
      'pt': 'Sair',
      'es': '',
    },
    '9krssz7i': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // a_adm_edit_page
  {
    's3sgsoy2': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    'dql2fl8b': {
      'pt': '',
      'es': '',
    },
    '9y0ukda6': {
      'pt': '',
      'es': '',
    },
    'a9ph0xtk': {
      'pt': '',
      'es': '',
    },
    '2xu18jek': {
      'pt': '',
      'es': '',
    },
    'to1pd9qv': {
      'pt': 'SALVAR',
      'es': 'AHORRAR',
    },
    '8v9xziy9': {
      'pt': 'SALVAR',
      'es': 'AHORRAR',
    },
    'b0asbbe5': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // z-side_notific
  {
    'ix96fili': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    's91qomwp': {
      'pt': 'Notificações salvas',
      'es': 'Notificaciones',
    },
    'c5c58r20': {
      'pt': 'Data:',
      'es': 'Fecha:',
    },
    '6h7lbsx1': {
      'pt': 'Horário:',
      'es': 'Tiempo:',
    },
    '45zndkl8': {
      'pt': 'Comentários:',
      'es': 'Comentarios:',
    },
    'wmejl1vs': {
      'pt': 'Autoexame - checar fios',
      'es': 'Autoexamen: comprobar los cables',
    },
    'agw3fmz5': {
      'pt': 'Data:',
      'es': 'Fecha:',
    },
    '65wvnfkf': {
      'pt': 'mensalmente no dia',
      'es': '',
    },
    'pqo37iut': {
      'pt': 'Horário:',
      'es': 'Tiempo:',
    },
    'b3xg9r4l': {
      'pt': 'Comentários:',
      'es': 'Comentarios:',
    },
    'utl3c7le': {
      'pt': 'Consulta',
      'es': 'Consulta',
    },
    'gfj14gyx': {
      'pt': 'Data:',
      'es': 'Fecha:',
    },
    'zogn2c5o': {
      'pt': 'Horário:',
      'es': 'Tiempo:',
    },
    '035ub7rr': {
      'pt': 'Comentários:',
      'es': 'Comentarios:',
    },
    '6jpg5tmz': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // z-side_sintomas
  {
    '8owhuqac': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    '7bhf86ld': {
      'pt': 'Sintomas',
      'es': 'Síntomas',
    },
    'ehjaebka': {
      'pt': 'Data:',
      'es': 'Fecha:',
    },
    '6ccrq7ab': {
      'pt': 'Intensidade:',
      'es': 'Intensidad:',
    },
    'rqduxysf': {
      'pt': 'Comentários:',
      'es': 'Comentarios:',
    },
    'bcmrjaan': {
      'pt': 'Cólica',
      'es': 'Cólico',
    },
    'inswjs42': {
      'pt': 'Intensidade:',
      'es': 'Intensidad:',
    },
    'f133citk': {
      'pt': 'Localização:',
      'es': 'Ubicación:',
    },
    'sgxczq3s': {
      'pt': 'Data:',
      'es': 'Fecha:',
    },
    'sy6vzk72': {
      'pt': 'Comentários:',
      'es': 'Comentarios:',
    },
    'dgxadwuy': {
      'pt': 'Emocional',
      'es': 'Emocional',
    },
    '9dboe620': {
      'pt': 'Como me senti:',
      'es': 'Cómo me sentí:',
    },
    'i2bjzy0u': {
      'pt': 'Data:',
      'es': 'Fecha:',
    },
    '3hnyyaqq': {
      'pt': 'Comentários:',
      'es': 'Comentarios:',
    },
    'r5bmakhw': {
      'pt': 'Mal-estar físico',
      'es': 'Malestar físico',
    },
    '7495lf00': {
      'pt': 'Tipo:',
      'es': 'Tipo:',
    },
    'iq28i0as': {
      'pt': 'Intensidade:',
      'es': 'Intensidad:',
    },
    'mop3ohvk': {
      'pt': 'Data:',
      'es': 'Fecha:',
    },
    'bnv8rlj8': {
      'pt': 'Comentários:',
      'es': 'Comentarios:',
    },
    'hwk881lj': {
      'pt': 'Sangramento irregular',
      'es': 'Sangrado irregular',
    },
    'fx7w0lck': {
      'pt': 'Intensidade:',
      'es': 'Intensidad:',
    },
    'tj9o9pb6': {
      'pt': 'Duração:',
      'es': 'Duración:',
    },
    'gyh0dsk1': {
      'pt': 'Data:',
      'es': 'Fecha:',
    },
    'boor2ljg': {
      'pt': 'Comentários:',
      'es': 'Comentarios:',
    },
    '4l2679b4': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // z-side_exames
  {
    '2s9bq6m0': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    'g13h05cy': {
      'pt': 'Exames',
      'es': 'Exámenes',
    },
    'cr7irby7': {
      'pt': 'Data:',
      'es': 'Fecha:',
    },
    'u28x4p9b': {
      'pt': 'Tipo:',
      'es': 'Tipo:',
    },
    '7nckkry0': {
      'pt': 'Local:',
      'es': 'Local:',
    },
    'yuouny9g': {
      'pt': 'Comentários:',
      'es': 'Comentarios:',
    },
    'euw1vuk0': {
      'pt': 'Outros',
      'es': 'Otros',
    },
    '2dmipuqn': {
      'pt': 'Data:',
      'es': 'Fecha:',
    },
    'pin8fvrt': {
      'pt': 'Local:',
      'es': 'Local:',
    },
    '1wgjpkal': {
      'pt': 'Comentários:',
      'es': 'Comentarios:',
    },
    'abgo3gad': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // z-side_support_howToSave
  {
    '1x1v9j5x': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    'liz8yeib': {
      'pt': 'Como salvar um post?',
      'es': '¿Cómo guardar una publicación?',
    },
    'e447qgnn': {
      'pt':
          'Para salvar um post, basta clicar no ícone de salvar na tela inicial.',
      'es':
          'Para guardar una publicación, simplemente haga clic en el icono de guardar en la pantalla de inicio.',
    },
    'vhgoy14l': {
      'pt': 'Ao entrar na postagem salva, também é possível desmarcá-la.',
      'es':
          'Cuando ingresas a la publicación guardada, también puedes desmarcarla.',
    },
    '5i9spgam': {
      'pt':
          'Para acessar todos os posts salvos, acesse a aba lateral, pelos três traços no canto superior direito, e clique na opção \"Itens salvos\".',
      'es':
          'Para acceder a todas las publicaciones guardadas, acceda a la pestaña lateral, usando las tres líneas en la esquina superior derecha, y haga clic en la opción \"Elementos guardados\".',
    },
    'ubqbd8y5': {
      'pt':
          'Página de acesso das postagens salvas. Também é possível acessar cada postagem por meio dessa página.',
      'es':
          'Acceda a la página para publicaciones guardadas. También puedes acceder a cada publicación a través de esta página.',
    },
    'ptk82kpu': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // z-side_support_whyAccount
  {
    '63fucuf1': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    'el0vkxp0': {
      'pt': 'Por que criar uma conta?',
      'es': '¿Por qué crear una cuenta?',
    },
    '5pjwsdo3': {
      'pt': 'Benefícios de Criar uma Conta',
      'es': 'Beneficios de crear una cuenta',
    },
    'vmy2nmjm': {
      'pt':
          'Criar uma conta no nosso app oferece diversas vantagens que melhoram a sua experiência e a eficácia do uso da plataforma. Aqui estão alguns motivos pelos quais você deve considerar criar uma conta:\n\n• Registro de Dados: Ao criar uma conta, você pode registrar e acompanhar todos os seus dados e históricos de uso, facilitando a consulta e análise das informações.\n\n• Segurança: Seus dados são armazenados de forma segura, e você pode recuperar seu acesso facilmente caso esqueça sua senha.\n\n• Sincronização: A conta permite que você sincronize seus dados entre diferentes dispositivos, garantindo que você tenha acesso às suas informações onde quer que esteja.',
      'es':
          'Crear una cuenta en nuestra aplicación ofrece varias ventajas que mejoran tu experiencia y la efectividad del uso de la plataforma. Aquí hay algunas razones por las que debería considerar crear una cuenta:\n\n• Registro de datos: al crear una cuenta, puede registrar y rastrear todos sus datos e historial de uso, lo que facilita la consulta y el análisis de la información.\n\n• Seguridad: sus datos se almacenan de forma segura y puede recuperar el acceso fácilmente si olvida su contraseña.\n\n• Sincronización: La cuenta le permite sincronizar sus datos entre diferentes dispositivos, asegurando que tenga acceso a su información dondequiera que esté.',
    },
    '2w6yr1qo': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // z-side_support_sharedData
  {
    '8q1rw4nh': {
      'pt': 'Voltar',
      'es': 'Volver',
    },
    '398u0ii8': {
      'pt': 'Meus dados são compartilhados?',
      'es': '¿Se comparten mis datos?',
    },
    'ccyiv91l': {
      'pt': 'Política de Privacidade e Compartilhamento de Dados',
      'es': 'Política de privacidad e intercambio de datos',
    },
    'lwq625y3': {
      'pt':
          'A sua privacidade é nossa prioridade. Entendemos a importância de proteger as informações que você compartilha conosco.\n\n• Não compartilhamos suas informações pessoais com terceiros sem o seu consentimento explícito, exceto quando exigido por lei.\n\n• Uso Interno: Utilizamos seus dados principalmente para melhorar sua experiência no app, oferecendo conteúdos personalizados e funcionalidades aprimoradas.\n\n• Transparência: Você tem o direito de acessar, corrigir ou excluir suas informações pessoais a qualquer momento.',
      'es':
          'Tu privacidad es nuestra prioridad. Entendemos la importancia de proteger la información que comparte con nosotros.\n\n• No compartir sin consentimiento: No compartimos su información personal con terceros sin su consentimiento explícito, excepto cuando lo exija la ley.\n\n• Uso Interno: Utilizamos tus datos principalmente para mejorar tu experiencia en la aplicación, ofreciéndote contenido personalizado y funcionalidades mejoradas.\n\n• Transparencia: Tienes derecho a acceder, rectificar o eliminar tu información personal en cualquier momento.',
    },
    'm5q3pxtt': {
      'pt': 'Home',
      'es': 'Inicio',
    },
  },
  // e_inicial_config
  {
    'wsn6o1ua': {
      'pt': 'Voltar',
      'es': '',
    },
    '6tas7msk': {
      'pt': 'Configuração Inicial',
      'es': '',
    },
    'kf2p7pz6': {
      'pt':
          'Por favor, insira as seguintes informações para personalizar a sua experiência.',
      'es': '',
    },
    '10ajpuce': {
      'pt': 'Quando foi o último dia da sua\nmenstruação?',
      'es': '',
    },
    'ajemlm7l': {
      'pt': 'Quntos dias o seu \nperíodo dura?',
      'es': '',
    },
    '5f46k7uu': {
      'pt': 'Quando o DIU foi colocado?',
      'es': '',
    },
    't0rz3jzt': {
      'pt': 'Qual a data prevista para \nretirá-lo?',
      'es': '',
    },
    '9vaiog4z': {
      'pt': 'Qual o fabricante?',
      'es': '',
    },
    'unvlzgf8': {
      'pt': 'Clique aqui..',
      'es': '',
    },
    'f1aspam8': {
      'pt': 'Salvar',
      'es': '',
    },
    'x04n8tzz': {
      'pt': 'Home',
      'es': '',
    },
  },
  // edit_diu
  {
    'hhdm9bng': {
      'pt': 'Editar informações',
      'es': 'Editar informacion',
    },
    'linzfex0': {
      'pt': 'Quando o DIU foi \ncolocado?',
      'es': '¿Cuándo se insertó el DIU?',
    },
    '375cqme0': {
      'pt': 'Qual a data prevista \npara retirá-lo?',
      'es': 'Cual es la fecha prevista \npara quitarlo?',
    },
    'flycr0b0': {
      'pt': 'Qual o fabricante?',
      'es': '¿Cuál es el fabricante?',
    },
    '0mhw6z3m': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    'ufj2k09r': {
      'pt': 'Salvar',
      'es': 'Ahorrar',
    },
  },
  // colica
  {
    '9klzce6n': {
      'pt': 'Registro de Cólica',
      'es': 'Registro de cólicos',
    },
    'kd1s7zd9': {
      'pt': 'Intensidade da cólica (1 a 5):',
      'es': 'Intensidad de los cólicos (1 a 5):',
    },
    '5z2jouit': {
      'pt': '1 - 🙂',
      'es': '1-🙂',
    },
    'gstz4l5l': {
      'pt': '2 - 😕',
      'es': '2-😕',
    },
    'w446mdxi': {
      'pt': '3 - 😑',
      'es': '3-😑',
    },
    'glr3rbqj': {
      'pt': '4 - 😥',
      'es': '4-😥',
    },
    'fq6wm8eb': {
      'pt': '5 - 😰',
      'es': '5-😰',
    },
    '95o8kwj9': {
      'pt': 'Escolha uma opção',
      'es': 'Elige una opcion',
    },
    'yxa7525u': {
      'pt': 'Search for an item...',
      'es': 'Buscar un artículo...',
    },
    'wx9g4oyt': {
      'pt': 'Localização da dor:',
      'es': 'Ubicación del dolor:',
    },
    'mws3zy58': {
      'pt': 'Abdômen inferior',
      'es': 'Abdomen bajo',
    },
    'w3s60nfi': {
      'pt': 'Região lombar',
      'es': 'Región lumbar',
    },
    'dsea7kkx': {
      'pt': 'Região pélvica',
      'es': 'Región pélvica',
    },
    '4qars3ka': {
      'pt': 'Parte superior do abdômen',
      'es': 'Parte superior del abdomen',
    },
    '98ixrrbb': {
      'pt': 'Região do quadril',
      'es': 'Región de la cadera',
    },
    'b6ny5d47': {
      'pt': 'Coxas',
      'es': 'Muslos',
    },
    'ubntf5om': {
      'pt': 'Região sacral',
      'es': 'región sacra',
    },
    'zws48jfy': {
      'pt': 'Região geniturinária',
      'es': 'Región genitourinaria',
    },
    '8kg7wu4e': {
      'pt': 'Escolha uma opção',
      'es': 'Elige una opcion',
    },
    '5l5nww1w': {
      'pt': 'Search for an item...',
      'es': 'Buscar un artículo...',
    },
    'yp5edroc': {
      'pt': 'Comentários (opcional):',
      'es': 'Comentarios (opcional):',
    },
    'nzubr4mj': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    'ho79dfpv': {
      'pt': 'Salvar',
      'es': '',
    },
  },
  // sangramento
  {
    'iakzzj0s': {
      'pt': 'Registro de \nSangramento Irregular',
      'es': 'Registro de \nSangrado irregular',
    },
    'xetvfidn': {
      'pt': 'Intensidade:',
      'es': 'Intensidad:',
    },
    'fq2jr0zg': {
      'pt': 'Muito leve',
      'es': 'Muy leve',
    },
    '63ipigcq': {
      'pt': 'Leve',
      'es': 'Luz',
    },
    'd0tb064y': {
      'pt': 'Moderada',
      'es': 'Moderado',
    },
    '2x2y6064': {
      'pt': 'Intensa',
      'es': 'Intenso',
    },
    '3lcmbgdj': {
      'pt': 'Muito intensa',
      'es': 'Muy intenso',
    },
    'cz0hp87r': {
      'pt': 'Escolha uma opção',
      'es': 'Elige una opcion',
    },
    'ai46pi5w': {
      'pt': 'Search for an item...',
      'es': 'Buscar un artículo...',
    },
    'xecflx6j': {
      'pt': 'Duração (em dias):',
      'es': 'Duración (en días):',
    },
    'ld7r2dte': {
      'pt': 'Comentários (opcional):',
      'es': 'Comentarios (opcional):',
    },
    '6m88hofd': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    'wp4hi255': {
      'pt': 'Salvar',
      'es': '',
    },
  },
  // malestar
  {
    'bsyoh50h': {
      'pt': 'Registro de Mal-estar Físico',
      'es': 'Registro de malestar físico',
    },
    'ast4hbyh': {
      'pt': 'Tipo de mal-estar:',
      'es': 'Tipo de malestar:',
    },
    '99qj84tl': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    '0s1bqax8': {
      'pt': 'Intensidade (1 a 5):',
      'es': 'Intensidad (1 a 5):',
    },
    '2ssg2yg1': {
      'pt': '1 - 🙂',
      'es': '1-🙂',
    },
    'qkbq2c92': {
      'pt': '2 - 😕',
      'es': '2-😕',
    },
    'h2ig59f7': {
      'pt': '3 - 😑',
      'es': '3-😑',
    },
    'xhwwrlco': {
      'pt': '4 - 😥',
      'es': '4-😥',
    },
    'sy26tcwl': {
      'pt': '5 - 😰',
      'es': '5-😰',
    },
    '1aygfi2x': {
      'pt': 'Escolha uma opção',
      'es': 'Elige una opcion',
    },
    'ips9jjje': {
      'pt': 'Search for an item...',
      'es': 'Buscar un artículo...',
    },
    '908foq7k': {
      'pt': 'Comentários (opcional):',
      'es': 'Comentarios (opcional):',
    },
    '7m2iodyz': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    'qtr6xwm3': {
      'pt': 'Salvar',
      'es': '',
    },
  },
  // emocional
  {
    '6bkmahlx': {
      'pt': 'Registro Emocional',
      'es': 'Registro emocional',
    },
    'wlqf5gk3': {
      'pt': 'Como você se sente:',
      'es': 'Cómo te sientes:',
    },
    '65an81dh': {
      'pt': 'Alegre',
      'es': 'Feliz',
    },
    'rcnp98ha': {
      'pt': 'Triste',
      'es': 'Triste',
    },
    'ycnzxmbp': {
      'pt': 'Ansiosa',
      'es': 'Ansioso',
    },
    'sv3inl75': {
      'pt': 'Irritada',
      'es': 'Enojado',
    },
    '2t6jteqk': {
      'pt': 'Calma',
      'es': 'Calma',
    },
    'ybz0e5d4': {
      'pt': 'Eufórica',
      'es': 'eufórico',
    },
    'gipb3h7l': {
      'pt': 'Deprimida',
      'es': 'Deprimido',
    },
    'g07hszzu': {
      'pt': 'Desmotivada',
      'es': 'Desmotivado',
    },
    'fc850s5i': {
      'pt': 'Confiante',
      'es': 'Confiando',
    },
    'vf1rbn2y': {
      'pt': 'Estressada',
      'es': 'Estresado',
    },
    'tir67hx3': {
      'pt': 'Cansada',
      'es': 'Cansado',
    },
    'i4fvaeho': {
      'pt': 'Escolha uma opção',
      'es': 'Elige una opcion',
    },
    'shf3khsc': {
      'pt': 'Search for an item...',
      'es': 'Buscar un artículo...',
    },
    '56zi32zh': {
      'pt': 'Comentários (opcional):',
      'es': 'Comentarios (opcional):',
    },
    '2fiwp0pp': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    'dw6bbtco': {
      'pt': 'Salvar',
      'es': '',
    },
  },
  // geral_sintoma
  {
    'vposcz0q': {
      'pt': 'Registre um Sintoma',
      'es': 'Registrar un síntoma',
    },
    '3ae45v4u': {
      'pt': 'Qual o sintoma:',
      'es': '¿Cuál es el síntoma?',
    },
    '999cqyab': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    '2hlhyb7v': {
      'pt': 'Intensidade (1 a 5):',
      'es': 'Intensidad (1 a 5):',
    },
    'ubs60g5y': {
      'pt': '1 - 🙂',
      'es': '1-🙂',
    },
    '4vqw2tyc': {
      'pt': '2 - 😕',
      'es': '2-😕',
    },
    'fdytva42': {
      'pt': '3 - 😑',
      'es': '3-😑',
    },
    'obl2kyw7': {
      'pt': '4 - 😥',
      'es': '4-😥',
    },
    '6fh294r7': {
      'pt': '5 - 😰',
      'es': '5-😰',
    },
    'xaelk0lh': {
      'pt': 'Escolha uma opção',
      'es': 'Elige una opcion',
    },
    'w3cqo7w5': {
      'pt': 'Search for an item...',
      'es': 'Buscar un artículo...',
    },
    '7vjrn6v4': {
      'pt': 'Comentários (opcional):',
      'es': 'Comentarios (opcional):',
    },
    'w27cbv9g': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    '40zatjpi': {
      'pt': 'Salvar',
      'es': '',
    },
  },
  // autoexame
  {
    'er1h82rg': {
      'pt': 'Cadastrar Autoexame',
      'es': 'Registrarse Autoexamen',
    },
    'wayx7805': {
      'pt': 'Qual o dia desejado?',
      'es': '¿Cuál es tu día deseado?',
    },
    '97iblb8q': {
      'pt': 'Título:',
      'es': 'Comentarios (opcional):',
    },
    'ofklhgxh': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    'eee8fulk': {
      'pt': 'Comentários (opcional):',
      'es': '',
    },
    'dj1gqgbg': {
      'pt': 'Clique aqui..',
      'es': '',
    },
    'tpibp3bv': {
      'pt': 'Salvar',
      'es': '',
    },
  },
  // consulta
  {
    'd0tmynr8': {
      'pt': 'Cadastrar Consulta',
      'es': 'Registrarse Consulta',
    },
    'arwyolud': {
      'pt': 'Data p/ lembrete:',
      'es': 'Fecha de consulta:',
    },
    '2usaxe0b': {
      'pt': 'Título:',
      'es': 'Comentarios (opcional):',
    },
    'vif68jju': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    '4gqlft3b': {
      'pt': 'Comentários (opcional):',
      'es': '',
    },
    'da4thgkf': {
      'pt': 'Clique aqui..',
      'es': '',
    },
    'l0hd4icn': {
      'pt': 'Salvar',
      'es': '',
    },
  },
  // notific_geral
  {
    '2rroiop4': {
      'pt': 'Adicionar uma Notificação',
      'es': 'Agregar una notificación',
    },
    '2sayjang': {
      'pt': 'Data para lembrete:',
      'es': 'Fecha del recordatorio:',
    },
    'dvs3t6o0': {
      'pt': 'Título:',
      'es': 'Comentarios (opcional):',
    },
    'e741z35l': {
      'pt': 'Clique aqui..',
      'es': '',
    },
    'u9bm2276': {
      'pt': 'Comentários (opcional):',
      'es': '',
    },
    'rbpnlguz': {
      'pt': 'Clique aqui..',
      'es': '',
    },
    'drjl2z1b': {
      'pt': 'Salvar',
      'es': '',
    },
  },
  // info_to_get_in
  {
    'slpb7zyc': {
      'pt': 'É importante realizar o \nacompanhamento do seu DIU!',
      'es': 'Es importante llevar a cabo la \n¡Monitoreando tu DIU!',
    },
    'h0lyzpan': {
      'pt':
          'Por favor, insira as seguintes informações para personalizar a sua experiência.',
      'es':
          'Por favor ingresa la siguiente información para personalizar tu experiencia.',
    },
    'r4ckwmjb': {
      'pt':
          'Em caso de dúvidas, ou para mais esclarecimentos, não hesite em acessar a aba suporte no menu iniciar.',
      'es':
          'Si tienes alguna duda, o quieres más aclaraciones, no dudes en acceder a la pestaña de soporte en el menú inicio.',
    },
    'rl0f00x0': {
      'pt': 'Continuar',
      'es': '',
    },
  },
  // info_why_account
  {
    '8vr2vlxq': {
      'pt': 'Por que criar uma conta?',
      'es': '¿Por qué crear una cuenta?',
    },
    'xui92mf0': {
      'pt':
          'Para garantir o salvamento dos seus dados em diferentes dispositivos, opte por criar uma conta.',
      'es':
          'Para asegurarse de que sus datos se guarden en diferentes dispositivos, elija crear una cuenta.',
    },
    'nwkyedpc': {
      'pt':
          'Seus dados estarão seguros, não os compartilharemos sem o seu consentimento.',
      'es':
          'Tus datos estarán seguros, no los compartiremos sin tu consentimiento.',
    },
  },
  // autores
  {
    'ndj6qbsd': {
      'pt': 'Autores do Projeto',
      'es': 'Autores del proyecto',
    },
    'j0x43qn6': {
      'pt': '• Alany Pereira de Castro',
      'es': '',
    },
    'qogwns03': {
      'pt': '• Ângela Ferreira Barros',
      'es': '',
    },
    'n2a331md': {
      'pt': '• Antônio Augusto Martins Pereira Júnior ',
      'es': '',
    },
    '2bbfjq5f': {
      'pt': '• Débora Aparecida de Oliveira Leão',
      'es': '',
    },
    '03o6wlu1': {
      'pt': '• Karoline Rodrigues Costa ',
      'es': '',
    },
    'esxtyqap': {
      'pt': '• Luciana Melo de Moura',
      'es': '',
    },
  },
  // exame_geral
  {
    'z532euyu': {
      'pt': 'Adicionar um Exame',
      'es': 'Agregar un examen',
    },
    '60tz45js': {
      'pt': 'Data do exame:',
      'es': 'Fecha del examen:',
    },
    '895m180h': {
      'pt': 'Tipo:',
      'es': 'Tipo:',
    },
    'f9nlcffh': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    'js8caghg': {
      'pt': 'Nome do laboratório/clínica:',
      'es': 'Nombre del laboratorio/clínica:',
    },
    '09739j5m': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    'juerquto': {
      'pt': 'Comentários (opcional):',
      'es': 'Comentarios (opcional):',
    },
    'w11gr4jv': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    'z1w8ij4t': {
      'pt': 'Salvar',
      'es': 'Ahorrar',
    },
  },
  // exame_preventivo
  {
    'sswjzo1w': {
      'pt': 'Preventivo (Papanicolau)',
      'es': 'Preventivo (prueba de Papanicolaou)',
    },
    'ix36okzs': {
      'pt': 'Data do exame:',
      'es': 'Fecha del examen:',
    },
    '4fojxiy6': {
      'pt': 'Nome do laboratório/clínica:',
      'es': 'Nombre del laboratorio/clínica:',
    },
    'jzztfue9': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    'fmf1v29j': {
      'pt': 'Comentários (opcional):',
      'es': 'Comentarios (opcional):',
    },
    'yz879uzj': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    '8hhhj5xy': {
      'pt': 'Salvar',
      'es': 'Ahorrar',
    },
  },
  // exame_transvaginal
  {
    '2g7mmgmu': {
      'pt': 'Transvaginal',
      'es': 'Transvaginal',
    },
    'zkozrq0k': {
      'pt': 'Data do exame:',
      'es': 'Fecha del examen:',
    },
    '573k3xze': {
      'pt': 'Nome do laboratório/clínica:',
      'es': 'Nombre del laboratorio/clínica:',
    },
    'i0ujab3j': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    '75ptd8wg': {
      'pt': 'Comentários (opcional):',
      'es': 'Comentarios (opcional):',
    },
    'pjvn80zp': {
      'pt': 'Clique aqui..',
      'es': 'Haga clic aquí..',
    },
    '7zyoa2yp': {
      'pt': 'Salvar',
      'es': 'Ahorrar',
    },
  },
  // permission_notific
  {
    'vy7ynbuv': {
      'pt': 'Permissão de notificação',
      'es': 'Permiso de notificación',
    },
    'usoj1i71': {
      'pt':
          'Para poder receber notificações em seu dispositivo, é necessário permiti-las.',
      'es':
          'Para poder recibir notificaciones en su dispositivo, debe permitirlas.',
    },
    'se81y03u': {
      'pt':
          'Em caso de dúvidas, ou para mais esclarecimentos, não hesite em acessar a aba suporte no menu iniciar.',
      'es':
          'Si tienes alguna duda, o quieres más aclaraciones, no dudes en acceder a la pestaña de soporte en el menú inicio.',
    },
    'krv180qs': {
      'pt': 'Permitir',
      'es': 'Permitir',
    },
  },
  // info_to_adm
  {
    'cmkegoq1': {
      'pt': 'Atenção!',
      'es': '',
    },
    'ky75x0wo': {
      'pt': 'Esta é apenas uma versão de visualização.',
      'es': '',
    },
  },
  // Miscellaneous
  {
    'ggyw217g': {
      'pt': 'Erro: [Credenciais inválidas. Tente novamente.]',
      'es': 'Error: [Credenciales no válidas, inténtelo de nuevo].',
    },
    'hc816p2z': {
      'pt': '[Email de alteração de senha enviado.]',
      'es': '[Correo electrónico de cambio de contraseña enviado].',
    },
    'k9xpcrhm': {
      'pt': '',
      'es': '',
    },
    'wt7cn6vn': {
      'pt': '',
      'es': '',
    },
    '1t7ksu5r': {
      'pt': 'Erro: [As senhas inseridas não coincidem.]',
      'es': 'Error: [Las contraseñas introducidas no coinciden].',
    },
    '69spdgzn': {
      'pt': '',
      'es': '',
    },
    '4tjmlcjo': {
      'pt': '',
      'es': '',
    },
    'xb7kgv3d': {
      'pt': '',
      'es': '',
    },
    'gys6389s': {
      'pt': '',
      'es': '',
    },
    '6568g3at': {
      'pt': 'Erro: [Email já está em uso.]',
      'es': 'Error: [El correo electrónico ya está en uso].',
    },
    'mgm00frf': {
      'pt': 'Erro: [Credenciais inválidas. Tente novamente.]',
      'es': 'Error: [Credenciales no válidas, inténtelo de nuevo].',
    },
    'ppqt91wq': {
      'pt': '',
      'es': '',
    },
    'wfzlc4d8': {
      'pt': '',
      'es': '',
    },
    'fdkxieev': {
      'pt': '',
      'es': '',
    },
    '0xngcrxk': {
      'pt': '',
      'es': '',
    },
    'g5y4r2c0': {
      'pt': '',
      'es': '',
    },
    '3m2gjzrp': {
      'pt': '',
      'es': '',
    },
    '9h2cvljz': {
      'pt': '',
      'es': '',
    },
    '2s2o1spe': {
      'pt': '',
      'es': '',
    },
    'gsfdg5l6': {
      'pt': '',
      'es': '',
    },
    'hrl6w2q0': {
      'pt': '',
      'es': '',
    },
    'j541a51k': {
      'pt': '',
      'es': '',
    },
    'crrb61mf': {
      'pt': '',
      'es': '',
    },
    'ap61g7aw': {
      'pt': '',
      'es': '',
    },
    'w3uatqf0': {
      'pt': '',
      'es': '',
    },
  },
].reduce((a, b) => a..addAll(b));
