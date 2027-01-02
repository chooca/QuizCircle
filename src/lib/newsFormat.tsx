import React from 'react';

export const NEWS_EMOJIS: string[] = [
  '🎉', '🔥', '✨', '🚀', '🏆', '⭐',
  '🎯', '⚡', '💡', '📣', '🆕', '❤️',
  '👏', '🎁', '🎮', '⚔️', '🧠', '📚',
  '📅', '✅', '⚠️', 'ℹ️', '🛠️', '🥳',
  '😎', '🤝', '🙌', '💥', '👑', '🎓',
];

const INLINE_FORMAT_REGEX = /(\*\*\*[^*\n]+\*\*\*|\*\*[^*\n]+\*\*|\*[^*\n]+\*|_[^_\n]+_)/g;

/**
 * Renders a lightweight, XSS-safe subset of inline formatting as React nodes:
 * ***bold italic***, **bold**, *italic*, _italic_.
 * Line breaks are handled by `whitespace-pre-line` on the container.
 */
export function renderNewsText(text: string): React.ReactNode {
  if (!text) return null;

  const nodes: React.ReactNode[] = [];
  let lastIndex = 0;
  let match: RegExpExecArray | null;
  let keyIdx = 0;

  INLINE_FORMAT_REGEX.lastIndex = 0;
  while ((match = INLINE_FORMAT_REGEX.exec(text)) !== null) {
    if (match.index > lastIndex) {
      nodes.push(text.slice(lastIndex, match.index));
    }

    const token = match[0];
    if (token.startsWith('***') && token.endsWith('***') && token.length > 6) {
      nodes.push(
        <strong key={keyIdx++} className="font-bold text-ink">
          <em className="italic">{token.slice(3, -3)}</em>
        </strong>
      );
    } else if (token.startsWith('**') && token.endsWith('**') && token.length > 4) {
      nodes.push(
        <strong key={keyIdx++} className="font-bold text-ink">
          {token.slice(2, -2)}
        </strong>
      );
    } else if (
      ((token.startsWith('*') && token.endsWith('*')) ||
        (token.startsWith('_') && token.endsWith('_'))) &&
      token.length > 2
    ) {
      nodes.push(
        <em key={keyIdx++} className="italic">
          {token.slice(1, -1)}
        </em>
      );
    } else {
      nodes.push(token);
    }

    lastIndex = match.index + token.length;
  }

  if (lastIndex < text.length) {
    nodes.push(text.slice(lastIndex));
  }

  return nodes.length === 1 ? nodes[0] : nodes;
}
