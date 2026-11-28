<script lang="ts">
	import CitationNetwork from '$lib/component/CitationNetwork.svelte';
	import type { PageData } from './$types';

	let { data }: { data: PageData } = $props();
</script>

<svelte:head>
	<title>Channel citation network — NewsMix</title>
	<meta name="description" content="Which Telegram channels cite which others, and how often." />
</svelte:head>

<header class="tg-panel mb-4 flex items-center justify-between gap-3 px-4 py-3">
	<a href="/" class="text-sm font-semibold text-primary">← NewsMix</a>
	<strong class="text-lg">Citation network</strong>
</header>

<p class="mb-4 text-sm opacity-70">
	{data.totals.channels} active channels · {data.totals.citations} citation links between them.
</p>

{#if data.nodes.length}
	<CitationNetwork nodes={data.nodes} edges={data.edges} />
{:else}
	<div class="tg-panel p-6 text-center text-sm opacity-70">
		Citation data is not available yet. The graph is built from links inside collected posts.
	</div>
{/if}
