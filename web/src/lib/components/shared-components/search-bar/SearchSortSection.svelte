<script lang="ts">
  import { QueryType } from '#lib/constants.ts';
  import { searchManager } from '#lib/managers/search-manager.svelte.ts';
  import { AssetOrder } from '@immich/sdk';
  import { Text } from '@immich/ui';
  import { t } from 'svelte-i18n';
  import SearchButton from './SearchButton.svelte';

  let order = $derived(searchManager.filter.order);
  let isContextSearch = $derived(searchManager.filter.queryType === QueryType.SMART);

  const setOrder = (nextOrder: AssetOrder) => {
    searchManager.filter.order = order === nextOrder ? undefined : nextOrder;
  };
</script>

<section aria-label={$t('search_filter_display_options')}>
  <Text class="mb-5" fontWeight="medium">{$t('search_filter_display_options')}</Text>
  <div class="flex flex-wrap gap-2">
    <SearchButton
      checked
      disabled={isContextSearch}
      active={!isContextSearch && order === AssetOrder.Desc}
      onclick={() => setOrder(AssetOrder.Desc)}
    >
      {$t('sort_recent')}
    </SearchButton>
    <SearchButton
      checked
      disabled={isContextSearch}
      active={!isContextSearch && order === AssetOrder.Asc}
      onclick={() => setOrder(AssetOrder.Asc)}
    >
      {$t('sort_oldest')}
    </SearchButton>
  </div>
  {#if isContextSearch}
    <Text class="mt-2">{$t('context_search_sorted_by_relevance')}</Text>
  {/if}
</section>
