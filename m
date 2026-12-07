Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609868;
	b=RuD+ZdV0Ec9o+5VwPThLBeixRdDJyTxevAjAu4Pk1sju0k3qVDb8/GPbH54lXYq3kVqv
	 eYX4127GDGCsreSLllpZSpNMZ6yu/U/lAkCWS7G/F8Hq/bQ8YTzaZBEo8v/vQrvv6Lsfv
	 VO4XHessAjxDWD7OBaTfZgBfKBXMPNthUDK7129ojzn9tybmR6F2QS8Ad2W/1eN+Qdt47
	 1cjvgRBht8CEaTGtOObKi2UIOVX/700q27VVpiEoRcWVHlD8ys+kGZsS3iXeL0jM8Lenh
	 o0wf/0QGQH1hcu0s/dq3He13TzqXLNtTOpqH5M8qfXlie2W/Wmd1+NkrUI2lbFjDQfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Nx+EFSDn24E2qs0TB0JkHa/AMej8TkBpznr+RnI05j0=;
	b=WoBWCtrbL0YgFhff4lxUm/sF9b8pAx3vfvIfMwRtIaj2T2Najlyf9pamDKhQbQeuz9Rd
	 4B3YamvKg5t4aQcQvZjyWE/p31uq69SsHv0VYZ5jbOARus4YWpudfIoq2KlIuP4/SC0fK
	 lAI1D1XdeeuUEQ41IyvrjmYeBcF6PTUCv0uYcWC7wesy8P0Mf14ktGMdNIReM6obi/RGg
	 7Fh0F9R+d0rGzhXS9T/9cpXNz8Lgi/hFNdZdTjIVOmWI4iio6ItsMwunPTiLnmdi3CmQr
	 cf2STTMhqaFG41RPx5IvldWMe/1E201JiQ9Koo7BaChHPNKBgwDAPUdzAFBkGD2W3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgDVLQFs;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38992606A324
	for <damon@lists.linux.dev>; Mon,  7 Dec 2026 02:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38992606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgDVLQFs
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04bea9a93so27385565ad.3
        for <damon@lists.linux.dev>; Sun, 06 Dec 2026 18:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609867; x=1797214667; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nx+EFSDn24E2qs0TB0JkHa/AMej8TkBpznr+RnI05j0=;
        b=QgDVLQFsRArTcv0JCjvDl0eVAJUC1kU1hRvJIIkuNkxsPdb7/H9RqCSmKebB/bKEO5
         dkDg32az5N761VUG+p0H/mXovpd9iqY/uKi48oTLdqoFlMn+6XQyouTZDxXNy/Z9MYlP
         vAcF4Amg5TGnNKLgRSc/ZwdU2Z+fq0GsIgWLNC9LiPpROIKAo69spX13ehlOz/o+5k66
         +atYmSnJdo/dbdilEb1RkPyR/rdqhR/w1ODgSZmFPuGN3RTjC/8BCHMQZC//saegA+sW
         stUOP1ZGxDFQ63pDakIGBDr8WhcRPyQsTA3+WXzcE4OdfElHt8bHGSJ9qQgSnFfdjN0N
         AQQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609867; x=1797214667;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nx+EFSDn24E2qs0TB0JkHa/AMej8TkBpznr+RnI05j0=;
        b=jWY0X/ZaDqqvT0r0JIdHzTWloN9o+jDjH+uUp7rR3H6x9LT0HCl3Dt2VthcR1ZH7Jk
         owD8FHzCOGayxnCOe76c/x8dKBaitjP9CB0+Cr5+PCo77aAFesNVYHtv+w720/K1U8/N
         D+zBOa2LnpyID/lwEjbtQCZluvco9VMQ0dRbrItKU9mUYnqjfmdGhONGZrAtQuPEnUyh
         UygOV907vF3O5rwWP55xGD24PHFevyly3L3kk/Ukq9OXE4EC+sah8t06Msull+z2oCzk
         7glMNAC+ZMu10X5LXxaErN5Ju0czATyJVFb8v3OKYWZhk3+0+I4we4bVI5lsT2KQkwEa
         uT6g==
X-Forwarded-Encrypted: i=1; AL+hErE1LVcRwc32gElJXZ0IQNV9mmh3uLl1GGfvLBE6VP0XqWuLmTA+Buk/3z0VpRdbYH1T3yrl0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHn4bg+XbTm04rTnYe1lkcG38KjiQv+20spfnAqg3Ptp8bHJXDD
	RCVDJ10INYygHpXHLeyCnIt6wMp79i/hKWu3pT6FfjbRrAJplBY/vbkB
X-Gm-Gg: AZFdTZd6H9RESgamcaDQHpZvL4yV9rOxTAg0TVwDdPRuEvIXh5EVgDipMKHwTCdpEjf
	J6M8G/+4KuiVxTUUFbBz9LFCVp0SUN0j/uZv9vp7DR7pw7EdCdIPOkFi3he9AY8103n6JTwZ8hv
	g+7Iq6TuC6cZIq3m5yZpVU5+WAchGwogtnGse6bEp/yOQWJpXRiMxFy6Dd2K2F5y44zJ7jqjGIy
	EhTs3sTzp6dwLtRdy5lZW3VHWosnzJZViB8a2gLV9eB08fDwUgh6LmIf66q+/THSljOuXhO0mby
	Pu/eqyo9Qr8dK1KC+sizjTJrGSo1zjnIHGvrcYeCcKqGlSTYJ4cF96JSnf3MEQNeY0/B7niYA/D
	ef9HtAqeU8nyhaVn3/6LtOuBYQZW3/Gfe/EX/at7s1n4t3+jIiEZbrHO2ViBqgGAxMWikBWeFy+
	zmCR5d2fNUIPT/LT1H2UTqErJLnBWa666M6e+6J+NLUNuv3pj6MWoDIkunW1KYJ7b17+NjwlQY+
	SHsOg1/fQ7B+A5pFmhSLwGfU9AGhCK00CQeHWUGnHRULE9PnDQH+SRKpY2iWhnSrJtsUna4XQRb
	maLIBlOWXCqeKaHGEzS0nxWOa1NbJVtUq4+HCvyLvbEw
X-Received: by 2002:a17:90b:3c87:b0:3b4:1877:8d31 with SMTP id 98e67ed59e1d1-3b5e06a52d3mr8152745a91.55.1796609867166;
        Sun, 06 Dec 2026 18:17:47 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm20376805a91.8.2026.12.06.18.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:17:46 -0800 (PST)
Date: Mon, 7 Dec 2026 10:17:32 +0800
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
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, damon@lists.linux.dev, 
	linux-doc@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v8 10/19] mm/mglru, gup: mark folios referenced via a
 fast helper
Message-ID: <315f48c8-a85f-473f-bdf2-455d8dccfbfd@gmail.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-10-64f81c876c15@tencent.com>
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
In-Reply-To: <20261204-mglru-fg-v8-10-64f81c876c15@tencent.com>

On Fri, Dec 04, 2026 at 01:02:41AM +0800, Kairui Song via B4 Relay wrote:
> From: Kairui Song <kasong@tencent.com>
>
> Introduce folio_inc_lru_refs_fast(): raise refs from 0 to
> LRU_REFS_REFERENCED via cmpxchg, or just set PG_referenced for the
> classical LRU as before. No counter update or promotion is needed,
> nonzero MGLRU refs are left unchanged.
>
> The classical path is taken for a folio that is off the gen lists while
> MGLRU is off, not on lru_gen_enabled() alone: while MGLRU is being
> turned off, a folio can still be on a gen list after the static key
> flips, and setting PG_referenced there would bump its refs count.
>
> That check uses lru_get_gen_flags(), so move the helper out of the
> CONFIG_LRU_GEN block, it is now built with the option off, where
> LRU_GEN_WIDTH is 0 and LRU_GEN_MASK is zero. Keep the decoded value in
> an int so the subtraction of the offset-by-one encoding cannot fold to
> ULONG_MAX before it happens to avoid -Woverflow error with CONFIG_WERROR.
>
> This helper only aims to be fast, it exists so the gup fast path can
> stay a fast path: folio_set_referenced() would corrupt the MGLRU refs
> count, of which PG_referenced is bit 0, and folio_inc_lru_refs() is too
> heavy, while this one only raises the count to LRU_REFS_REFERENCED and
> never moves the folio to another generation, so a cmpxchg is all it
> needs. The new helper doesn't account for refs above LRU_REFS_REFERENCED
> but that's fine for now as GUP never used that or anything similar for
> CLRU either.
>
> Convert the gup fast-path sites. No behavior change for classical LRU,
> no regression for MGLRU either. Just prepare for the following changes
> by providing a helper that follows the new convention.
>
> Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Link: https://lore.kernel.org/linux-mm/20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org/
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---
>  include/linux/mm_inline.h | 58 ++++++++++++++++++++++++++++++++++-------------
>  mm/gup.c                  |  6 ++---
>  2 files changed, 45 insertions(+), 19 deletions(-)
>
> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index e88229aeb641..0f3d1fe0e0f6 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -127,6 +127,22 @@ static __always_inline enum lru_list folio_lru_list(const struct folio *folio)
>  #define MIN_SEQ_UNBOUNDED	0UL
>  #define MAX_SEQ_UNBOUNDED	ULONG_MAX
>
> +/**
> + * lru_get_gen_flags - Return the LRU generation number from folio flags.
> + * @flags: folio flags
> + *
> + * Returns: A number between 0 and (MAX_NR_GENS - 1), inclusive. Returns
> + * -1 if the flags indicate the folio is off the list (e.g., isolated).
> + */
> +static inline int lru_get_gen_flags(unsigned long flags)
> +{
> +	int gen = (int)((flags & LRU_GEN_MASK) >> LRU_GEN_PGOFF);
> +
> +	/* The gen is stored offset by one, so zero means off-list */
> +	VM_WARN_ON_ONCE(gen > MAX_NR_GENS);
> +	return gen - 1;
> +}
> +
>  #ifdef CONFIG_LRU_GEN
>
>  static inline bool lru_gen_switching(void)
> @@ -190,22 +206,6 @@ static inline void lru_set_gen_flags(unsigned long *flags, int gen)
>  	*flags |= (gen + 1UL) << LRU_GEN_PGOFF;
>  }
>
> -/**
> - * lru_get_gen_flags - Return the LRU generation number from folio flags.
> - * @flags: folio flags
> - *
> - * Returns: A number between 0 and (MAX_NR_GENS - 1), inclusive. Returns
> - * -1 if the flags indicate the folio is off the list (e.g., isolated).
> - */
> -static inline int lru_get_gen_flags(unsigned long flags)
> -{
> -	int gen = ((flags & LRU_GEN_MASK) >> LRU_GEN_PGOFF) - 1;
> -
> -	/* Exclude the legal -1 from the unsigned MAX_NR_GENS comparison */
> -	VM_WARN_ON_ONCE(gen != -1 && gen >= MAX_NR_GENS);
> -	return gen;
> -}
> -
>  static inline int folio_lru_gen(const struct folio *folio)
>  {
>  	return lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0)));
> @@ -493,6 +493,32 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
>  }
>  #endif /* CONFIG_LRU_GEN */
>
> +/**
> + * folio_inc_lru_refs_fast - Bump folio refs count without promotion.
> + * @folio: the folio
> + *
> + * Raise refs from 0 to LRU_REFS_REFERENCED and leave hotter folios
> + * untouched. For a folio off the gen lists with MGLRU off, a plain
> + * PG_referenced set. This replaces folio_set_referenced(), which corrupts
> + * the MGLRU refs count, for paths that must stay cheap like GUP-fast: no
> + * lruvec lookup, accounting or promotion. Use folio_mark_accessed()
> + * everywhere else.
> + */
> +static inline void folio_inc_lru_refs_fast(struct folio *folio)
> +{
> +	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> +
> +	do {
> +		if (old_flags & BIT(PG_referenced))
> +			break;
> +		if (lru_get_gen_flags(old_flags) >= 0 || lru_gen_enabled()) {
> +			if (old_flags & LRU_REFS_FLAGS)
> +				break;
> +		}
> +		new_flags = old_flags | BIT(PG_referenced);
> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> +}
> +

LGTM, Thanks!

Reviewed-by: Vernon Yang <vernon2gm@gmail.com>

--
Cheers,
Vernon
