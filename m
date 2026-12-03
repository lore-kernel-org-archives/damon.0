Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334092;
	b=IgJWLxWHL0BZceS7HfAzYm0gYO5Klx8Ax599oWcgKalX1y3+7+8dv60/9B4UnYdsYEsp
	 pVcgJz10vcr4F9zlP6cDQZ6ewg1yTCViHq8auXvzw7DJjLB3+xhnPdG7cqo5/XJYNbxcU
	 kxqek8C/dLTSzE5XWKCzSkUZMkR18ACaaArmMj3SZQmNKN8pKupdwrHozO9tlmQ85Pzvl
	 Ma477l7qNySCcLGVQNhadi2tuCGgIIAy2HbT42btnzLxFQnej/o0dmZv4uMsD/oToFdJh
	 ZueEIdOMTYx+LxKwxP+nHk0gPkxxC6YA3TV6Cd21sOTbbJaEt+XzJfaX60iifSVWXAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MFfhDCma8aJfoC2GhUmvXRKbmiq85HkCov26pfEcuDY=;
	b=IDhdp2/J8EmkmCIcOsYnSJNkcTu4iUQNypSqu+xvW7+DACGPZ+9fAWIZESysMBej5Kv2
	 MIVNtmZwWPQmZAPthO+wf9d1AUBJEZd/Qre1zZyFe4iCi3yT2Q6NYt5xB3rVBSW+wBysy
	 e9vSIHDojphpXjFeA/kCn7N5nW3bgxPmo+4xEBs7WBi3NH70KEcgLzvcecuT0ZMz9I21l
	 2IOICdEzlvIS5kyrXoZbStbHYi1gp9yL+b6nqQjoD+y9qEV9ivuVhss+QcTc8v8TpdZIC
	 EddLiC6T6RtB2jCSEZKFWljVPROQi3QLDvMS80T/O8NI0+Na4goUOU6UbBPnMB6l24A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCpb9EwK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AEA606A322
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 21:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCpb9EwK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A28C71F000CE;
	Thu,  3 Dec 2026 21:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334092;
	bh=MFfhDCma8aJfoC2GhUmvXRKbmiq85HkCov26pfEcuDY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jCpb9EwKclnGZB8nzwRCAPPVPVLPYheL0EEZ9tWsinfuXrjpeUks+Ab9D2vLa1N5J
	 f031SZJBXLKqGQJlHL1l1Zyvveq5mxuHlyzVYOm+Gx+f2FXPW+k/lFSVci+dBYoRox
	 lujM7BkvQmp+SHjPfB/wfIoeUpJzGG1guWS/ibpgPD7dpT5mqMpSs9fVgd5jcSLSaL
	 6+7ezK16u19AJKlR7jXD2wGEyC3qBHQ5hMDnwMRKVXG0cJ12q7LyefIXZas73mhRgb
	 e2wNH5jh/BoAF5fuuLrZ/41cyTPd7Hk8Z/5SMiHuiBhPBZpYhzLJ82we4LqCwUbyP2
	 WWOA1aumxss0w==
Message-ID: <sashiko-outbox-248708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 16/19] mm/huge_memory: mark folio as accessed more
 accurately on split
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Baoquan He" <baoquan.he@linux.dev>, "Nico Pache" <nico.pache@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "SJ Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Yu
 Zhao" <yuzhao@google.com>, "Vernon Yang" <vernon2gm@gmail.com>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Tal Zussman" <tz2294@columbia.edu>, "Kairui
 Song" <ryncsn@gmail.com>, "Xiang Liu" <liuxiang.277@bytedance.com>, "Ehab
 Ababneh" <ehab.ababneh@intel.com>, "Zhao Zhengzhuo" <zhaozhengzhuo@uniontech.com>, "Lian
 Wang" <lianux.mm@gmail.com>, "Joanne Koong" <joannelkoong@gmail.com>, "Kunwu
 Chan" <kunwu.chan@gmail.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Maxim
 Muzafarov" <maxmuzaf@gmail.com>, "Tianyi Chen" <hi@tychen.cc>, "Aveline
 Noir" <jm5905938@gmail.com>, damon@lists.linux.dev, "Ridong Chen" <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261204-mglru-fg-v8-16-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-16-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 21:41:30 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: __split_huge_pmd_locked() re-enables IRQs under
  flush_dcache_mmap_lock()
- [Medium] mm/huge_memory: calling folio_mark_accessed_vma() on non-LRU
  DAX folios
--

commit 10c876791c125736457511bf876f07949b94e3a5
Author: Kairui Song <kasong@tencent.com>

mm/huge_memory: mark folio as accessed more accurately on split

This commit replaces folio_set_referenced() with
folio_mark_accessed_vma() when splitting young file-backed huge PUD and
PMD mappings in __split_huge_pud_locked() and __split_huge_pmd_locked().

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 415df65c14bdc..e9f9b924e08b1 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3112,8 +3112,8 @@ static void __split_huge_pud_locked(struct vm_area_=
struct *vma, pud_t *pud,
> =20
>  	if (!folio_test_dirty(folio) && pud_dirty(old_pud))
>  		folio_mark_dirty(folio);
> -	if (!folio_test_referenced(folio) && pud_young(old_pud))
> -		folio_set_referenced(folio);
> +	if (pud_young(old_pud))
> +		folio_mark_accessed_vma(folio, vma);
>  	folio_remove_rmap_pud(folio, page, vma);
>  	add_mm_counter(vma->vm_mm, mm_counter_file(folio),
>  		-HPAGE_PUD_NR);

[Severity: Medium]
Should __split_huge_pud_locked() call folio_mark_accessed_vma() on
non-LRU ZONE_DEVICE DAX folios?  __split_huge_pud_locked() only reaches
this path when vma_is_dax(vma) is true, and __split_huge_pmd_locked()
below also reaches it for dev_dax and fsdax PMD folios.

Because DAX folios are never on the LRU or in cpu_fbatches.lru_add,
PG_lru and PG_active stay clear.  Under classic LRU, repeated young
splits (such as madvise(MADV_DONTNEED) on a sub-PUD range followed by
re-faulting) alternate between setting PG_referenced and activating.

On every second split, folio_mark_accessed() calls
__lru_cache_activate_folio(), which takes local_lock(&cpu_fbatches.lock)
under ptl to scan cpu_fbatches.lru_add, clears PG_referenced again, and
calls workingset_activation().

When mem_cgroup_disabled() is true, workingset_activation() adds
HPAGE_PUD_NR (or HPAGE_PMD_NR) to pgdat->__lruvec.nonresident_age,
skewing refault-distance calculations for real page-cache and swap
folios.  Skipping it for ZONE_DEVICE folios would avoid this.

[ ... ]

> @@ -3235,8 +3235,8 @@ static void __split_huge_pmd_locked(struct vm_area_=
struct *vma, pmd_t *pmd,
>  			folio =3D page_folio(page);
>  			if (!folio_test_dirty(folio) && pmd_dirty(old_pmd))
>  				folio_mark_dirty(folio);
> -			if (!folio_test_referenced(folio) && pmd_young(old_pmd))
> -				folio_set_referenced(folio);
> +			if (pmd_young(old_pmd))
> +				folio_mark_accessed_vma(folio, vma);
>  			folio_remove_rmap_pmd(folio, page, vma);
>  			add_mm_counter(mm, mm_counter_file(folio), -HPAGE_PMD_NR);
>  			folio_put(folio);

[Severity: Medium]
Can folio_mark_accessed_vma() re-enable local IRQs while
flush_dcache_mmap_lock() holds mapping->i_pages.xa_lock?

On 32-bit ARM with CONFIG_ARM_LPAE and CONFIG_TRANSPARENT_HUGEPAGE,
flush_dcache_mmap_lock() is xa_lock_irq(&mapping->i_pages).  When
munmap() splits a file-backed THP VMA at a non-PMD-aligned address,
__split_vma() calls vma_prepare() and then vma_adjust_trans_huge().

On !CONFIG_SMP with classic LRU, if the folio is already PG_referenced,
inactive, and on the LRU, folio_mark_accessed() calls UP
folio_activate(), which unconditionally re-enables IRQs:

__split_vma()
  vma_prepare()
    xa_lock_irq(&mapping->i_pages)
  vma_adjust_trans_huge()
    ...
      __split_huge_pmd_locked()
        folio_mark_accessed_vma()
          folio_activate()
            lruvec_unlock_irq()       <-- IRQs re-enabled
  <hardirq>
    folio_end_writeback()
      __folio_end_writeback()
        xa_lock_irqsave(&mapping->i_pages, ...)  <-- deadlock

At this commit, MGLRU also hits this on both SMP and UP via
spin_unlock_irq() in folio_inc_lru_refs(), though commit "mm/mglru:
make folio_inc_lru_refs lruvec lockless" removes that lock later.

Re-enabling IRQs before vma_complete() breaks the IRQ-exclusion
invariant of mapping->i_pages.xa_lock, risking a deadlock under
CONFIG_DEBUG_SPINLOCK or concurrent access to mapping->i_pages and
mapping->i_mmap from hardirq context.

Using folio_lruvec_lock_irqsave() and lruvec_unlock_irqrestore() in UP
folio_activate() would keep IRQs disabled across the split.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D16
