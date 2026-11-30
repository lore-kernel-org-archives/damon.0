Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049801;
	b=eJYNxB7FDBa/OVQYzvqTwpNyIleHo9FaY8c6bXVSu2fmgThCjO8ahnl5XJxRTG8IkNNq
	 3WrfP2uE0O7R/LukUBHFKnfEu4NGkyswlMK1ihFZJhvtLWRobnZtln+p34uYnmhjT1CUA
	 8mkxDv7XFHHWlnJVnfghrgAqfthqYDgdIBAVT1dbBELpzYCJa9RZl90celUk0U84bHsuG
	 dRWA1FywV2JSbmvZILFXTYXUYB/lRnH3kodMRZdSQ84jY1xChKDELvrcYITFKieWEvVdv
	 P4iyRsDWvrX4L7qKMwXQs/2Z7BZv2WzPlomRPoePST23ANuYJr3QTck5taHuo7PLE0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7SC7umqrVVgDk/XLEXpKi4KJQFV8bcdSVHuLve0PVVg=;
	b=BoIQaSHgLrVS+batTLL61KS/OyjHeGsozfQCx7a6MHej7J/LV5hGtKPPZ2ohADba/jIt
	 gRG13Pasa5/evdTU3XuwZmBnm/sbHRbk8VlqtpKpCRNRL/zUc4EumvyC/ETBVieX5wXhA
	 tiU850891bO2119TpAvsfzRpzJKc+FLGXNacc8XR4nVIJJ5ca/b1TGiKvQptvV+o7AG7k
	 JcSl5xpDDacZbYmXZoBYhiZiIYpXWqAwwzdz2WPEAbvCEeqBflHqEuBYlD/9mCcVuKLpW
	 VqiiPUKLaGylplscJOS2hskYTn41fu2Afid48mRFEwwTuooP/bqKgi8XjxSmJY6/MYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHUKVHAp;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B942606A31C
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 14:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B942606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHUKVHAp
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1477994b3a.1
        for <damon@lists.linux.dev>; Mon, 30 Nov 2026 06:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796049800; x=1796654600; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7SC7umqrVVgDk/XLEXpKi4KJQFV8bcdSVHuLve0PVVg=;
        b=qHUKVHApPjgk6HyUpyIHhPE3DH7vheQrp+W7WmFr3b1jjNNjgVdnOLu3pu0e4LTmSJ
         IgK0UmfsLn14xzbqGh7sR1jqgVBGmmzSazJXKVVVPKAx6xInwWbMeN82o0dDwxzF4xDO
         uSxhw8mY9t45CKHAw4zhI0dnuDKVSyOgzIu1aykaly4YJNCrBDgBWKU7ST0w6HaIXiwo
         2jPQ1uuHAMnF8GYacGCNdIhAjypwzvGO/uGPz3Rc5+/oT7AA5wUOZ+k81VMnhdR0UmYr
         6KTRhuvK4rvRI818UUvkP9Z/DuVNK0PVRg8D/ocvR6Hf3QTfbX8Wngwh5gwr3hw6++FJ
         fWUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049800; x=1796654600;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7SC7umqrVVgDk/XLEXpKi4KJQFV8bcdSVHuLve0PVVg=;
        b=idOjMm287kAFS9eRo9UdmkTK3p8tnuD5zaV5qKcsj52LvOA7WMlpbncgTWGpv8i4mJ
         LpuIYlFQUV9E7LGX3RhPSNF/EQ2NY1S113KfAkv8xPMF3j8wt2ZuIiEFj99pHutfC8iC
         20RGTlNEfCG9pBRKkKmh1j3lURt2LL8Aa4NEGnxx688tzVqZe8yEOrhpT3vdEWYsNhrs
         1A1cWBrgPTrOb/2umFfRcOJ/RP7uH9JlaPQ66nwebcy1NeSKvODJ2DXcNRaOrLFPpA5n
         Nuz2E7CSJWBDh+eUVVdUC+haUJkKAo5y/kU7BfaBlRwPvja1gwwvtjVj8RvA5AK60ZtC
         hTXQ==
X-Forwarded-Encrypted: i=1; AL+hErFTi0Xe77gn3xTJUYyDPuX5mMuplbst3IY+yS4taDcwxXAAq2rYYx7mGxoMhtVeroY7GJlvnw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9BbJKNjzWx0CjxwDuc4enb3hGn02S7UUmJWcbDLDkN/gLI9UWF
	5BYd/J/BimRb/WPvQ3ytdLbaaJI3LamW/CfruTfFsiTIz29X1zsAoBYK
X-Gm-Gg: AZFdTZdKBrqOwcFXB5grkB0on9Y2vrmqJev8Tz7gtY5VHKJMS4vToyadqzlOO+1OnPO
	xhOGbE7ERlQ9rH/jjU6btxDM/CCd+FRco4k3T0kPmduowRgOoq/5SduBrDpwTXzJfXP8DmQMhKg
	CDyb+FVS53MxzDDgxOmcFtxi5/Yg1QnAzGh0qA4uwQTE6rdXvebY/7WuBJuK57PJmk21tFXXzKM
	FNDxwSRdosmgnw7LivGCMaUvJGodI5J5N0kN4x1HNIx1+I65bZJf1IdtMKdA6XwYSmFAIEPSyH6
	PAm8H2lg0FWGrIYS+mPRLBk0+8cU7U7q0Qjimq2ZblevgNp9Bll98kFlRFI5bBpfKAS7vTvWXqQ
	+Qu6TTbCtW8dhZxB2Y1Jzq/AnuZ313sN5ubsRXJE5YuIHafpxhucnGaPVOoLb2m5+pLDqaiOz3b
	6ycO8o2EMyp2SwUKvyZopuZsOYS64DW2bwPKoZ7hw36VhPnhrxMpxmZS4HdzSiLMAzzHNYDdAQN
	IMklw4Sar6SEc0TDnaHgoHw1252ZxwqZTwVaTh29OSW5L6QlmyjWq//XULpIYP1YgcrR3k4/SHl
	MDZSchNzhV2VKEFd+q//fGdGXOSv2wsYycnhtEtk2e8TuQ==
X-Received: by 2002:a05:6a00:23d6:b0:89e:8242:f35f with SMTP id d2e1a72fcca58-8c87bdb52cemr36411718b3a.13.1796049800278;
        Mon, 30 Nov 2026 06:43:20 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfafsm18222438b3a.50.2026.11.30.06.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:43:19 -0800 (PST)
Date: Mon, 30 Nov 2026 22:42:54 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: kasong@tencent.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Kairui Song <ryncsn@gmail.com>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v6 07/18] mm/mglru: frequency guided workingset promotion
 (MGLRU-FG)
Message-ID: <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com>

On Tue, Nov 24, 2026 at 02:52:59AM +0800, Kairui Song via B4 Relay wrote:
> From: Kairui Song <kasong@tencent.com>
>
> [...]
>
> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index 4e85bb520f76..27ba7fa6ddd6 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h
> @@ -453,57 +453,103 @@ enum lruvec_flags {
>  #define MAX_NR_GENS		4U
>
>  /*
> - * Each generation is divided into multiple tiers. A folio accessed N times
> - * through file descriptors is in tier order_base_2(N). A folio in the first
> - * tier (N=0,1) is marked by PG_referenced unless it was faulted in through page
> - * tables or read ahead. A folio in the last tier (MAX_NR_TIERS-1) is marked by
> - * PG_workingset. A folio in any other tier (1<N<5) between the first and last
> - * is marked by additional bits of LRU_REFS_WIDTH in folio->flags.
> + * Each generation is divided into multiple tiers. A folio's referenced
> + * count maps to a tier as shown below (with one extra refs bit):
>   *
> - * In contrast to moving across generations which requires the LRU lock, moving
> - * across tiers only involves atomic operations on folio->flags and therefore
> - * has a negligible cost in the buffered access path. In the eviction path,
> - * comparisons of refaulted/(evicted+protected) from the first tier and the rest
> - * infer whether folios accessed multiple times through file descriptors are
> - * statistically hot and thus worth protecting.
> + * MGLRU (frequency guidance)
> + *  Refs  Tier  |- Refs: observed accesses, capped on promotion.
> + *   0      0   |- Mostly cold pages, readahead, etc. [1]
> + *   1      0   |= LRU_REFS_REFERENCED: Used at least once. [2]
> + * -WORKINGSET-+|- Workingset floor, unless explicitly reset. [3]
> + *   2      1<-+|= LRU_REFS_WORKINGSET: Classical workingset, accessed twice, protected. [4]
> + *   3      2   |- LRU_REFS_PROTECTED: Protected workingset, promoted pages capped at here. [5]
> + *   4      2   |
> + *   5      3   |- The tier here is MAX_NR_TIERS - 1
> + *   6      3   |
> + *   7      3   |= LRU_REFS_MAX: Promotion candidate. [6]
> + * -PROMOTION->-/
>   *

Excellent design! Unifying the scattered PG_referenced and PG_workingset
bits. Thank you very much for your hard work.

>
> [...]
>
> +/**
> + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
> + * @folio: The folio being accessed.
> + * @flags: The type of ref: FD access, or mapped access optionally with
> + * executable access.
> + *
> + * Used by both cache access (flags == 0) and page table access (flags ==
> + * LRU_REF_MAPPED, optionally with LRU_REF_EXEC).
> + * Context: The caller must keep the folio alive by a reference or the page
> + * table lock of a mapped folio.
> + */
> +void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> +{
> +	int max_gen;
> +	int type, refs, old_gen, gen;
> +	unsigned long new_flags, old_flags, max_seq;
> +	struct lru_gen_folio *lrugen;
> +	struct lruvec *lruvec = NULL;
> +
> +	type = folio_is_file_lru(folio);
> +	old_flags = READ_ONCE(*folio_flags(folio, 0));
> +	do {
> +		new_flags = old_flags;
> +		old_gen = lru_get_gen_flags(old_flags);
> +		refs = lru_get_refs_flags(old_flags) + 1;
> +		gen = old_gen;
> +		if (old_gen < 0)
> +			goto out;
> +		/*
> +		 * Lock the lruvec if the folio is on-list. We are already
> +		 * doing lazy promotion so in theory we don't need this,
> +		 * but for now, concurrent aging would still corrupt the
> +		 * size counters.  This is a temporary limitation and
> +		 * will be lifted very soon, so the lock here is not a
> +		 * performance concern.
> +		 */
> +		if (!lruvec) {
> +			lruvec = lruvec_live_lock_irq(folio_lruvec(folio));
> +			lrugen = &lruvec->lrugen;
>  		}
> +		max_seq = READ_ONCE(lrugen->max_seq);
> +		max_gen = lru_gen_from_seq(max_seq);
> +		if (old_gen == max_gen)
> +			goto out;
>
> -		folio_set_lru_refs(folio, 1);
> -		return false;
> -	}
> +		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> +			/* Promote second page table access or executable */
> +			if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
> +				gen = max_gen;
> +			/* First access only defers eviction of an old generation */
> +			else if (lru_gen_is_old(lruvec, type, old_gen))
> +				gen = (old_gen + 1) % MAX_NR_GENS;
> +			refs = min(refs, LRU_REFS_PROTECTED);
> +		} else if (refs > LRU_REFS_MAX) {
> +			/* LRU refs counting overflow, bump the gen */
> +			gen = (old_gen + 1) % MAX_NR_GENS;
> +			refs = LRU_REFS_PROTECTED;
> +		} else if (lru_gen_is_old(lruvec, type, old_gen) &&
> +			   lru_refs_is_workingset(refs)) {
> +			/* Defer eviction of just accessed workingset */
> +			gen = (old_gen + 1) % MAX_NR_GENS;
> +			refs = min(refs, LRU_REFS_PROTECTED);
> +		}
> +out:
> +		refs = min(refs, LRU_REFS_MAX);
> +		lru_set_refs_flags(&new_flags, refs);
> +		if (gen != old_gen)
> +			lru_set_gen_flags(&new_flags, gen);
> +		if (new_flags == old_flags)
> +			break;
> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
>
> -	/* Promote on second access */
> -	if (folio_lru_refs(folio) > 1) {
> -		folio_set_workingset(folio);
> -		folio_set_lru_refs(folio, 0);
> -	} else {
> -		folio_mark_accessed(folio);
> -	}
> -	return true;
> +	if (gen != old_gen)
> +		lru_gen_update_size(lruvec, folio, old_gen, gen);
> +	if (lruvec)
> +		lruvec_unlock_irq(lruvec);
> +}
> +
> +/**
> + * folio_inc_lru_refs_walk - Update the folio's LRU refs and lazily promote it.
> + * @folio: The folio.
> + * @lruvec: The lruvec the folio belongs to.
> + * @vma_flags: The flags of the VMA being walked.
> + * @new_gen: The gen the folio is moved to; may be unchanged.
> + * @type: Returns the folio's type: file or anon.
> + *
> + * Similar to folio_inc_lru_refs(), but for the page table walker and the
> + * look-around. The LRU size accounting is batched by the caller for
> + * better performance.
> + *
> + * Return: The old generation the folio belongs to if the folio is still
> + * on the LRU and not in the newest generation, or -1 otherwise. -1 means
> + * the folio should not be promoted and @new_gen is not set.
> + */
> +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
> +				   const vma_flags_t *vma_flags,
> +				   int *new_gen, int *type)
> +{
> +	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> +	int refs, gen, max_gen, ret;
> +	unsigned long max_seq;
> +
> +	do {
> +		max_seq = READ_ONCE(lruvec->lrugen.max_seq);
> +		max_gen = lru_gen_from_seq(max_seq);
> +		gen = lru_get_gen_flags(old_flags);
> +		refs = lru_get_refs_flags(old_flags) + 1;
> +		*type = folio_flags_is_file_lru(&old_flags);
> +		new_flags = old_flags;
> +
> +		if (gen >= 0 && gen != max_gen) {
> +			ret = gen;
> +			/* Promote second page table access or executable */
> +			if (lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags))
> +				*new_gen = max_gen;
> +			/* First access only defers eviction of an old generation */
> +			else if (lru_gen_is_old(lruvec, *type, gen))
> +				*new_gen = (gen + 1) % MAX_NR_GENS;
> +			else
> +				*new_gen = gen;
> +			lru_set_gen_flags(&new_flags, *new_gen);

I see that when folio_inc_lru_refs() sets gen, it checks
`if (gen != old_gen)`, a similar check may be needed here as well.

> +			lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));

The old refs may also already be equal to LRU_REFS_PROTECTED, do we need
to check that as well?

But I also looked at the implementation code for
lru_set_gen_flags()/lru_set_refs_flags(), which are simple clear/set
operations, so I'm wondering whether the check is really necessary?

> +		} else {
> +			ret = -1;
> +			lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_MAX));
> +		}
> +		if (new_flags == old_flags)
> +			break;
> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> +
> +	return ret;
> +}
> +
> +/**
> + * folio_inc_lru_refs_isolated - Update the folio's LRU refs
> + * @folio: The folio.
> + * @vma_flags: The flags of all the VMAs that referenced the folio.
> + *
> + * Similar to folio_inc_lru_refs(), but the folio is isolated.  Only used
> + * on mapped folios upon the final eviction RMAP walk. Since the folio is
> + * isolated, folio promotion needs to be done by the caller.
> + *
> + * Return: true if the caller should activate the folio, false to put it
> + * back in an older gen and wait for a second chance.
> + */
> +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
> +{
> +	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> +	unsigned int refs;
> +
> +	do {
> +		new_flags = old_flags;
> +		refs = lru_get_refs_flags(old_flags) + 1;
> +		lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));

When the old refs already be equal to LRU_REFS_PROTECTED, the following
checks may also be needed.

		if (new_flags == old_flags)
			break;

> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> +	/* Promote second page table access or executable */
> +	return lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags);
>  }

--
Cheers,
Vernon
