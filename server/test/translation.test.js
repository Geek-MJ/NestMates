import assert from 'node:assert/strict';
import { describe, it } from 'node:test';
import { createTranslationService } from '../src/services/translationService.js';

describe('translation startup', () => {
  it('does not spend the detection timeout on provider startup', async () => {
    const service = createTranslationService({
      timeoutMs: 40,
      prepare: () => new Promise((resolve) => {
        setTimeout(resolve, 80);
      }),
      detect: async () => ({ language: 'fr', confidence: 0.95 }),
    });

    assert.equal(await service.detectSource('Bonjour'), 'fr');
  });

  it('does not spend the translation timeout on provider startup', async () => {
    const service = createTranslationService({
      timeoutMs: 40,
      prepare: () => new Promise((resolve) => {
        setTimeout(resolve, 80);
      }),
      translate: async () => ({ text: 'Hello', detectedSourceLanguage: 'fr' }),
    });

    const result = await service.translateTo('Bonjour', 'en');
    assert.equal(result.translatedText, 'Hello');
    assert.equal(result.sourceLang, 'fr');
  });

  it('still gives up when the provider request itself does not finish', async () => {
    const service = createTranslationService({
      timeoutMs: 30,
      prepare: async () => {},
      detect: () => new Promise(() => {}),
    });

    const started = Date.now();
    assert.equal(await service.detectSource('Bonjour'), null);
    assert.ok(Date.now() - started < 500);
  });
});
