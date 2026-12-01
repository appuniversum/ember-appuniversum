import { module, test } from 'qunit';
import { setupRenderingTest } from 'ember-qunit';
import { render } from '@ember/test-helpers';
import AuContentHeader from '#src/components/au-content-header.gts';

module('Integration | Component | au-content-header', function (hooks) {
  setupRenderingTest(hooks);

  test('it accepts block content and extra attributes', async function (assert) {
    await render(
      <template>
        <AuContentHeader data-test-content-header>
          template block text
        </AuContentHeader>
      </template>,
    );

    assert.dom('[data-test-content-header]').hasText('template block text');
  });

  test('it renders the picture element when a block is provided', async function (assert) {
    await render(
      <template>
        <AuContentHeader data-test-content-header>
          <img src="test.jpg" alt="" />
        </AuContentHeader>
      </template>,
    );

    assert.dom('[data-test-content-header] picture').exists();
    assert.dom('[data-test-content-header] picture img').exists();
  });

  test('it does not render the picture element when no block is provided', async function (assert) {
    await render(
      <template>
        <AuContentHeader data-test-content-header @titlePartOne="foo" />
      </template>,
    );

    assert.dom('[data-test-content-header]').exists();
    assert.dom('[data-test-content-header] picture').doesNotExist();
    assert.dom('[data-test-content-header]').hasText('foo');
  });

  test('it has arguments to configure the title sections', async function (assert) {
    await render(
      <template>
        <AuContentHeader data-test-content-header>
          template block text
        </AuContentHeader>
      </template>,
    );

    assert.dom('[data-test-content-header]').hasText('template block text');

    await render(
      <template>
        <AuContentHeader
          @titlePartOne="foo"
          @titlePartTwo="bar"
          data-test-content-header
        >
          template block text
        </AuContentHeader>
      </template>,
    );

    assert
      .dom('[data-test-content-header]')
      .hasText('template block text foo bar');
  });
});
