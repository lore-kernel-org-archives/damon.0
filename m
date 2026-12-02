Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232232;
	b=lwIrIpzk5bueudB2gvkTgrmtq0L9THnQOKGPMtqVFns2631rjoX5+5jKxhOBb6TiKsG5
	 mDWq3TT83boIZhhexPGgK45AwwqqkR2ZzZ3y9eyNhw+F6HiaVlNyDux77zwDEfccEnL9T
	 hCuCq9BPXrAdab1xDvl+we/Hjd+CfPYZKu/Djtte/qqivrFGGCeT4sT9fAeH7jUqpnej8
	 5WxL12+GnPYVtt2QN98CAVpkcYkH6KL0rfgmxRYCx5pOQIi4UOeZRczzrZkWh7F5jJvbc
	 xj8H1kER4jGJjpB5wnTZx3c6AYm+HmLE0A1rxJG2QyUorsbtPkqlKOXwgm2yIMSSFIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=hfMZY6pWU9VuE8rbC+zq4eaIllsn7WtpGri93fUlVrM=;
	b=232KMitYqKdj/agM77+xNNwsVzC1rff8EpHKYMsr6hQlNpLurhAJdX7jsszF97RRs7nw
	 riDzcBtHOCQLzSQxpN5k/8ncJbLVK19GSNKuYFjdXX0432ajwiHM62gaJR5trscilmyAR
	 2OdFnEch3b1+e8ZPMJY9aCnE4ltqLOIz/ZNZjY+z5qiSpp6xYcF4e5Ea8PEN7UGhOP8j3
	 uOANRCNZkkXHmXW03IAfikmBnju3KNtjM8kwDWB/IKytOQJj5iNKnTXR2so5nBoPA2lWL
	 CwmVnpSBanc6VgTRHvaG2njkjgVoZNZhrCSUU/OFWQMhhCuF7iB1V3f6WP04+3baDOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eb6ngsIM;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B215606A322
	for <damon@lists.linux.dev>; Wed,  2 Dec 2026 17:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B215606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eb6ngsIM
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so7551814a91.1
        for <damon@lists.linux.dev>; Wed, 02 Dec 2026 09:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232231; x=1796837031; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hfMZY6pWU9VuE8rbC+zq4eaIllsn7WtpGri93fUlVrM=;
        b=Eb6ngsIMvhTJKlZ1lbOuar5Y9HyQ704EkhloH2ZFzs8AUZyB7Tb2R3pNK4V/n/g81O
         3q8fTrMykU45T1Pvpz8Fw1ME5yGYYj1GQcSzRS9coKPJ9hbbgv/25cuU0d2No75d+Zcs
         ajoz0JgGDF5RzwtG/XiFiUi8hKpg5pDnG4/XDfD1rThS7QTs4rnxqo//ozMdDUoSTnkT
         XQ681e2ZFcxH13WycEL7CVi+KNtAHU1s4ziNl6aRdGKHVzdQjOIl3/lcLfwcWTAbFVQC
         oY+7tLhdzGlnlu07IYyoX5QIRunpkb7hsueYt+KvlCVtEIQOnUDYe2ROeL36Ac96yV6t
         N+XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232231; x=1796837031;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfMZY6pWU9VuE8rbC+zq4eaIllsn7WtpGri93fUlVrM=;
        b=cysdGijuK/VJ3mxKiHV6u8gcl6xfKnEX9lNtkg88nassiIx1Bj+Fbd+wCB2rXHis3n
         q4KQfMUAfvUyvi1wqKArlkVgCwYB+Z290mDEZxd8093vGidXM9BwvrsCfHnHSiMpI9F4
         l9/rmus79Hh4S36fL7/sohB37LKMK0FdkABF/TdjRhYTexQ0vfPT9We/v7Y31RTCcPSc
         kDjzqBqaYeBFGl/cBAbb+9pp5x1XgiXQzW4mfm5MTeP5tQgyKX+XzRwD7uXOl0eiHLXi
         X6N2JEk0ccdhFHA+4IfqZf9tMeNsg4z8ahAuHhYlU33Gd88uZj591+hrRf0AhLAZ6LDF
         uV7Q==
X-Forwarded-Encrypted: i=1; AL+hErEx5A0wV81gmkW0DoMmpz6U/0L6j4onDorcvA723GkSbKQgIu42pJdwAQErKnbvTIFFudQf0g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9GH6MqeRFklQKFylGjOnsdsOb24upo693q51NwUAqD6l0yBRvU
	o7iIVMBB1UdUF3JkppUKdP1ULuLtHOnlD/zj6zu1U8C4fI5j6wMLJbp8
X-Gm-Gg: AZFdTZd0zLGMnXXN01apXzWQqFYXFk4vyprLpsq41/7jQha1ijoo6tCbETa3sSxe964
	uvDKNvupt5zwelaDxAgRnyDqdriBAdd0dMV9QRk0tjdgO04+w/Xcmu8QelAKWNrEtmIk5GVpZZ0
	3eGLj3XcuCC0oPFiUcDD1BlRla8YH+i2vY9tNpkqitttcQWijv7zC3UR5JMs0F/xpNzom5q1m9P
	BV1qxxHo9L9xtcPcMMbxstjbxPQDFe+f3A7REwE44H3PccVS0YzfKYuID28Kmjxoq6YhHK66fxA
	yRob02SzefeOl1BJ26++S1w2uZXmplx/tEay4nNL2M67j3lGF8S2sQHiX7KXgm/XRyBO5pApB5y
	hm/k+ezvcrZFFyNnvO+t0hi/ndkvtdyucC8/QJMOdDf1Tq64WEv6auwEnE4NQNQylmOEUHwOGBb
	3xRSStIOjYqVSbDuPVwyiQKUwNy87daDvoeIxh3w3jJfNF/XZEg/aMbmC/JbVG9ItEhzcnozqdY
	AXy6xaEqo0oRNvoymvGQ6JYR/HSr0uH3Co3BjbgKBCAAqHcKfMJCVSYAebIPIEr1kok6MYMknag
	QGUrosC4MdfzWWhsYPuLw1wnG3L44WmaU79PTWQ719HZCq2sywIluo5Io07g68yXaGnK
X-Received: by 2002:a17:90a:ec86:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b41c9b2ddamr41570028a91.18.1796232231226;
        Wed, 02 Dec 2026 09:23:51 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7649efbsm119434a91.3.2026.12.02.09.23.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:23:50 -0800 (PST)
Date: Thu, 3 Dec 2026 01:23:36 +0800
From: Kairui Song <ryncsn@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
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
	Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, damon@lists.linux.dev, 
	Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
Subject: Re: [PATCH v7 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
Message-ID: <axBTxVM89stA4yL9@KASONG-MC4>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
 <20261202-mglru-fg-v7-14-5965a96d86d0@tencent.com>
 <sashiko-outbox-244206@kernel.org>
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
In-Reply-To: <sashiko-outbox-244206@kernel.org>

On Tue, Dec 01, 2026 at 08:31:15PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/madvise: open-coded LRU and MGLRU ref manipulation in
>   mm/madvise.c
> --
> 
> commit afb8e93f4729e4e9ddecb1a2901862b67ca1c853
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/madvise: adapt for LRU refs based operations for MGLRU
> 
> This commit introduces madvise_cold_prep_folio() and
> madvise_pageout_prep_folio() in mm/madvise.c so that MADV_COLD and
> MADV_PAGEOUT update folio LRU reference counts and workingset state
> appropriately for both classical LRU and MGLRU.
> 
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index 66600e82605c2..c6c2e8189f4b1 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -359,6 +359,38 @@ static inline int madvise_folio_pte_batch(unsigned long addr, unsigned long end,
> >  				     FPB_MERGE_YOUNG_DIRTY);
> >  }
> >  
> > +static void madvise_cold_prep_folio(struct folio *folio)
> > +{
> > +	/*
> > +	 * For the active/inactive LRU, a folio demoted out of the active
> > +	 * list should have PG_workingset so its refault is still accounted
> > +	 * as a workingset refault, and the referenced bit always needs to
> > +	 * be cleared even for inactive folios. For MGLRU, MADV_COLD clears
> > +	 * refs in folio_deactivate(); MADV_PAGEOUT handles refs after isolation.
> > +	 */
> > +	if (!lru_gen_enabled()) {
> > +		folio_clear_lru_refs(folio);
> > +		if (folio_test_active(folio))
> > +			folio_set_workingset(folio);
> > +	} else {
> > +		folio_test_clear_young(folio);
> > +	}
> > +}
> > +
> > +static void madvise_pageout_prep_folio(struct folio *folio)
> > +{
> > +	unsigned int refs = folio_lru_refs(folio);
> > +
> > +	/*
> > +	 * For MGLRU, clear refs below LRU_REFS_WORKINGSET and cap
> > +	 * the rest at it: MADV suggests the folio is cold, so the eviction shadow
> > +	 * should not record its hotness in the high tier counters, but
> > +	 * the workingset classification is preserved for PSI.
> > +	 */
> > +	if (lru_gen_enabled())
> > +		folio_set_lru_refs(folio, refs >= LRU_REFS_WORKINGSET ? LRU_REFS_WORKINGSET : 0);
> > +}
> 
> [Severity: Low]
> As reported by David Hildenbrand (Arm) on v6 [1], can the LRU and MGLRU
> reference, workingset, and young state handling in
> madvise_cold_prep_folio() and madvise_pageout_prep_folio() be moved into
> folio or reclaim helpers so mm/madvise.c does not have to branch on
> lru_gen_enabled() and manipulate LRU internals directly?
> 
> [1] https://lore.kernel.org/r/fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org

This is not really an issue, it's a clean up, we will do later.
A proper cleanup may need more attention and review too since it may
change some more generic helpers.
