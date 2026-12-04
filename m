Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400968;
	b=By+gsbgbBSjqo6tmsG9RGhtNAWZFoXJRsMLl5jkPfowljsVIWo4Nsp81oOTeSDFiF8LC
	 E5Cwstdca3FZn4pVMiYX7vLmEQpTLy32/nwFWql79GeBE0T0d8S5JYhpx6wt0dPq1E6E5
	 dAcnZg7Jx0WxiiP6PQAK9jGwc2yvt8Kv5r25QSlywGStTLX2+9rU8IC4UKLBDmT8O8vP5
	 5qEXwMDaw/+DhYG46Rg9+QzaNlvlyYpsWkV5PCe0NQkpSV6Tzh9CeSITIyAdfkr1dcRT0
	 ebvdeGk6zT63E7q1jK8di2ifxb0dMRRbb3KMJS/Xm1c99LdZO4gSjoju33LpQicipsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kYnwTnzqCNGUpSC93ZsXPiMmrFIXNdLlvNjXB4qV1MM=;
	b=i6VSBLFSbnH1ud65IcVHx6kMeyeA85/RutuvNfk1+tsztI05Kb4QIu1t1DSP4qOVjDhH
	 kPBqPUtYNvUa+UucD+FNbsvj03a2tAd/DZEcwR4gWKZyvW8rViVarPQvONGiyJc7ltqgu
	 y2DqyPQBakrtwvwLdpcaLHo0wF7JYnVDFKuxXUpA0AqBZBzmvJ4psct8Om3VYbczbz210
	 0q8OMUepUkw0Tmrjkp+Tti5NBompPOMWyrGw6QCTh71+FRR2Pd75bonLiZSyJKvyyVD9R
	 OfJ90QvYGP8+5rO39qYkB5fMmLXof0fQkimgZzsMQSDBs5FiTqTQccUQv7GMR0yD0HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNYobYDQ;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC66606A6BF
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 16:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC66606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNYobYDQ
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso691016a91.3
        for <damon@lists.linux.dev>; Fri, 04 Dec 2026 08:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400967; x=1797005767; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kYnwTnzqCNGUpSC93ZsXPiMmrFIXNdLlvNjXB4qV1MM=;
        b=VNYobYDQGeGCTyq+H3n1Sibap+1U8405zg1HonraxdbYBio678HDkakFdj/0twKiqG
         R4q0YoiX7Jsk4MrK0UT/CEcWD8HNaOOH3u7YJiezTwZUi8eueeZHpV9vDrudL8G2Ff6h
         Y+ka3yEp6ffBv3shlTpBqywGuWujgGPLlaJh3Q73aWUPS08IiS4edY2R/wNDKGZF8zlq
         jBBR+HxQNluh2to7zQM92zbEFU2iWZ4eOh3OmoM6U4bbuULlba8jOJAPQvICmJCi9Y4m
         nYbD3IuYn269V5OJsfOFnUK4G2s0B8tymyQBQ0Inm3zV5kO1JfbCx8IX/ESIzoc0nRWl
         yPQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400967; x=1797005767;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYnwTnzqCNGUpSC93ZsXPiMmrFIXNdLlvNjXB4qV1MM=;
        b=BhzIChvDgtitWObqO61jFVx5s/9T+8iCdxjqLOapaNS3eMvx5MTS25IJE5SoKM3Crg
         Hupjm9qJhVSvRuMJaRA7yDCGe/BdR7ENj3Ms0f9qdbLANKmOz3XKwRLZYj+0bnidSBdF
         y89ZjAM9nMx4vK5ptQgba66HMXwdTJhFOiECagQsToWsqF4W/Hp8GHX2snugnUF6C/SM
         +II4YdjMdASBnCVqFV8MFIa05/hn0R9O7/gq7uJdlfSij/vP0C45dQjuz58Wzvx+EtNC
         chHUmQyfHi48pW6hhgIvp4sTGuvKBYnUoth68pwDOSEG32o7EYWSOE0j/aLtXuqTf3wP
         73aQ==
X-Forwarded-Encrypted: i=1; AL+hErFKrdm+NfrUwMZG7kbMRejg/8TodmesXlz2dYCnFUIaHzkXS4KV718ENhK9IQhmbWy6d7M2wA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH797Vh6cXhIEJlepqsykEXjzjtjG/vImH7Zpi5qlbXBrUXW29r
	N+Lkp7QMJpoRLfbqCoD3v6LjNk3ujhFchD1ZkKrG5VJkjk6Ez1Nzo8/8
X-Gm-Gg: AZFdTZepvTdkd64sm355Ajwhlem4CrxG8GT4bOCBnrae3rvXnDLgO8eiRr3p/PEeP1P
	vHSeKg4VjpqXD72HLyHIk/HX5tmWOb5Zh/yCCs/N4MANbftRnKuvG5kb7uWgqOV8O1QvaKesXaY
	M/N+V8Rbe6siusnwA9U5upJF1q0cotzDpKxreJ+x0iJIWj1bkbJ01aHIbtdifPlOxs4Z+DvDZCT
	LId8uzznDA+rGxLZCK6nWPO0edmGS8ET+AwoL+scznJGHypGcej/pDx363pFD5o90vZ78MQ5KqO
	5eWS0yYEnmj2tEJQ5LWEzBDfIqIZfaYAyaNTSR+IdR86QXh4EYImSnVtuJgAOScUPAOQlMyPuAd
	QoFVCA4xKM8jfY2FiB07o1ej4U+4P7aYhtXY/cKY07pSu/wS+ny1NaIumhSbvanNHDFiIf2d1wJ
	DK64pxxH9tpW+P4hR5v1M6roWgdtigZT7najNK2hvig1M8hJ/28wXqAPKQw5tcxJ2rtsRsKY50u
	EEvigmtIijVlnKS2es9qn/gnOqDVMZll7zg4gTCm70KPrm56o/mTqdzrcynrzSs+PVo0iMx8Dvn
	8zIbE5aqsLQW398psRjKIluqGoZiryBKW3ZZjykz0Onr8dIfY7pfrF9rabr7Tyj3aa/1
X-Received: by 2002:a17:90b:4d09:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b5e0537631mr2148688a91.6.1796400967217;
        Fri, 04 Dec 2026 08:16:07 -0800 (PST)
Received: from KASONG-MC4 ([115.171.41.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm10575433a91.8.2026.12.04.08.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:16:04 -0800 (PST)
Date: Sat, 5 Dec 2026 00:15:43 +0800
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
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH v8 09/19] mm/mglru: move add/del LRU size accounting out
 of lru_gen_update_size()
Message-ID: <axLmuOpz0tq3eZHP@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-9-64f81c876c15@tencent.com>
 <sashiko-outbox-248630@kernel.org>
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
In-Reply-To: <sashiko-outbox-248630@kernel.org>

On Thu, Dec 03, 2026 at 08:26:34PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/mglru: commit message omits motivation for
>   lru_gen_update_size() split
> --
> 
> commit da4881038784ea625ea8045aa76a7eaaebdc650b
> Author: Kairui Song <kasong@tencent.com>
> 
> > mm/mglru: move add/del LRU size accounting out of lru_gen_update_size()
> >
> > Pure code shuffle, no behavior change.  lru_gen_update_size() now only
> > updates the per-generation counters plus the promotion move; the
> > addition and deletion active/inactive accounting move to
> > lru_gen_add_folio() and lru_gen_del_folio(), which know the generation
> > and can apply the active-window test directly.
> >
> > The unevictable case is untouched: unevictable folios never enter
> > lru_gen_add_folio() and keep being accounted by lruvec_add_folio() as
> > before.
> >
> > Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> > Tested-by: Tianyi Chen <hi@tychen.cc>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
> 
> [Severity: Low]
> Could the commit message explain why this split is needed?
> 
> On its own, moving the active/inactive accounting out of
> lru_gen_update_size() duplicates the delta, lru, lru_gen_is_active(), and
> __update_lru_size() logic across lru_gen_add_folio() and
> lru_gen_del_folio() while still passing -1 to lru_gen_update_size().
> 
> Adding a sentence noting that this prepares for folio LRU refs based
> active/inactive accounting and making folio_inc_lru_refs() lockless would
> give reviewers and git-blame readers the missing rationale.

Hmm, OK, I can mention it's preparing commit, but really, I don't think
this should be reported as an issue at all :/
