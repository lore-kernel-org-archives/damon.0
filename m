Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654588;
	b=lYSZBZfQcLB9OwvzS0e2A0LyK1yySh013iBzXa7JQY6iKjgIakPrBYIj4LMA5gbQZrH9
	 qcstKO09P2xHHtOSMKESJhhqsk+SXyc+Jo5U5459o8FaFmw/dAp20PiX9HOW9X2bgNSwB
	 gtkoHLjthuzgbudNNWpf13GZbMusuzQGT2RL3dM3bS4xSapndNS9eOabDihwzbxY3zjy3
	 nt9fDNCyfLcyeRGK+M4SziZzOIKP/uUGL3zKlbkFtnuQUeQNVML41wvzOFRESLkvo3JOq
	 tmC8tbWWL5SFoHucXjEH7Y5djWgXCzyNh/cg52IwLAYisx4B31Zyz5kQN62YjZlYtiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wes2hkc6II13xz/X2bYoRNTHUQswCvFeqImvQXFoeGY=;
	b=H2z+fKJvRRVJB6iwaT4uDq6/1m6U5GGtrMFp/9OBinC+WtQRuX+MVH2rfzhIQV+/aQYD
	 4cmXPXjFhIZvsuOZ0480IMbLXqq9wOpPcV8nwzCtpDqJuVq9sEAy46JTGNkCgD82rs+oE
	 9CUyukBd9xJY1IhoCwdbruOYPweyq6aefWh3WDB2uBFkERhMIltiDGy9clje+jkBzRPMe
	 y/NLxE19mwqGn2+03hyl2OcbJF167t0MGgwmxPIQV1SBV6HdDY2E1boRw2/R8qmA7NH00
	 kT4YfBu8ifcRCOmwccd5kqtRTXZJOaJ6szNQ//uisIZVKb9e7BWtpFCzBxCVPRm9LdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfhykuzR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAB4606A32D
	for <damon@lists.linux.dev>; Sat, 19 Dec 2026 04:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfhykuzR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB031F000D9;
	Sat, 19 Dec 2026 04:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654588;
	bh=wes2hkc6II13xz/X2bYoRNTHUQswCvFeqImvQXFoeGY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JfhykuzRLEOyvX5DBHW805zhI1+zrB4LzGa8XUE/cyR8VsV3Gt03CE+VyN/GKm4O6
	 TmRbYYGzR6h1rmQ80T6Jtwux2CbFaCT3riF8ZTe+vWZk3KrJD2Tk8Vw2Z4CcJ0Ku2i
	 DxTgr/NXT/nPPO6jwthTocwb7D27mzsLG2k9sdBC5aWQc1LqcH1dnqnCJdyvWWtI89
	 dtezxaJ83piz7m+vCuZ+ia5OSrkETF/426CkCA3qO53o+icWvYl8bblcHDijbkco1W
	 C8fFfSHtK3yNsrZ6UATbp15Xg/r0PpsTJ1jRXsZl14m3PjWtOnSq2DxNXwC78QFUq3
	 ANidt0Myp3XQg==
Message-ID: <sashiko-outbox-278990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/2] mm/damon/paddr: keep the workingset
 classification on pageout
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
In-Reply-To: <20261219-psi6-2p-v1-1-4b87777e7d23@crusoe.ai>
References: <20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai>
 <20261219-psi6-2p-v1-1-4b87777e7d23@crusoe.ai>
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
Date: Sat, 19 Dec 2026 04:29:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: build failure under !CONFIG_LRU_GEN in
  folio_pageout_cap_refs()
- [Low] mm/damon: missing Fixes trailer for commit 65e4e46b5c31
--

commit 82baa63f7db83572d4600ab47d496924328e26f7
Author: Arijit Desai <arijit.desai@crusoe.ai>

> mm/damon/paddr: keep the workingset classification on pageout
>
> damon_pa_pageout() clears all LRU refs before isolating a folio.
> Under MGLRU this also drops the workingset classification, which
> MADV_PAGEOUT keeps on purpose so that the folio's next swap-in is
> counted in memory PSI.
>
> Move the madvise refs cap into a shared helper,
> folio_pageout_cap_refs(), and use it on both paths.  The classic LRU
> is unchanged.
>
> Link: https://patch.msgid.link/20261209-mglru-fg-v9-12-9a20fce0c70d@tence=
nt.com
> Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>

[Severity: Low]
This fixes the regression in damon_pa_pageout() where
folio_clear_lru_refs() started dropping the workingset classification
under MGLRU.  Should this include:

  Fixes: 65e4e46b5c31 ("mm/damon: convert to LRU refs based operations for =
MGLRU")

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 01cc4da50da9f..ee00883455483 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -341,6 +341,27 @@ static __always_inline bool folio_test_workingset(co=
nst struct folio *folio)
>  	return lru_refs_is_workingset(folio_lru_refs(folio));
>  }
> =20
> +/**
> + * folio_pageout_cap_refs - Cap the refs of an isolated folio before pag=
eout.
> + * @folio: the folio, isolated from the LRU
> + *
> + * For MGLRU, drop refs below LRU_REFS_WORKINGSET and cap the rest at it=
: the
> + * caller suggests the folio is cold, so the eviction shadow should not =
record
> + * its hotness in the high tier counters, but the workingset classificat=
ion is
> + * preserved for memory PSI.
> + */
> +static inline void folio_pageout_cap_refs(struct folio *folio)
> +{
> +	unsigned int refs;
> +
> +	if (!lru_gen_enabled())
> +		return;
> +
> +	refs =3D folio_lru_refs(folio);
> +	__folio_set_lru_refs(folio, lru_refs_is_workingset(refs) ?
> +			     LRU_REFS_WORKINGSET : 0);
> +}
> +
>  #ifdef CONFIG_LRU_GEN
>  static inline bool lru_refs_is_active(unsigned int refs)
>  {

[Severity: High]
Does this break the build when CONFIG_LRU_GEN is disabled?

The !CONFIG_LRU_GEN stub for lru_gen_enabled() is defined later in
include/linux/mm_inline.h, so building with CONFIG_LRU_GEN=3Dn fails with
an implicit declaration of lru_gen_enabled() followed by a conflicting
static declaration.

Moving folio_pageout_cap_refs() below the #endif /* CONFIG_LRU_GEN */
block alongside folio_clear_lru_refs() would make lru_gen_enabled()
visible in both configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-psi6-2p-v1=
-0-4b87777e7d23@crusoe.ai?part=3D1
