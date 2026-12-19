Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654873;
	b=KBqo/ZZ/3ZcSPLIHf6Rztximo2ObAxJNA8hcHeYSzAeItbR3cHzmNo8IwvXEVIvhZkr5
	 +eeNFUTR9n+xAUgQbMlAJG87I/jwMG9U7erfKIEl5/0fKtZof6hSPl7yFDxNaf141a2Sc
	 C5fVeAwyVmgNxlGSYmCtoJRy34UrUo3BWEavqB2YVEUOev+2eYxpsr84cHSWN114P5Itr
	 qZhB/6t6eGHWx/ZPweAboNhajD3KzLeD7xmPoY2B7STy5BZpxWqNc7hn7FrDqScu/UyCT
	 0CeNn+KvNQIQo5hGqWmym+POMIdi8jOxsH7KCljcp9s/+wPiqUaUVKPKXpAk4GzVflQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654873;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p8xRHa8WJYbhet+GYDASVDBsa5N8QIhaxooVy8liYgY=;
	b=S+9GbCtEPXk4szMNMh+g38IqEWTcWj0m4QQETek19JsOgIsrg9cYtAzHc7UgCs9kmUIy
	 woIZMRZPE19YJbY+JphPAvte3QnldGj2nMJRNAdBk51iTuIl1ydSvQMjRYzvGZEaU1DBv
	 i9nRn84rFBiCSo6qSH2PrwbazNzg/7n0VPc2FysA+sM9XdQae8QzlNHOet5+hRgrBqWkH
	 tP/5tLR49M5CYe7YIt9G3/V+UAP8K8l4ZzPCaKZBWrY8viqkXtUGRZSvD/ibsKgKK5TK8
	 DOON/OhF35n9gFi1B9QkIgx4nsiwGhsvuNfOTlTj9h0ooM+Thc6dZY1wgAEpg4/8v8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWXADtH+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3E4606A32D
	for <damon@lists.linux.dev>; Sat, 19 Dec 2026 04:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWXADtH+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0CB31F000D9;
	Sat, 19 Dec 2026 04:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654872;
	bh=p8xRHa8WJYbhet+GYDASVDBsa5N8QIhaxooVy8liYgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bWXADtH+T2dZZxA87+447FuhxUcIcqP/JE+HR82MQpvuJVBd3d284L6gE6qh3MGjS
	 eMSc5LDQ+pZg8KTP9INc1bdAftKBgrrCx/SxNO1QwROG+lqFhzxPxCS+mz7PAArCoP
	 ba7hVryJcvPiBscwWniKr4HvYJ4ZJDK7YzixLEWD5dEYL/gn5iq4apfDM9bZaBNnS0
	 TDHypObIzauh/h/3eMI4lneN9qgmNtyMRYv6Ez6KutqxE/v53+zZ9STJdtHFWwV8Xv
	 iPwIXuvvm1GDuiW0JfECA1TCSA+96YxKFvf4xygyZM9HAnEXRFNyZT/8YprW2ouMg8
	 RGrGX3iU7IUIg==
Message-ID: <sashiko-outbox-278991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/2] mm/mglru: count repeated pageout swap-ins in
 memory PSI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arijit Desai" <arijit.desai@crusoe.ai>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Baoquan
 He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Pedro Falcato" <pfalcato@suse.de>
Cc: "Aveline Noir" <jm5905938@gmail.com>, "Kairui Song" <kasong@tencent.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Yu Zhao" <yuzhao@google.com>, "SeongJae Park" <sj@kernel.org>, "Yuanchu
 Xie" <yuanchu@google.com>, "Axel Rasmussen" <axelrasmussen@google.com>, "Barry
 Song" <baohua@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261219-psi6-2p-v1-2-4b87777e7d23@crusoe.ai>
References: <20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai>
 <20261219-psi6-2p-v1-2-4b87777e7d23@crusoe.ai>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 04:34:31 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm: build failure with CONFIG_LRU_GEN=3Dn in
  folio_pageout_cap_refs()
- [Medium] mm: folio_pageout_cap_refs() wrongly promotes single-ref
  anon/shmem folios
- [Medium] mm/mglru: lru_gen_refault() sets refs on non-fault and
  readahead swap-ins
- [Medium] mm/mglru: lru_gen_refault() double-counts shmem FD refaults
  as workingset
- [Low] mm: folio_pageout_cap_refs() kernel-doc and comment contradict
  code
--

commit 7a5da10afb37af929a201db5e9eb46931af4c742
Author: Arijit Desai <arijit.desai@crusoe.ai>

mm/mglru: count repeated pageout swap-ins in memory PSI

This commit sets LRU_REFS_REFERENCED on recent cold swap-backed refaults in
lru_gen_refault() and retains LRU_REFS_WORKINGSET in folio_pageout_cap_refs=
()
for swap-backed folios with any reference, so repeated pageout swap-ins are
counted in memory PSI under MGLRU.

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index ee00883455483..e47ff44a3b1b3 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -358,8 +358,16 @@ static inline void folio_pageout_cap_refs(struct fol=
io *folio)
>  		return;
> =20
>  	refs =3D folio_lru_refs(folio);
> -	__folio_set_lru_refs(folio, lru_refs_is_workingset(refs) ?
> -			     LRU_REFS_WORKINGSET : 0);
> +	/*
> +	 * Keep the workingset classification for an anon folio used since
> +	 * its last pageout.  No generation test: a read fault keeps the
> +	 * swap slot, so the folio is added to the oldest generation.
> +	 */
> +	if (lru_refs_is_workingset(refs) ||
> +	    (!folio_is_file_lru(folio) && refs >=3D LRU_REFS_REFERENCED))
> +		__folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
> +	else
> +		__folio_set_lru_refs(folio, 0);

[Severity: Medium]
Can this promote never-paged-out cold anon and shmem folios to
LRU_REFS_WORKINGSET?

Fresh anon folios start with a young PTE in map_anon_folio_pte_nopf() and
reach refs =3D=3D 1 after one MGLRU aging walk, and shmem folios reach refs=
 =3D=3D 1
after a single read or write.

When MADV_PAGEOUT or damon_pa_pageout() evicts them, promoting refs =3D=3D =
1 to
LRU_REFS_WORKINGSET accounts cold evictions in tier 1 in lru_gen_eviction().
That inflates tier-1 totals in get_tier_idx() and disables tier-1 protection
in sort_folio() for genuinely hot anon folios.

Their first-ever swap-in also unpacks refs =3D=3D 2, falsely counting it in
memory PSI and delayacct thrashing and activating the folio.

Finally, madvise_cold_or_pageout_pte_range() and damon_pa_pageout() call
folio_pageout_cap_refs() before folio_test_unevictable() and reclaim_pages(=
),
so unevictable or unreclaimed folios with refs =3D=3D 1 are put back onto t=
he LRU
promoted to workingset and a younger generation.

[Severity: Low]
Do the kernel-doc and inline comment contradict the new behavior here?

The kernel-doc still says to drop refs below LRU_REFS_WORKINGSET, and the
inline comment describes keeping a workingset classification for an anon
folio used since its last pageout.  The code instead promotes any
swap-backed (anon or shmem) folio with refs =3D=3D 1 up to LRU_REFS_WORKING=
SET.

>  }
> =20
>  #ifdef CONFIG_LRU_GEN

[Severity: High]
Does folio_pageout_cap_refs() break the build when CONFIG_LRU_GEN=3Dn?

It calls lru_gen_enabled() above #ifdef CONFIG_LRU_GEN, but the
!CONFIG_LRU_GEN stub for lru_gen_enabled() is defined later in the #else
block with no earlier declaration.  Moving folio_pageout_cap_refs() below
#endif /* CONFIG_LRU_GEN */ should fix the build.

> diff --git a/mm/workingset.c b/mm/workingset.c
> index 79cfaefad772f..0532f07aaa3af 100644
> --- a/mm/workingset.c
> +++ b/mm/workingset.c
> @@ -335,6 +335,13 @@ static void lru_gen_refault(struct folio *folio, voi=
d *shadow)
>  		}
>  		/* Refault is also promotion, cap the refs like folio_inc_lru_refs */
>  		__folio_set_lru_refs(folio, min(refs, LRU_REFS_PROTECTED));
> +	} else if (!refs && !type) {
> +		/*
> +		 * A recent refault is one access, as in the classic LRU,
> +		 * but without activation.  One ref is not workingset, so
> +		 * this swap-in is not counted in PSI; the next one is.
> +		 */
> +		__folio_set_lru_refs(folio, LRU_REFS_REFERENCED);
>  	}
> =20
>  	if (lru_refs_is_workingset(refs))

[Severity: Medium]
Should this branch guard against non-fault, non-recency, and speculative
swap-ins?

zswap_writeback_entry() allocates a swap cache folio outside fault context
and only calls folio_clear_active(), leaving refs =3D=3D 1 intact.  When
swap_writeback_dropbehind_folio() re-evicts it, lru_gen_eviction() saves
refs =3D=3D 1 in the disk-swap shadow, so its first real swap-in activates =
it.

Skipping an lru_gen_in_fault() check also assigns refs =3D=3D 1 to non-rece=
ncy
VMAs (MADV_SEQUENTIAL, MADV_RANDOM) and non-fault swap-ins (MADV_WILLNEED,
swapoff), allowing streaming or prefetched pages to be promoted to
LRU_REFS_WORKINGSET on the next walk or pageout.

Speculative swapin readahead in swap_cache_read_folio() similarly gives
refs =3D=3D 1 to untouched neighbor slots, persisting that access in their
eviction shadow or promoting them on pageout.

[Severity: Medium]
Does this double-count shmem and tmpfs file-descriptor refaults as
workingset?

Shmem folios are swap-backed (type =3D=3D 0), so shmem_swapin_folio() enters
this branch and sets refs =3D=3D 1.  In the same syscall, shmem_file_read_i=
ter()
(or SGP_WRITE / splice) then calls folio_mark_accessed(), which calls
folio_inc_lru_refs() and bumps refs from 1 to 2 (LRU_REFS_WORKINGSET).

That classifies a single-use shmem folio as tier-1 workingset immediately,
skewing tier-1 stats and triggering premature workingset and PSI accounting
on its next swap-in.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-psi6-2p-v1=
-0-4b87777e7d23@crusoe.ai?part=3D2
