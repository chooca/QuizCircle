export interface ReviewPdfItem {
  index: number;
  questionText: string;
  isCorrect: boolean;
  userAnswerLabel?: string | null;
  correctAnswerLabel: string;
  explanation?: string | null;
  pointsEarned: number;
}

export interface ReviewPdfOptions {
  title: string;
  subtitle?: string;
  summaryText?: string;
  fileNamePrefix?: string;
  items: ReviewPdfItem[];
}

/**
 * Normalizes characters that jsPDF's built-in Helvetica (WinAnsi/Latin-1)
 * cannot render cleanly, while keeping German umlauts and common symbols.
 */
function sanitizePdfText(input: string | null | undefined): string {
  if (!input) return '';
  return input
    .replace(/[\u201E\u201C\u201D\u00AB\u00BB]/g, '"')
    .replace(/[\u2018\u2019\u201A]/g, "'")
    .replace(/[\u2013\u2014]/g, '-')
    .replace(/\u2026/g, '...')
    .replace(/\u00A0/g, ' ')
    .replace(/\u2022/g, '-')
    .replace(/[^\x09\x0A\x0D\x20-\x7E\xA0-\xFF\u20AC]/g, '')
    .trim();
}

function buildFileName(prefix: string): string {
  const now = new Date();
  const yyyy = now.getFullYear();
  const mm = String(now.getMonth() + 1).padStart(2, '0');
  const dd = String(now.getDate()).padStart(2, '0');
  const safePrefix = prefix.toLowerCase().replace(/[^a-z0-9-]+/g, '-').replace(/^-|-$/g, '');
  return `${safePrefix || 'quizcircle-review'}-${yyyy}-${mm}-${dd}.pdf`;
}

/**
 * Generates and downloads a formatted A4 PDF of a question review
 * 100% locally in the browser. No files are created or stored on any server.
 */
export async function downloadReviewPdf(options: ReviewPdfOptions): Promise<void> {
  const { jsPDF } = await import('jspdf');
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'a4' });

  const pageWidth = doc.internal.pageSize.getWidth();
  const pageHeight = doc.internal.pageSize.getHeight();
  const marginX = 16;
  const maxWidth = pageWidth - marginX * 2;
  const bottomLimit = pageHeight - 18;

  let y = 18;

  // Header brand bar
  doc.setFillColor(13, 148, 136); // teal-600 (QuizCircle brand)
  doc.rect(0, 0, pageWidth, 8, 'F');

  doc.setFont('helvetica', 'bold');
  doc.setFontSize(18);
  doc.setTextColor(15, 23, 42);
  doc.text('QuizCircle - Fragen-Review', marginX, y);
  y += 7;

  doc.setFont('helvetica', 'bold');
  doc.setFontSize(12);
  doc.setTextColor(13, 148, 136);
  doc.text(sanitizePdfText(options.title), marginX, y);
  y += 5.5;

  const dateStr = new Date().toLocaleDateString('de-DE', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric',
  });
  const metaParts = [dateStr];
  if (options.subtitle) metaParts.push(sanitizePdfText(options.subtitle));
  if (options.summaryText) metaParts.push(sanitizePdfText(options.summaryText));

  doc.setFont('helvetica', 'normal');
  doc.setFontSize(9.5);
  doc.setTextColor(100, 116, 139);
  const metaLines = doc.splitTextToSize(metaParts.join('  -  '), maxWidth) as string[];
  doc.text(metaLines, marginX, y);
  y += metaLines.length * 4.5 + 3;

  doc.setDrawColor(226, 232, 240);
  doc.setLineWidth(0.4);
  doc.line(marginX, y, pageWidth - marginX, y);
  y += 6;

  // Question items
  for (const item of options.items) {
    // Measure status badge width with its exact font
    doc.setFont('helvetica', 'bold');
    doc.setFontSize(8.5);
    const statusLabel = `${item.isCorrect ? 'Richtig' : 'Falsch'}  +${item.pointsEarned} P.`;
    const statusWidth = doc.getTextWidth(statusLabel);

    // Question text: measure with exact 10pt bold font and leave room for the badge
    doc.setFont('helvetica', 'bold');
    doc.setFontSize(10);
    const qMaxWidth = Math.max(60, maxWidth - 8 - statusWidth - 6);
    const qLines = doc.splitTextToSize(
      `${item.index}. ${sanitizePdfText(item.questionText)}`,
      qMaxWidth
    ) as string[];

    // Wrong user answer: measure with exact 9pt normal font
    doc.setFont('helvetica', 'normal');
    doc.setFontSize(9);
    const userLines =
      !item.isCorrect && item.userAnswerLabel
        ? (doc.splitTextToSize(
            `Deine Antwort: ${sanitizePdfText(item.userAnswerLabel)}`,
            maxWidth - 8
          ) as string[])
        : [];

    // Correct answer: measure with exact 9pt bold font
    doc.setFont('helvetica', 'bold');
    doc.setFontSize(9);
    const correctLines = doc.splitTextToSize(
      `Richtig: ${sanitizePdfText(item.correctAnswerLabel)}`,
      maxWidth - 8
    ) as string[];

    // Explanation: measure with exact 8.5pt italic font
    doc.setFont('helvetica', 'italic');
    doc.setFontSize(8.5);
    const explLines = item.explanation
      ? (doc.splitTextToSize(
          `Erklärung: ${sanitizePdfText(item.explanation)}`,
          maxWidth - 8
        ) as string[])
      : [];

    const blockHeight =
      6 +
      qLines.length * 4.8 +
      (userLines.length > 0 ? userLines.length * 4.2 + 1.5 : 0) +
      correctLines.length * 4.2 +
      (explLines.length > 0 ? explLines.length * 4.0 + 2 : 0) +
      6;

    if (y + blockHeight > bottomLimit) {
      doc.addPage();
      doc.setFillColor(13, 148, 136);
      doc.rect(0, 0, pageWidth, 4, 'F');
      y = 16;
    }

    // Subtle card background & status border
    if (item.isCorrect) {
      doc.setFillColor(240, 253, 244); // emerald-50
      doc.setDrawColor(167, 243, 208); // emerald-200
    } else {
      doc.setFillColor(255, 241, 242); // rose-50
      doc.setDrawColor(254, 205, 211); // rose-200
    }
    doc.setLineWidth(0.35);
    doc.roundedRect(marginX, y, maxWidth, blockHeight - 2, 2.5, 2.5, 'FD');

    let curY = y + 5.5;

    // Status + points badge on right
    doc.setFont('helvetica', 'bold');
    doc.setFontSize(8.5);
    if (item.isCorrect) {
      doc.setTextColor(5, 150, 105);
    } else {
      doc.setTextColor(225, 29, 72);
    }
    doc.text(statusLabel, pageWidth - marginX - 4, curY, { align: 'right' });

    // Question text
    doc.setFont('helvetica', 'bold');
    doc.setFontSize(10);
    doc.setTextColor(15, 23, 42);
    doc.text(qLines, marginX + 4, curY);
    curY += qLines.length * 4.8 + 1;

    // Wrong user answer
    if (userLines.length > 0) {
      doc.setFont('helvetica', 'normal');
      doc.setFontSize(9);
      doc.setTextColor(190, 18, 60);
      doc.text(userLines, marginX + 4, curY);
      curY += userLines.length * 4.2 + 1;
    }

    // Correct answer
    doc.setFont('helvetica', 'bold');
    doc.setFontSize(9);
    doc.setTextColor(4, 120, 87);
    doc.text(correctLines, marginX + 4, curY);
    curY += correctLines.length * 4.2 + 1.5;

    // Explanation
    if (explLines.length > 0) {
      doc.setFont('helvetica', 'italic');
      doc.setFontSize(8.5);
      doc.setTextColor(71, 85, 105);
      doc.text(explLines, marginX + 4, curY);
    }

    y += blockHeight + 2.5;
  }

  // Footer with page numbers
  const totalPages = doc.getNumberOfPages();
  for (let p = 1; p <= totalPages; p++) {
    doc.setPage(p);
    doc.setFont('helvetica', 'normal');
    doc.setFontSize(8);
    doc.setTextColor(148, 163, 184);
    doc.text(
      'Lokal im Browser erstellt (nicht auf dem Server gespeichert) - QuizCircle',
      marginX,
      pageHeight - 8
    );
    doc.text(`Seite ${p} von ${totalPages}`, pageWidth - marginX, pageHeight - 8, {
      align: 'right',
    });
  }

  doc.save(buildFileName(options.fileNamePrefix ?? 'quizcircle-fragen-review'));
}
