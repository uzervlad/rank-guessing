<script lang="ts">
	import type { Emote } from "$lib/emotes";

	let { comment, getEmote }: { comment: string, getEmote: (name: string) => Emote | undefined } = $props();

	type CommentSegment =
		| { kind: "text"; text: string }
		| { kind: "link"; text: string; href: string }
		| { kind: "emote"; text: string; src: string; zero: boolean };

	const parseComment = (text: string) => {
		const segments: CommentSegment[] = [];

		for (const part of text.match(/\s+|[^\s]+/g) ?? []) {
			if (part[0] === " ") {
				segments.push({ kind: "text", text: part });
				continue;
			}

			if (/^(https?:\/\/|www\.)/i.test(part)) {
				const href = /^www\./i.test(part) ? `https://${part}` : part;
				try {
					const parsedUrl = new URL(href);
					if (parsedUrl.protocol === "https:") {
						segments.push({ kind: "link", text: part, href });
						continue;
					}
				} catch {}
			}

			const emote = getEmote(part);
			if (emote) {
				segments.push({ kind: "emote", text: part, src: emote.url, zero: emote.zero_width });
			} else {
				segments.push({ kind: "text", text: part });
			}
		}

		return segments;
	};

	let segments = $derived(parseComment(comment));
</script>

{#each segments as segment}
	{#if segment.kind === "emote"}
		<img class="emote" src={segment.src} alt={segment.text}>
	{:else if segment.kind === "link"}
		<a href={segment.href} target="_blank" rel="noopener noreferrer">{segment.text}</a>
	{:else}
		{segment.text}
	{/if}
{/each}

<style lang="scss">
	.emote {
		max-height: 32px;
	}
</style>
