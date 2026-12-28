import type {
  AdminQuestion,
  AnswerOption,
  DifficultyKey,
  ImportQuestionDraft,
  OptInUser,
} from '../types';

export interface ParsedImportResult {
  items: ImportQuestionDraft[];
  errors: string[];
  delimiter?: string;
}

const SAMPLE_CSV = `thema;frage;antwort_a;antwort_b;antwort_c;antwort_d;richtig;schwierigkeit;erklaerung
Allgemeinwissen;Wie heißt die Hauptstadt von Österreich?;Graz;Salzburg;Wien;Linz;C;easy;Wien ist mit rund zwei Millionen Einwohnern die Hauptstadt Österreichs.
Wissenschaft;Wie lautet das chemische Symbol für Eisen?;Ei;Fe;Ir;In;B;medium;Fe leitet sich vom lateinischen Wort „ferrum“ ab.
Film & Serien;Welcher Regisseur drehte „Inception“?;Christopher Nolan;Denis Villeneuve;Ridley Scott;James Cameron;A;medium;Der Science-Fiction-Thriller erschien im Jahr 2010.
Alltag & Kurioses;Wie viele Tasten hat ein klassisches Konzertklavier?;76;82;88;92;C;hard;Standardmäßig besitzt ein Klavier 52 weiße und 36 schwarze Tasten.`;

function normalizeDifficulty(raw: string): DifficultyKey {
  const val = raw.trim().toLowerCase();
  if (val === 'easy' || val === 'leicht' || val === '1' || val === 'einfach') return 'easy';
  if (val === 'hard' || val === 'schwer' || val === '3' || val === 'schwierig') return 'hard';
  return 'medium';
}

function normalizeCorrectOption(raw: string): AnswerOption | null {
  const val = raw.trim().toUpperCase();
  if (['A', 'B', 'C', 'D'].includes(val)) return val as AnswerOption;
  if (val === '1') return 'A';
  if (val === '2') return 'B';
  if (val === '3') return 'C';
  if (val === '4') return 'D';
  return null;
}

function detectDelimiter(headerLine: string): ';' | ',' {
  const semicolons = (headerLine.match(/;/g) ?? []).length;
  const commas = (headerLine.match(/,/g) ?? []).length;
  return semicolons >= commas ? ';' : ',';
}

function parseCsvLine(line: string, delimiter: string): string[] {
  const result: string[] = [];
  let current = '';
  let inQuotes = false;

  for (let i = 0; i < line.length; i++) {
    const ch = line[i];
    if (ch === '"') {
      if (inQuotes && line[i + 1] === '"') {
        current += '"';
        i++;
      } else {
        inQuotes = !inQuotes;
      }
    } else if (ch === delimiter && !inQuotes) {
      result.push(current.trim());
      current = '';
    } else {
      current += ch;
    }
  }
  result.push(current.trim());
  return result;
}

function mapHeaderIndex(headers: string[]): Record<string, number> {
  const norm = headers.map((h) =>
    h
      .trim()
      .toLowerCase()
      .replace(/^\uFEFF/, '')
      .replace(/ä/g, 'ae')
      .replace(/ö/g, 'oe')
      .replace(/ü/g, 'ue')
      .replace(/ß/g, 'ss')
  );

  const find = (candidates: string[]) => norm.findIndex((h) => candidates.includes(h));

  return {
    topic: find(['thema', 'topic', 'topic_name', 'kategorie', 'category']),
    question: find(['frage', 'fragetext', 'question', 'question_text']),
    a: find(['antwort_a', 'option_a', 'a']),
    b: find(['antwort_b', 'option_b', 'b']),
    c: find(['antwort_c', 'option_c', 'c']),
    d: find(['antwort_d', 'option_d', 'd']),
    correct: find(['richtig', 'korrekt', 'correct', 'correct_option', 'loesung']),
    difficulty: find(['schwierigkeit', 'difficulty', 'level', 'stufe']),
    explanation: find(['erklaerung', 'explanation', 'hinweis', 'note']),
  };
}

export function parseQuestionsCsv(content: string): ParsedImportResult {
  const cleanContent = content.replace(/^\uFEFF/, '').replace(/\r\n/g, '\n').replace(/\r/g, '\n');
  const lines = cleanContent.split('\n').filter((l) => l.trim().length > 0);
  if (lines.length < 2) {
    return {
      items: [],
      errors: ['Die CSV-Datei muss eine Kopfzeile und mindestens eine Datenzeile enthalten.'],
    };
  }

  const delimiter = detectDelimiter(lines[0]);
  const headers = parseCsvLine(lines[0], delimiter);
  const idx = mapHeaderIndex(headers);

  const items: ImportQuestionDraft[] = [];
  const errors: string[] = [];

  const requiredCols = ['topic', 'question', 'a', 'b', 'c', 'd', 'correct'] as const;
  const missingCols = requiredCols.filter((key) => idx[key] === -1);
  if (missingCols.length > 0) {
    return {
      items: [],
      errors: [
        `Fehlende Spalten in der Kopfzeile: ${missingCols.join(', ')}. Nutze am besten die Muster-CSV.`,
      ],
      delimiter,
    };
  }

  for (let i = 1; i < lines.length; i++) {
    const cols = parseCsvLine(lines[i], delimiter);
    const lineNum = i + 1;

    const topicName = cols[idx.topic]?.trim() ?? '';
    const questionText = cols[idx.question]?.trim() ?? '';
    const optionA = cols[idx.a]?.trim() ?? '';
    const optionB = cols[idx.b]?.trim() ?? '';
    const optionC = cols[idx.c]?.trim() ?? '';
    const optionD = cols[idx.d]?.trim() ?? '';
    const correctRaw = cols[idx.correct] ?? '';
    const correct = normalizeCorrectOption(correctRaw);
    const difficulty = normalizeDifficulty(idx.difficulty >= 0 ? cols[idx.difficulty] ?? '' : 'medium');
    const explanation = idx.explanation >= 0 ? cols[idx.explanation]?.trim() ?? '' : '';

    if (!topicName || !questionText || !optionA || !optionB || !optionC || !optionD) {
      errors.push(`Zeile ${lineNum}: Unvollständige Pflichtfelder (Thema, Frage oder Antworten fehlen).`);
      continue;
    }
    if (!correct) {
      errors.push(`Zeile ${lineNum}: Ungültige korrekte Antwort „${correctRaw}“ (erlaubt: A, B, C, D).`);
      continue;
    }

    items.push({
      topic_name: topicName,
      question_text: questionText,
      option_a: optionA,
      option_b: optionB,
      option_c: optionC,
      option_d: optionD,
      correct_option: correct,
      difficulty,
      explanation: explanation || undefined,
    });
  }

  return { items, errors, delimiter };
}

export function parseQuestionsJson(content: string): ParsedImportResult {
  let raw: unknown;
  try {
    raw = JSON.parse(content.replace(/^\uFEFF/, ''));
  } catch {
    return { items: [], errors: ['Die JSON-Datei konnte nicht gelesen werden (ungültige Syntax).'] };
  }

  if (!Array.isArray(raw)) {
    return { items: [], errors: ['Das JSON-Format muss ein Array aus Frage-Objekten sein.'] };
  }

  const items: ImportQuestionDraft[] = [];
  const errors: string[] = [];

  raw.forEach((entry, index) => {
    const row = entry as Record<string, unknown>;
    const rowNum = index + 1;
    const topicName = String(row.topic_name ?? row.thema ?? row.topic ?? '').trim();
    const questionText = String(row.question_text ?? row.frage ?? row.question ?? '').trim();
    const optionA = String(row.option_a ?? row.antwort_a ?? row.a ?? '').trim();
    const optionB = String(row.option_b ?? row.antwort_b ?? row.b ?? '').trim();
    const optionC = String(row.option_c ?? row.antwort_c ?? row.c ?? '').trim();
    const optionD = String(row.option_d ?? row.antwort_d ?? row.d ?? '').trim();
    const correctRaw = String(row.correct_option ?? row.richtig ?? row.correct ?? '');
    const correct = normalizeCorrectOption(correctRaw);
    const difficulty = normalizeDifficulty(String(row.difficulty ?? row.schwierigkeit ?? 'medium'));
    const explanation = String(row.explanation ?? row.erklaerung ?? '').trim();

    if (!topicName || !questionText || !optionA || !optionB || !optionC || !optionD) {
      errors.push(`Eintrag ${rowNum}: Unvollständige Pflichtfelder.`);
      return;
    }
    if (!correct) {
      errors.push(`Eintrag ${rowNum}: Ungültige korrekte Antwort „${correctRaw}“.`);
      return;
    }

    items.push({
      topic_name: topicName,
      question_text: questionText,
      option_a: optionA,
      option_b: optionB,
      option_c: optionC,
      option_d: optionD,
      correct_option: correct,
      difficulty,
      explanation: explanation || undefined,
    });
  });

  return { items, errors };
}

function triggerUtf8Download(filename: string, content: string): void {
  // UTF-8 BOM ensures Excel opens German umlauts properly
  const blob = new Blob(['\uFEFF' + content], { type: 'text/csv;charset=utf-8;' });
  const url = URL.createObjectURL(blob);
  const link = document.createElement('a');
  link.href = url;
  link.download = filename;
  document.body.appendChild(link);
  link.click();
  document.body.removeChild(link);
  URL.revokeObjectURL(url);
}

export function downloadSampleCsv(): void {
  triggerUtf8Download('muster-quizfragen.csv', SAMPLE_CSV);
}

function sanitizeCsvFormula(value: string, includeLeadingMinus = false): string {
  const re = includeLeadingMinus ? /^[=+\-@\t\r]/ : /^[=+@\t\r]/;
  return re.test(value) ? `'${value}` : value;
}

export function downloadOptInUsersCsv(users: OptInUser[]): void {
  const escapeCsv = (value: string) => {
    const safe = sanitizeCsvFormula(value, true);
    const clean = safe.replace(/"/g, '""');
    return /[;"\n]/.test(clean) ? `"${clean}"` : clean;
  };
  const optInOnly = users.filter((u) => u.email_opt_in && u.email);
  const header = 'Spielername;E-Mail;Opt-in;Registriert am';
  const rows = optInOnly.map((u) =>
    [
      escapeCsv(u.name),
      escapeCsv(u.email ?? ''),
      'Ja',
      escapeCsv(new Date(u.created_at).toLocaleString('de-DE')),
    ].join(';')
  );
  triggerUtf8Download('quizcircle-email-opt-in.csv', [header, ...rows].join('\n'));
}

function getBackupDateStamp(): string {
  const now = new Date();
  const y = now.getFullYear();
  const m = String(now.getMonth() + 1).padStart(2, '0');
  const d = String(now.getDate()).padStart(2, '0');
  return `${y}-${m}-${d}`;
}

export function downloadQuestionsCsvBackup(questions: AdminQuestion[]): void {
  const escapeCsv = (value: string) => {
    const singleLine = value.replace(/\r?\n/g, ' ');
    const safe = sanitizeCsvFormula(singleLine, false);
    const clean = safe.replace(/"/g, '""');
    return /[;"\n]/.test(clean) ? `"${clean}"` : clean;
  };

  const header =
    'thema;frage;antwort_a;antwort_b;antwort_c;antwort_d;richtig;schwierigkeit;erklaerung';
  const rows = questions.map((q) =>
    [
      escapeCsv(q.topic_name),
      escapeCsv(q.question_text),
      escapeCsv(q.option_a),
      escapeCsv(q.option_b),
      escapeCsv(q.option_c),
      escapeCsv(q.option_d),
      q.correct_option,
      q.difficulty,
      escapeCsv(q.explanation ?? ''),
    ].join(';')
  );

  triggerUtf8Download(
    `quizcircle-fragen-backup-${getBackupDateStamp()}.csv`,
    [header, ...rows].join('\n')
  );
}

export function downloadQuestionsJsonBackup(questions: AdminQuestion[]): void {
  const exportData = questions.map((q) => ({
    topic_name: q.topic_name,
    question_text: q.question_text,
    option_a: q.option_a,
    option_b: q.option_b,
    option_c: q.option_c,
    option_d: q.option_d,
    correct_option: q.correct_option,
    difficulty: q.difficulty,
    explanation: q.explanation ?? '',
  }));

  const blob = new Blob([JSON.stringify(exportData, null, 2)], {
    type: 'application/json;charset=utf-8;',
  });
  const url = URL.createObjectURL(blob);
  const link = document.createElement('a');
  link.href = url;
  link.download = `quizcircle-fragen-backup-${getBackupDateStamp()}.json`;
  document.body.appendChild(link);
  link.click();
  document.body.removeChild(link);
  URL.revokeObjectURL(url);
}
