Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611550;
	b=W3igQoomjRyJ+zCQ6GaZ6MUL6phRbwj6CX5OMsl0fvNZ9zo/bKBFu2qkJyhEk7It/dcX
	 +ldW9cxPEMD76fWHnKlqMBj68SAgUFd4FAoiJnn8sm2+WQ3z4LQJD7bruAS4g+nWIty7V
	 y0jPqhADfx07GrY12V6I3X9a2RhQ3qFaFAKelm1S9E4O4/xIusxy+ryh1v7nhypC/1qtE
	 nq610yRYSzxFUy1YvaTz4SmLdjiiSs5HFiL1r6rnJlUP5Ltil8Tn/MAzmw/pz/BlhuZ3W
	 V9H7nHN378eqOn8I4F96Zb82E7JUDv7w3LDHC4TnnmY32hWPM/bpTqytIgbdfSVa6Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yeo/ivXwKObtjL9NVj8zbkfoF7Y0XFErryLflKmvUl8=;
	b=B2MTjJYM+4lygVO7p03TYGTBELbWMPYzPXy8dpmwkH0qdNdAkRr2Kft/C3Hnc0tqiHXD
	 FoncU12p08infl+BIm81j25AN3geuJNeQsJfxFenUeqqFcUHEljq8qgTzITnpsfpftS8G
	 nmaWPww6DCYjP9gdqNnjbgL8QzgXg6bzZ5HuLOskQL9xVlUFaG+Avucs5/tidOH1B3TDc
	 cU6P/dd0/4t5C5/4N1zoLtIfE4bHEJxSzzw28WBMav8R3V7TfAajWUDmj82HfRKvSbZS1
	 EVShff7lUfLv4vBa4SeAMHUEJU2Go5RuM1VBDucjl5WQoys5rjk73nyCp51p9cbifZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bD/FlKbv";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF51606A31F
	for <damon@lists.linux.dev>; Mon,  7 Dec 2026 02:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bD/FlKbv
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1486168b3a.0
        for <damon@lists.linux.dev>; Sun, 06 Dec 2026 18:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611549; x=1797216349; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yeo/ivXwKObtjL9NVj8zbkfoF7Y0XFErryLflKmvUl8=;
        b=bD/FlKbvp2JGEZEVkbq0wvzk5Ths0SWlXIxIrgTfVhaJ42nPZbLilWaTgrou54Q1Fh
         RYZB6EI4SLhVcAMQlAKZy9z893JDpianVgYiQx9+6sn7O41IJmpxgyAgybGoA7wLFXHs
         kB61dZL7Fb73oabc42Gn8HRC+MnSt0Beg56yUiQMgf6cAtdlg8Dfl1an3J+T4FS2QGEp
         1FJNJ19x+gkYkCSd9p87P2zHcv9cie+02L7F0RglWLaMoU9Wmhb8ddIPcFv0JSkBWEq2
         lpRDWPuS7zhVbZ7q440ClUAjLNt1WBKENcZyOKTfhrM7l6b9VRel2HM7U32GjwAFYgU7
         3CjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611549; x=1797216349;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yeo/ivXwKObtjL9NVj8zbkfoF7Y0XFErryLflKmvUl8=;
        b=ZdUTFFpmzWY7VQnyPrdXAa4/M73hwz9CxDbjsEmSS9maOpiy7MH8obnnnRFlswJj8t
         V681eon/DQBzmNKevgfWXOMny4cB6nGhw9HnR/CyTZFkZXUivSK4/HDkmfAjugI7C/uJ
         vnX+Cklw6drhvQ8HzHxc5uuuu3Pth9GjYihLtIOuL1T3+DI+YsFsSok2pTbiH27hjMTk
         jQ2nPEJZdLAGe4+3fPQInPGC3+jQj5WbCPAiQPms4BarA6mNAhcxwtGLAXzOx7vN2qlV
         90v0GpvIwkPx3g/vAGKgH/cXTi5LQOmGRoaIK+8wCu32DLTl+oua3BFNvhYUkIgBxUV4
         A5wg==
X-Forwarded-Encrypted: i=1; AL+hErEri0TIdVNEAAPGYpKcxDAdmDS4OYhvd+yg5DyXOyEkbFKyMYgtL8xzg7MxKg4Zhsnyr8D38Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z8zSEVJLKV1/gyqtuTLYZOZw8aqXzSbxYxnjkMfc041IE217Dij
	TxuKd09mK3Q95zo0XUIHr1WkStf59oGa34g3CAKPGDf1+kosXDPuzLFG
X-Gm-Gg: AZFdTZcN2pXCDNJDyZwgTejgH6fE0VUtrHQZEtj1cR7S3pEkM9mlXn5+K4FXSR355ZC
	hV42bnGdPs0Tqk4lV5toFvQepjscD1eZjWNZQ4BymQVNyQwLzUo73WV/5yg36MlgwpoTLyEOaR2
	qQqNaR3mM9CgpEYTUE41IgOVdrKsJ/GrcquJjBkM4AOQl2mO1sdKmmcURN6MfF2TKZJNbOlc43z
	Cd538CquQX3eAsC4cXoTCXSn3pKZlbs6SPIGzZf1+hJnKoXO8SPyjYsv0Rw9LrGuGC2AW0Vghu2
	dL2W+nRcgJYNt6E9QhGgU7t3mOlauu9isLi7jsCiY25ZBwL3hz74w4kdqczT1DdeYyLw8N9BmUt
	DbX2Av8RVDMF0zTLMGO2oVP+HTzCBV/iyU0S7ttaXWXBaxoLNy7f68y9VtB+vQfJthgDmn9wGom
	cX30NhqiqkrhZBQA++9ZEJRxaQb+wTj5/YwHYnK/tf0Kn9yZA4Gtp/ufrQ+JmZrXcSd/sxejLQ1
	5Xrbt0Sq7BJFu7ZEoH2fYfO5XxebYFeh3JyQ+QHMbnYxe9rfnEyJp7wo3kSMeig8irnn1QJAgXu
	wArOhBDtCM9/3XVlLhVP8yhM785qxQLT7Fl2RVaG3ys=
X-Received: by 2002:a05:6a00:4149:b0:8e1:e58e:75ba with SMTP id d2e1a72fcca58-8e1e58e76afmr1085390b3a.23.1796611548300;
        Sun, 06 Dec 2026 18:45:48 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e298b5517csm173753b3a.3.2026.12.06.18.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:45:47 -0800 (PST)
Date: Mon, 7 Dec 2026 10:45:35 +0800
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
Subject: Re: [PATCH v8 07/19] mm/mglru: frequency guided workingset promotion
 (MGLRU-FG)
Message-ID: <34630c50-3448-4afd-b69f-fc3ea7d5e20d@gmail.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-7-64f81c876c15@tencent.com>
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
In-Reply-To: <20261204-mglru-fg-v8-7-64f81c876c15@tencent.com>

On Fri, Dec 04, 2026 at 01:02:38AM +0800, Kairui Song via B4 Relay wrote:
> From: Kairui Song <kasong@tencent.com>
>
> Complement MGLRU's eviction-time tier-PID protection with access-time
> frequency-guided promotion.  Introduce a unified set of helpers based on
> the referenced (access) count of a folio.
>
> Like LFU, this uses access frequency to distinguish hotter folios, but it
> still reclaims by generation: the generation and the bounded refs together
> form a "logical refs" count.
>
> Accesses increase refs; refs crossing a threshold trigger promotion, which
> moves the folio one generation newer and caps its refs at a lower
> threshold, so a folio in a newer generation with lower refs is hotter than
> a folio in an older generation with higher refs.  Gen aging then lowers
> the logical refs without updating every folio.  Accesses from the page
> table and from file descriptors are balanced with defined rules.
>
> This limits protection from old hotness at close to no overhead, and
> enhances MGLRU's ability to distinguish hotness levels over a much larger
> range.
>
> A folio's refs still map to a logarithmic tier just like before, but with
> more formal bit definitions and more finely defined thresholds:
> LRU_REFS_REFERENCED (1), LRU_REFS_WORKINGSET (2), LRU_REFS_PROTECTED (3),
> and LRU_REFS_MAX (7).  The PID controller can still operate coherently
> with the new FG promotion, but the protection ratio is softer (2:3 -> 1:2)
> since proactive promotion is mostly good enough.  The setpoint now also
> spans the cumulative mass of the tiers below the candidate instead of tier
> 0 alone, as the new thresholds are fallback tiers that a folio never falls
> below.
>
> By making use of the newly defined thresholds, simplify MGLRU's usage of
> PG_workingset and PG_referenced: they become the low two bits of the refs
> count, with the higher bits provided by LRU_REFS_MASK.  This reduces
> MGLRU's original refs count bit usage by one, since only one extra bit is
> now needed to record a max referenced count of 7.
>
> This doesn't affect classical LRU, and it addresses several shortcomings
> of MGLRU's file-descriptor cache protection:
>
> - Long feedback loop: protection is only activated after enough re-faults,
>   by which time the hot folios are already evicted, or no longer hot.
>
> - Limited tier resolution: once the refs count saturated, MGLRU could no
>   longer distinguish hotter folios within a tier.  PG_workingset also
>   forces a folio to stay on tier 3.
>
> - Eviction hotness reversion: because PID protection activates upon
>   eviction and always targets the LRU tail, it tends to protect cold tail
>   folios at the expense of hotter head folios.  Once the tail folios
>   consume the PID protection budget, head folios lose their protection.
>
> - Additionally, the PID cannot distinguish the access time of folios that
>   share the same reference count, and there are only 4 tiers.
>
> To achieve a frequency-guided framework, this commit introduces and
> reworks the LRU_REFS related helpers and definitions. Most of the work
> are done by the helpers below, check their inline comments for details.
> They collect references from different access channels, following the
> same rule but different context:
>
> - folio_inc_lru_refs(): Called on any cache access (folio_mark_accessed)
>   or page table access.  This is the main helper: it promotes folios
>   according to their access frequency. This performs lazy promotion.
>
> - folio_inc_lru_refs_walk(): Used by the PTE walk path during aging and by
>   the batched look-around, both without the LRU lock.  This also performs
>   lazy promotion.
>
> - folio_inc_lru_refs_isolated(): Used by the rmap check before eviction.
>   The folio is isolated and hence this doesn't perform promotion by
>   itself; the folio will be added back to the right gen upon return
>   according to the refs and PG_active placement hint.
>
> Refaults restore the saved refs, capped at LRU_REFS_PROTECTED.
> Fault-driven refaults with prior references also set PG_active, keeping
> the stronger protection for page table access.
>
> Consequently the placement hint for newly added file folios also uses
> LRU_REFS_WORKINGSET instead of PG_referenced, so a folio accessed only
> once now starts in the oldest generation rather than the second oldest.
> The previous one-generation grace was an artifact of the fault bias which
> is well described in the cover letter of this series, and it depended on
> LRU drain timing.
>
> PG_workingset and PG_referenced are no longer independent flags under
> MGLRU, so existing raw folio_test_*() callers need to be adjusted, which
> is covered by the following commits.
>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> Tested-by: Tianyi Chen <hi@tychen.cc>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---
>  include/linux/mm_inline.h | 107 +++++++++------
>  include/linux/mmzone.h    | 126 +++++++++++------
>  kernel/bounds.c           |   2 +-
>  mm/folio.c                |  49 +------
>  mm/vmscan.c               | 342 +++++++++++++++++++++++++++++++---------------
>  mm/workingset.c           |  47 ++++---
>  6 files changed, 418 insertions(+), 255 deletions(-)
>

I carefully reviewed each patch, and the overall design is excellent.
Thank you very much for Kairui's hard work.

I also tested it on my Fedora workstation, and the performance gains
mentioned in the cover letter (SQLite+grep, FIO, build kernel) can all
be reproduced normally.

LGTM, Thanks!

Reviewed-by: Vernon Yang <vernon2gm@gmail.com>

--
Cheers,
Vernon
