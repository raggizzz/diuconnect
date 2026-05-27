from __future__ import annotations

import json
import os
import unicodedata
import urllib.error
import urllib.parse
import urllib.request
from datetime import datetime, timezone

API_KEY = "AIzaSyDiO7iji4Tolqn_mr_wdfxYSi36IOc0Np0"
PROJECT_ID = "d-i-u-conecta-5hq7h1"
COLLECTION = "post_content"
EDITOR_LABEL = "Sync PDF DIU ConecTa"
FIREBASE_CLI_CLIENT_ID = (
    "563584335869-fgrhgmd47bqnekij5i8b5pr03ho849e6.apps.googleusercontent.com"
)
FIREBASE_CLI_CLIENT_SECRET = "j9iVZfS8kkCEFUPaAeJV0sAi"

INLINE_IMAGES = {
    "o_que_e": "[IMG:assets/images/cards/o_que_e.png]",
    "vantagens": "[IMG:assets/images/cards/quais_vantagens.png]",
    "aviso_vantagens": "[IMG:assets/images/cards/aviso_importante_vantagens.png]",
    "como_funciona": "[IMG:assets/images/cards/como_funciona.png]",
    "quem_pode": "[IMG:assets/images/cards/quem_pode_usar.png]",
    "quando_colocar": "[IMG:assets/images/cards/quando_pode_ser_colocado.png]",
    "procedimento": "[IMG:assets/images/cards/como_e_procedimento.png]",
    "efeitos": "[IMG:assets/images/cards/tem_efeitos_colaterais.png]",
    "expulsao": "[IMG:assets/images/cards/diu_expulso.png]",
    "relacao": "[IMG:assets/images/cards/atrapalha_relacao.png]",
    "cuidados": "[IMG:assets/images/cards/cuidados_apos_colocacao.png]",
    "atendimento": "[IMG:assets/images/cards/quando_procurar_atendimento.png]",
    "mitos": "[IMG:assets/images/cards/mitos.png]",
    "verdades": "[IMG:assets/images/cards/verdades.png]",
}

OBSOLETE_TITLES = {
    "mitos",
    "verdades",
    "atendimentos apos a colocacao",
    "verdades e mitos sobre diu",
    "mitos e verdades sobre o diu",
}


def normalize(value: str) -> str:
    ascii_text = (
        unicodedata.normalize("NFKD", value)
        .encode("ascii", "ignore")
        .decode("ascii")
    )
    cleaned = "".join(ch if ch.isalnum() else " " for ch in ascii_text.lower())
    return " ".join(cleaned.split())


CONTENT = [
    {
        "title": "O que é?",
        "aliases": ["o que e", "o que e o diu de cobre"],
        "post_index": 1,
        "body1": (
            "O DIU (Dispositivo Intrauterino) de cobre é um método contraceptivo de "
            "longa duração, colocado dentro do útero para prevenir a gravidez.\n\n"
            "É um pequeno dispositivo flexível, em forma de T, que pode permanecer "
            "no útero por até 12 anos.\n\n"
            f"{INLINE_IMAGES['o_que_e']}\n\n"
            "Tem mais de 99% de eficácia na prevenção da gravidez. É reversível, "
            "ou seja, ao retirar o DIU, a pessoa pode engravidar novamente. É "
            "prático, pois não precisa ser usado todos os dias, evitando "
            "esquecimentos. A satisfação com o DIU é de cerca de 80%. O DIU de "
            "cobre é oferecido gratuitamente pelo SUS."
        ),
        "body2": (
            "O DIU não protege contra infecções sexualmente transmissíveis (IST). "
            "Por isso, recomenda-se o uso de preservativo em todas as relações."
        ),
    },
    {
        "title": "Quais são as vantagens?",
        "aliases": ["quais sao as vantagens", "vantagens do diu de cobre"],
        "post_index": 2,
        "body1": (
            "O DIU de cobre não possui hormônios, por isso não causa efeitos em "
            "outras partes do corpo. É uma boa opção para pessoas que não podem "
            "usar métodos hormonais.\n\n"
            "Não é abortivo. Pode ser usado durante a amamentação. Não interfere "
            "na quantidade nem na qualidade do leite materno. Não altera a "
            "fertilidade.\n\n"
            f"{INLINE_IMAGES['vantagens']}\n\n"
            "Não é definitivo. Se a pessoa desejar engravidar, o DIU pode ser "
            "retirado em uma consulta, e a gravidez pode acontecer logo em "
            "seguida. Tem longa duração, podendo permanecer no útero por até 12 "
            "anos, sem necessidade de troca."
        ),
        "body2": (
            "O DIU de cobre apresenta poucos efeitos colaterais. Pode ser usado "
            "por pessoas que nunca engravidaram e por adolescentes. A retirada é "
            "simples e pode ser feita em um serviço de saúde.\n\n"
            f"{INLINE_IMAGES['aviso_vantagens']}\n\n"
            "Aviso importante: o DIU não protege contra IST. Por isso, "
            "recomenda-se o uso de preservativo em todas as relações."
        ),
    },
    {
        "title": "Como funciona o DIU de cobre?",
        "aliases": [
            "como funciona o diu de cobre",
            "como funciona o diu com cobre",
        ],
        "post_index": 3,
        "body1": (
            "O DIU de cobre funciona liberando pequenas quantidades de cobre "
            "dentro do útero. Isso provoca alterações no local que dificultam a "
            "movimentação dos espermatozoides, impedindo que eles encontrem o "
            "óvulo e aconteça a fecundação. Dessa forma, evita a gravidez.\n\n"
            f"{INLINE_IMAGES['como_funciona']}"
        ),
        "body2": (
            "O DIU de cobre começa a agir logo após a colocação e já oferece "
            "proteção imediata contra a gravidez."
        ),
    },
    {
        "title": "Quem pode usar?",
        "aliases": ["quem pode usar"],
        "post_index": 4,
        "body1": (
            "O DIU de cobre pode ser usado pela maioria das mulheres, em "
            "diferentes fases da vida, incluindo adolescentes e aquelas que nunca "
            "engravidaram. É uma opção segura para quem não pode ou não deseja "
            "usar métodos com hormônios, e também pode ser utilizado durante a "
            "amamentação.\n\n"
            f"{INLINE_IMAGES['quem_pode']}"
        ),
        "body2": (
            "O DIU de cobre não é indicado para pessoas que estão grávidas; têm "
            "alterações no formato do útero; estão com infecção na região pélvica "
            "no momento; apresentam sangramento menstrual muito intenso ou "
            "algumas doenças do sangue; têm câncer no colo do útero ou no útero; "
            "ou têm alergia ao cobre. Outras situações podem precisar de "
            "avaliação individual. Por isso, é importante conversar com um "
            "profissional de saúde antes de colocar o DIU."
        ),
    },
    {
        "title": "Quando pode ser colocado?",
        "aliases": ["quando pode ser colocado"],
        "post_index": 5,
        "body1": (
            "O DIU de cobre pode ser colocado em qualquer dia do ciclo "
            "menstrual, em consultas nas Unidades Básicas de Saúde ou em "
            "hospitais, por enfermeiros ou médicos capacitados.\n\n"
            f"{INLINE_IMAGES['quando_colocar']}\n\n"
            "Também pode ser inserido logo após o parto normal, até 10 minutos "
            "após a saída da placenta. Na cesariana, pode ser colocado durante a "
            "cirurgia. Após 48 horas do parto, não é recomendada a inserção. "
            "Nesses casos, é indicado aguardar de 4 a 6 semanas para colocar o "
            "DIU."
        ),
        "body2": (
            "Após um aborto, o DIU pode ser inserido imediatamente, desde que "
            "não haja infecção. Se houver infecção, é necessário tratá-la "
            "primeiro e utilizar outro método contraceptivo durante esse "
            "período.\n\n"
            "O DIU de cobre também pode ser usado como contracepção de "
            "emergência, se colocado em até 5 dias (120 horas) após uma relação "
            "sexual desprotegida."
        ),
    },
    {
        "title": "Como é o procedimento?",
        "aliases": [
            "como e o procedimento",
            "como e o procedimento de colocacao do diu de cobre",
        ],
        "post_index": 6,
        "body1": (
            "O DIU é colocado durante o exame ginecológico, por um profissional "
            "de saúde, em consultório. O procedimento é rápido e dura apenas "
            "alguns minutos.\n\n"
            "A pessoa fica deitada na maca, como em um exame preventivo "
            "(papanicolau). O profissional introduz um espéculo na vagina para "
            "visualizar o colo do útero e, em seguida, coloca o DIU dentro do "
            "útero com um aplicador próprio.\n\n"
            f"{INLINE_IMAGES['procedimento']}"
        ),
        "body2": (
            "Durante a colocação, pode haver desconforto ou cólica. Na maioria "
            "das vezes, a dor é leve a moderada e passageira. Se necessário, "
            "podem ser usados medicamentos para aliviar a dor.\n\n"
            "Após a colocação, algumas pessoas podem sentir cólica, tontura ou "
            "leve mal-estar, mas isso costuma melhorar em pouco tempo. Nos "
            "primeiros dias, é comum ter cólicas e/ou dor na parte baixa do "
            "abdômen, com ou sem sangramento, principalmente na primeira semana."
        ),
    },
    {
        "title": "Efeitos colaterais",
        "aliases": ["efeitos colaterais", "tem efeitos colaterais"],
        "post_index": 7,
        "body1": (
            "O DIU de cobre pode causar alguns efeitos colaterais, mas nem todas "
            "as mulheres apresentam esses sintomas.\n\n"
            f"{INLINE_IMAGES['efeitos']}\n\n"
            "Os mais comuns são: aumento do fluxo menstrual (maior quantidade de "
            "sangue e/ou mais dias de menstruação), cólicas menstruais, "
            "sangramento irregular principalmente nos primeiros meses, e expulsão "
            "do DIU (quando ele sai do lugar sozinho)."
        ),
        "body2": (
            "O aumento do fluxo menstrual e as cólicas são mais comuns nos "
            "primeiros meses de uso e geralmente melhoram com o tempo. Em "
            "algumas mulheres que nunca engravidaram, esses sintomas podem ser "
            "mais intensos."
        ),
    },
    {
        "title": "E se o DIU for expulso?",
        "aliases": [
            "e se o diu for expulso",
            "e se expulsar o diu",
            "expulsao do diu",
        ],
        "post_index": 8,
        "body1": (
            "A expulsão do DIU é pouco comum e acontece em menos de 10% dos "
            "casos. Pode ocorrer com mais frequência quando o DIU é colocado "
            "logo após o parto. A chance de expulsão é menor quando a colocação "
            "é feita durante a cesariana, em comparação ao parto vaginal.\n\n"
            f"{INLINE_IMAGES['expulsao']}"
        ),
        "body2": (
            "Na maioria das vezes, a própria pessoa percebe que o DIU saiu. Se o "
            "DIU for expulso, é importante procurar um serviço de saúde o quanto "
            "antes para evitar uma gravidez, pois a proteção contraceptiva é "
            "interrompida. Um novo DIU pode ser colocado, se a pessoa desejar."
        ),
    },
    {
        "title": "Relação sexual com DIU",
        "aliases": ["relacao sexual com diu", "atrapalha a relacao sexual"],
        "post_index": 9,
        "body1": (
            "Não. A maioria das pessoas relata que o DIU não interfere na vida "
            "sexual.\n\n"
            f"{INLINE_IMAGES['relacao']}"
        ),
        "body2": (
            "Em alguns casos, o fio do DIU pode ser sentido pelo(a) parceiro(a). "
            "Se houver incômodo, é importante procurar um serviço de saúde para "
            "avaliação. O profissional pode ajustar o tamanho do fio ou "
            "verificar a posição do DIU."
        ),
    },
    {
        "title": "Cuidados após colocação",
        "aliases": [
            "cuidados apos colocacao",
            "cuidados apos a colocacao",
            "quando procurar um atendimento",
        ],
        "post_index": 10,
        "body1": (
            "Após colocar o DIU, é importante retornar ao serviço de saúde entre "
            "30 e 45 dias para verificar se ele está na posição correta e tirar "
            "dúvidas. Não há restrição para as atividades do dia a dia.\n\n"
            f"{INLINE_IMAGES['cuidados']}\n\n"
            "O DIU de cobre começa a funcionar logo após a inserção, não sendo "
            "necessário usar outro método para evitar a gravidez. A camisinha "
            "deve ser usada para prevenir infecções sexualmente transmissíveis "
            "(IST)."
        ),
        "body2": (
            "Quando procurar um atendimento?\n\n"
            "Procure um serviço de saúde o mais breve possível se apresentar "
            "algum dos seguintes sinais:\n\n"
            f"{INLINE_IMAGES['atendimento']}\n\n"
            "Dor durante a relação sexual.\n"
            "Corrimento vaginal com pus e/ou com mau cheiro.\n"
            "Sangramento intenso.\n"
            "Febre.\n"
            "Dor abdominal forte ou que não melhora.\n"
            "Não conseguir sentir o fio do DIU ou suspeitar que ele saiu do "
            "lugar.\n\n"
            "Esses sinais podem indicar alguma alteração e precisam de avaliação "
            "por um profissional de saúde."
        ),
    },
    {
        "title": "Mitos sobre o DIU de cobre",
        "aliases": [
            "mitos sobre o diu de cobre",
            "mitos sobre diu",
            "mitos do diu de cobre",
        ],
        "post_index": 11,
        "body1": (
            f"{INLINE_IMAGES['mitos']}\n\n"
            "Não é verdade que o DIU é abortivo.\n"
            "Não é verdade que o DIU causa câncer.\n"
            "Não é verdade que o DIU causa infertilidade.\n"
            "Não é verdade que o DIU não é eficaz.\n"
            "Não é verdade que o DIU atrapalha a relação sexual.\n"
            "Não é verdade que o DIU não pode ser usado por adolescentes.\n"
            "Não é verdade que o DIU só pode ser usado por quem já teve filhos.\n"
            "Não é verdade que o DIU causa ganho de peso ou alterações na pele.\n"
            "Não é verdade que o DIU causa infecções."
        ),
        "body2": "",
    },
    {
        "title": "Verdades sobre o DIU de cobre",
        "aliases": [
            "verdades sobre o diu de cobre",
            "verdades sobre diu",
            "verdades do diu de cobre",
        ],
        "post_index": 12,
        "body1": (
            f"{INLINE_IMAGES['verdades']}\n\n"
            "O DIU de cobre age no útero, dificultando o encontro do "
            "espermatozoide com o óvulo e, assim, evita a fecundação.\n"
            "O DIU não causa câncer.\n"
            "O DIU não interfere na fertilidade. Se a pessoa desejar "
            "engravidar, basta retirá-lo, e a fertilidade retorna "
            "rapidamente.\n"
            "Tem mais de 99% de eficácia na prevenção da gravidez.\n"
            "A pessoa que usa DIU pode utilizar coletor menstrual normalmente.\n"
            "É tão eficaz quanto métodos definitivos, como a laqueadura e a "
            "vasectomia, com a vantagem de ser reversível.\n"
            "O DIU não é percebido durante a relação sexual, pois fica dentro do "
            "útero.\n"
            "Pode ser usado por mulheres de diferentes idades, incluindo "
            "adolescentes.\n"
            "Pode ser usado por mulheres que nunca tiveram filhos.\n"
            "O DIU de cobre não possui hormônios e não causa alterações no peso "
            "ou na pele.\n"
            "Pode ser usado por pessoas com doenças crônicas como hipertensão, "
            "diabetes e doenças cardiovasculares, e não impede a realização de "
            "exames, como a ressonância magnética."
        ),
        "body2": "",
    },
]


def require_env(name: str) -> str:
    value = os.getenv(name, "").strip()
    if not value:
        raise SystemExit(f"Missing required environment variable: {name}")
    return value


def http_json(
    url: str,
    method: str = "GET",
    token: str | None = None,
    payload: dict | None = None,
) -> dict:
    body = None if payload is None else json.dumps(payload).encode("utf-8")
    headers = {"Content-Type": "application/json"}
    if token:
        headers["Authorization"] = f"Bearer {token}"
    request = urllib.request.Request(url, data=body, headers=headers, method=method)
    try:
        with urllib.request.urlopen(request) as response:
            data = response.read().decode("utf-8")
            return json.loads(data) if data else {}
    except urllib.error.HTTPError as exc:
        detail = exc.read().decode("utf-8", errors="replace")
        raise SystemExit(f"{method} {url} failed: {exc.code} {detail}") from exc


def sign_in(email: str, password: str) -> str:
    url = (
        "https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?"
        + urllib.parse.urlencode({"key": API_KEY})
    )
    payload = {
        "email": email,
        "password": password,
        "returnSecureToken": True,
    }
    response = http_json(url, method="POST", payload=payload)
    token = response.get("idToken", "").strip()
    if not token:
        raise SystemExit("Firebase login succeeded without idToken.")
    return token


def exchange_refresh_token(refresh_token: str) -> str:
    payload = urllib.parse.urlencode(
        {
            "client_id": FIREBASE_CLI_CLIENT_ID,
            "client_secret": FIREBASE_CLI_CLIENT_SECRET,
            "refresh_token": refresh_token,
            "grant_type": "refresh_token",
        }
    ).encode("utf-8")
    request = urllib.request.Request(
        "https://oauth2.googleapis.com/token",
        data=payload,
        headers={"Content-Type": "application/x-www-form-urlencoded"},
        method="POST",
    )
    try:
        with urllib.request.urlopen(request) as response:
            data = json.loads(response.read().decode("utf-8"))
    except urllib.error.HTTPError as exc:
        detail = exc.read().decode("utf-8", errors="replace")
        raise SystemExit(
            f"Refresh token exchange failed: {exc.code} {detail}"
        ) from exc

    token = data.get("access_token", "").strip()
    if not token:
        raise SystemExit("Refresh token exchange succeeded without access token.")
    return token


def firestore_fields(entry: dict) -> dict:
    timestamp = datetime.now(timezone.utc).isoformat().replace("+00:00", "Z")
    return {
        "fields": {
            "Title": {"stringValue": entry["title"]},
            "Body1": {"stringValue": entry["body1"]},
            "Body2": {"stringValue": entry["body2"]},
            "PostIndex": {"integerValue": str(entry["post_index"])},
            "editTime": {"timestampValue": timestamp},
            "personWhoEdited": {"stringValue": EDITOR_LABEL},
        }
    }


def document_title(document: dict) -> str:
    return (
        document.get("fields", {})
        .get("Title", {})
        .get("stringValue", "")
        .strip()
    )


def slugify(value: str) -> str:
    return normalize(value).replace(" ", "_")


def fetch_existing_documents(token: str) -> dict[str, dict]:
    url = (
        f"https://firestore.googleapis.com/v1/projects/{PROJECT_ID}/databases/"
        f"(default)/documents/{COLLECTION}?pageSize=200"
    )
    response = http_json(url, token=token)
    documents = response.get("documents", [])
    return {
        normalize(document_title(doc)): doc
        for doc in documents
        if document_title(doc)
    }


def patch_document(token: str, doc_name: str, entry: dict) -> None:
    params = urllib.parse.urlencode(
        [
            ("updateMask.fieldPaths", "Title"),
            ("updateMask.fieldPaths", "Body1"),
            ("updateMask.fieldPaths", "Body2"),
            ("updateMask.fieldPaths", "PostIndex"),
            ("updateMask.fieldPaths", "editTime"),
            ("updateMask.fieldPaths", "personWhoEdited"),
        ]
    )
    url = f"https://firestore.googleapis.com/v1/{doc_name}?{params}"
    http_json(url, method="PATCH", token=token, payload=firestore_fields(entry))


def create_document(token: str, entry: dict) -> None:
    params = urllib.parse.urlencode({"documentId": slugify(entry["title"])})
    url = (
        f"https://firestore.googleapis.com/v1/projects/{PROJECT_ID}/databases/"
        f"(default)/documents/{COLLECTION}?{params}"
    )
    http_json(url, method="POST", token=token, payload=firestore_fields(entry))


def delete_document(token: str, doc_name: str) -> None:
    url = f"https://firestore.googleapis.com/v1/{doc_name}"
    http_json(url, method="DELETE", token=token)


def find_matching_document(existing: dict[str, dict], entry: dict) -> dict | None:
    candidates = [normalize(entry["title"]), *entry.get("aliases", [])]
    for candidate in candidates:
        match = existing.get(normalize(candidate))
        if match is not None:
            return match
    return None


def main() -> None:
    token = os.getenv("FIREBASE_ACCESS_TOKEN", "").strip()
    if not token:
        refresh_token = os.getenv("FIREBASE_REFRESH_TOKEN", "").strip()
        if refresh_token:
            token = exchange_refresh_token(refresh_token)
        else:
            email = require_env("FIREBASE_ADMIN_EMAIL")
            password = require_env("FIREBASE_ADMIN_PASSWORD")
            token = sign_in(email, password)
    existing = fetch_existing_documents(token)

    removed = 0
    for normalized_title, document in list(existing.items()):
        if normalized_title in OBSOLETE_TITLES:
            delete_document(token, document["name"])
            existing.pop(normalized_title, None)
            removed += 1

    updated = 0
    created = 0
    for entry in CONTENT:
        match = find_matching_document(existing, entry)
        if match is not None:
            patch_document(token, match["name"], entry)
            updated += 1
            print(f"updated: {entry['title']}")
        else:
            create_document(token, entry)
            created += 1
            print(f"created: {entry['title']}")

    print(f"done: updated={updated} created={created} removed={removed}")


if __name__ == "__main__":
    main()
