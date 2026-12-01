Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091125;
	b=3+LKfWIFkz8iqspanXemmHKaqc9Jni8JvJem2UfrEZbIWBPBagF5pifJFnTCu7BLtdQE
	 knzt0kI9vKyat6f2BKpWJ8J4csrt5JI29VB/Ol0SiTvRHHOtv/HhzPJpifVd2/ep9q8f/
	 U0nPs6h+MxgBEVoIfPhIqBQAuRFfXcCoXUFQtrAaWgBNZgKSKJckkwoP5oBk/aVAU6rL4
	 ebBv7dsPbBhD1swusGBgGLDLHzm3M2ZUezbIy8mGf3IyODei0/kFapgn2GJJTyiEUIhH/
	 AS0H6r5tz41JlZKiKqw/1Bjn7eCyMLVauh/EmJkLocn7G5GLivHIG2sf+luwi2VzduQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
	b=5FHd5llxuNV0jJr0y984wY7TM1MJtooUPtRjm+U7Z5WmlUqloJBWF8GRJwdE5KI1qlyT
	 wbH8PAORSKRpFb0Mbg0FuAVuqny4BoU3fn66rgV6xzSO3y6I/rrCBUQVxnzGRtYcNo5e0
	 zlUn01HB02jgUZuns9gN1oSHzR8DOr/yyDu49P0FB8zHD01OC8dJaXO+N6K8kJOHGN1DQ
	 QmR+3Q94Z3Od1UpkBxMzHkGDPF4yAuSz00bYsUWGDvzCUL+O7sq5PBu34rN5QFCZc3rPp
	 2nR8hPUdNe5sj/373P1llkcWcXBC1opgtvQdLgy4trtJrXZVVZgHe73GITvFJRaP4Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7jGYC2d;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6B1606A327
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 02:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E6B1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7jGYC2d
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f01f296937so83086445ad.3
        for <damon@lists.linux.dev>; Mon, 30 Nov 2026 18:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796091124; x=1796695924; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
        b=P7jGYC2dawP004vOgkq1795TYcJqnrpfjJDXjsAl+9Tg5V0hcSt8Y6IycDK4Drh3Gh
         R9eMmzil7qoENtc5kJdL4dFglFu2DmfzO+2tC+17RSC0lm4l5zGcaXD/YESyY8EOqDHs
         /gEVnReVH+9XjpD8UoXdGgJ/5jyX3kxYgcIf3g3fcEzwCgOwWaOPCToYDCjFdGd9OUPT
         C+k9WUpWYcrCEuiB/hWwOkRi8LQNtow2G+eQNRJWMnQPk+wSuNhx9y3e1oYe+Ki8GnCD
         Po7DlmcCsVgZC2vaeLRzLn83YYzZHlySQyzW0baEJOLzRRMpfSFD62rwcA4knJsOwFso
         FsRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091124; x=1796695924;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
        b=Ry8xEtGjZE2ZBw0uUTZnDmLu8yi3cfa/dVCMxqogGXCRm1c6D7FDxcKYFybs7W3jE4
         jf7gxrudglCaSi8i3L5xlzHUk0hxABpwQVR5MgOee6Q/YqlDflVzQa4K4eoO074NW2GG
         BXXZ7AcZcNPDxoYZlq+g2K7SaCufw8UwCMBQCtfNGnWBsDifFhMO6vGHMrQxLdQZImfO
         HBVpXIfzHl+Nf5+If0lEIWLZxFThwx81TK2bWhn6yRstaEOnHb6vnZuXS2wPAsrEFcRd
         rvT9BLCSLOq3EQiakYSYhne6BAwe+7H7vy4qK4njdcBBioLjsCckKODmJ8rPifzCtb7b
         Qh0A==
X-Forwarded-Encrypted: i=1; AL+hErGadZPegO8Ep3usxcoYRMjXgufNL6wfQ5oZG88ZU9ySX22OaWhNGWdZG9GLFiXwhxxjjM+ROw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/kAFGHhPQCGKbaQDJbMydw94UHeCgwLEqhFg4/zJxsXr7Q2sah
	wfwcJhk5Cg1XuPmG9xsWhrzvbe88tNSP0l5xeyM/GnKfO+slNmKBeIy5
X-Gm-Gg: AZFdTZf2G0V0m/u04RWX075z2RMCcMMAPPT53ZW5Fe5N4pb4unNi/0CeOAyc7KWYJHt
	wd/8nctlLIfdeyUzvdaMr0i+Lj0fJ4gMNfGZOXk8uAcTYlqGqBXhSoyZQPQJasglWK9PUKg8W+m
	pMNV51rIjXgZvkaelOzKC8ux0opYaxIqzIRDNPsjCEPefYzcY31ugLlA9bdHAy0aq/1UnraSFiC
	QPLqOSb7v1K/3BvL7chh1SbStR7ORzxokLhEgwHLXhxO4+IMEgO1NPBif7C18GRagKQFHfNllbx
	T3P4y2RnWDxBZFqWyBnoOOoPjo2LV28rI5FhMFws/7hK1hOI3QW9OApzYtZA75+IEkh6GbymUsi
	M+mN5QWPmlpcQ/ixlgK9GtjdQjNYDvD20EcCu2ObNun/TFgBKGfvKqdhAaSggaofOvr8pxgJvqa
	fTrLPAYcSVsPdkboTZnCT2JVzz9UscbMBudW8bmf0xh8jifvkUwdJklEv9WVC/g77uEzinJqoz3
	0xnEHk99nzUg4cpG3CA1N32iCrIVVtu2x5k3EMbKqiL57kPK++gRRuYL1oldNGVZ82ZvZIuOwTj
	tgxlxka/4mdNkD0lnp3Z2ydKxn93qMIUnW+0n3NAXYHhT0GZYQys2ITp7dfOCBReBQ==
X-Received: by 2002:a17:902:d60f:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f0b9123089mr229446445ad.28.1796091124298;
        Mon, 30 Nov 2026 18:12:04 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm116891195ad.49.2026.11.30.18.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:12:03 -0800 (PST)
Date: Tue, 1 Dec 2026 10:11:52 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Kairui Song <ryncsn@gmail.com>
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
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v6 07/18] mm/mglru: frequency guided workingset promotion
 (MGLRU-FG)
Message-ID: <9f9954e6-bc95-4320-bead-316423d9bbd6@gmail.com>
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com>
 <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
 <CAMgjq7AML1LeAm84P6dSA1Gd+2GxDObQf6h9_W-c9HnxVVXgaA@mail.gmail.com>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMgjq7AML1LeAm84P6dSA1Gd+2GxDObQf6h9_W-c9HnxVVXgaA@mail.gmail.com>

On Mon, Nov 30, 2026 at 11:55:28PM +0800, Kairui Song wrote:
> On Mon, Nov 30, 2026 at 10:43 PM Vernon Yang <vernon2gm@gmail.com> wrote:
> >
> > On Tue, Nov 24, 2026 at 02:52:59AM +0800, Kairui Song via B4 Relay wrote:
> > > From: Kairui Song <kasong@tencent.com>
> > >
> > > [...]
> > >
> > > diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> > > index 4e85bb520f76..27ba7fa6ddd6 100644
> > > --- a/include/linux/mmzone.h
> > > +++ b/include/linux/mmzone.h
> > > @@ -453,57 +453,103 @@ enum lruvec_flags {
> > >  #define MAX_NR_GENS          4U
> > >
> > >  /*
> > > - * Each generation is divided into multiple tiers. A folio accessed N times
> > > - * through file descriptors is in tier order_base_2(N). A folio in the first
> > > - * tier (N=0,1) is marked by PG_referenced unless it was faulted in through page
> > > - * tables or read ahead. A folio in the last tier (MAX_NR_TIERS-1) is marked by
> > > - * PG_workingset. A folio in any other tier (1<N<5) between the first and last
> > > - * is marked by additional bits of LRU_REFS_WIDTH in folio->flags.
> > > + * Each generation is divided into multiple tiers. A folio's referenced
> > > + * count maps to a tier as shown below (with one extra refs bit):
> > >   *
> > > - * In contrast to moving across generations which requires the LRU lock, moving
> > > - * across tiers only involves atomic operations on folio->flags and therefore
> > > - * has a negligible cost in the buffered access path. In the eviction path,
> > > - * comparisons of refaulted/(evicted+protected) from the first tier and the rest
> > > - * infer whether folios accessed multiple times through file descriptors are
> > > - * statistically hot and thus worth protecting.
> > > + * MGLRU (frequency guidance)
> > > + *  Refs  Tier  |- Refs: observed accesses, capped on promotion.
> > > + *   0      0   |- Mostly cold pages, readahead, etc. [1]
> > > + *   1      0   |= LRU_REFS_REFERENCED: Used at least once. [2]
> > > + * -WORKINGSET-+|- Workingset floor, unless explicitly reset. [3]
> > > + *   2      1<-+|= LRU_REFS_WORKINGSET: Classical workingset, accessed twice, protected. [4]
> > > + *   3      2   |- LRU_REFS_PROTECTED: Protected workingset, promoted pages capped at here. [5]
> > > + *   4      2   |
> > > + *   5      3   |- The tier here is MAX_NR_TIERS - 1
> > > + *   6      3   |
> > > + *   7      3   |= LRU_REFS_MAX: Promotion candidate. [6]
> > > + * -PROMOTION->-/
> > >   *
> >
> > Excellent design! Unifying the scattered PG_referenced and PG_workingset
> > bits. Thank you very much for your hard work.
>
> Thank you for the review and comment!
>
> > >
> > > [...]
> > >
> > > +/**
> > > + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
> > > + * @folio: The folio being accessed.
> > > + * @flags: The type of ref: FD access, or mapped access optionally with
> > > + * executable access.
> > > + *
> > > + * Used by both cache access (flags == 0) and page table access (flags ==
> > > + * LRU_REF_MAPPED, optionally with LRU_REF_EXEC).
> > > + * Context: The caller must keep the folio alive by a reference or the page
> > > + * table lock of a mapped folio.
> > > + */
> > > +void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> > > +{
> > > +     int max_gen;
> > > +     int type, refs, old_gen, gen;
> > > +     unsigned long new_flags, old_flags, max_seq;
> > > +     struct lru_gen_folio *lrugen;
> > > +     struct lruvec *lruvec = NULL;
> > > +
> > > +     type = folio_is_file_lru(folio);
> > > +     old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     do {
> > > +             new_flags = old_flags;
> > > +             old_gen = lru_get_gen_flags(old_flags);
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             gen = old_gen;
> > > +             if (old_gen < 0)
> > > +                     goto out;
> > > +             /*
> > > +              * Lock the lruvec if the folio is on-list. We are already
> > > +              * doing lazy promotion so in theory we don't need this,
> > > +              * but for now, concurrent aging would still corrupt the
> > > +              * size counters.  This is a temporary limitation and
> > > +              * will be lifted very soon, so the lock here is not a
> > > +              * performance concern.
> > > +              */
> > > +             if (!lruvec) {
> > > +                     lruvec = lruvec_live_lock_irq(folio_lruvec(folio));
> > > +                     lrugen = &lruvec->lrugen;
> > >               }
> > > +             max_seq = READ_ONCE(lrugen->max_seq);
> > > +             max_gen = lru_gen_from_seq(max_seq);
> > > +             if (old_gen == max_gen)
> > > +                     goto out;
> > >
> > > -             folio_set_lru_refs(folio, 1);
> > > -             return false;
> > > -     }
> > > +             if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> > > +                     /* Promote second page table access or executable */
> > > +                     if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
> > > +                             gen = max_gen;
> > > +                     /* First access only defers eviction of an old generation */
> > > +                     else if (lru_gen_is_old(lruvec, type, old_gen))
> > > +                             gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = min(refs, LRU_REFS_PROTECTED);
> > > +             } else if (refs > LRU_REFS_MAX) {
> > > +                     /* LRU refs counting overflow, bump the gen */
> > > +                     gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = LRU_REFS_PROTECTED;
> > > +             } else if (lru_gen_is_old(lruvec, type, old_gen) &&
> > > +                        lru_refs_is_workingset(refs)) {
> > > +                     /* Defer eviction of just accessed workingset */
> > > +                     gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = min(refs, LRU_REFS_PROTECTED);
> > > +             }
> > > +out:
> > > +             refs = min(refs, LRU_REFS_MAX);
> > > +             lru_set_refs_flags(&new_flags, refs);
> > > +             if (gen != old_gen)
> > > +                     lru_set_gen_flags(&new_flags, gen);
> > > +             if (new_flags == old_flags)
> > > +                     break;
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > >
> > > -     /* Promote on second access */
> > > -     if (folio_lru_refs(folio) > 1) {
> > > -             folio_set_workingset(folio);
> > > -             folio_set_lru_refs(folio, 0);
> > > -     } else {
> > > -             folio_mark_accessed(folio);
> > > -     }
> > > -     return true;
> > > +     if (gen != old_gen)
> > > +             lru_gen_update_size(lruvec, folio, old_gen, gen);
> > > +     if (lruvec)
> > > +             lruvec_unlock_irq(lruvec);
> > > +}
> > > +
> > > +/**
> > > + * folio_inc_lru_refs_walk - Update the folio's LRU refs and lazily promote it.
> > > + * @folio: The folio.
> > > + * @lruvec: The lruvec the folio belongs to.
> > > + * @vma_flags: The flags of the VMA being walked.
> > > + * @new_gen: The gen the folio is moved to; may be unchanged.
> > > + * @type: Returns the folio's type: file or anon.
> > > + *
> > > + * Similar to folio_inc_lru_refs(), but for the page table walker and the
> > > + * look-around. The LRU size accounting is batched by the caller for
> > > + * better performance.
> > > + *
> > > + * Return: The old generation the folio belongs to if the folio is still
> > > + * on the LRU and not in the newest generation, or -1 otherwise. -1 means
> > > + * the folio should not be promoted and @new_gen is not set.
> > > + */
> > > +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
> > > +                                const vma_flags_t *vma_flags,
> > > +                                int *new_gen, int *type)
> > > +{
> > > +     unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     int refs, gen, max_gen, ret;
> > > +     unsigned long max_seq;
> > > +
> > > +     do {
> > > +             max_seq = READ_ONCE(lruvec->lrugen.max_seq);
> > > +             max_gen = lru_gen_from_seq(max_seq);
> > > +             gen = lru_get_gen_flags(old_flags);
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             *type = folio_flags_is_file_lru(&old_flags);
> > > +             new_flags = old_flags;
> > > +
> > > +             if (gen >= 0 && gen != max_gen) {
> > > +                     ret = gen;
> > > +                     /* Promote second page table access or executable */
> > > +                     if (lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags))
> > > +                             *new_gen = max_gen;
> > > +                     /* First access only defers eviction of an old generation */
> > > +                     else if (lru_gen_is_old(lruvec, *type, gen))
> > > +                             *new_gen = (gen + 1) % MAX_NR_GENS;
> > > +                     else
> > > +                             *new_gen = gen;
> > > +                     lru_set_gen_flags(&new_flags, *new_gen);
> >
> > I see that when folio_inc_lru_refs() sets gen, it checks
> > `if (gen != old_gen)`, a similar check may be needed here as well.
> >
> > > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> >
> > The old refs may also already be equal to LRU_REFS_PROTECTED, do we need
> > to check that as well?
> >
> > But I also looked at the implementation code for
> > lru_set_gen_flags()/lru_set_refs_flags(), which are simple clear/set
> > operations, so I'm wondering whether the check is really necessary?
>
> I tend not to bloat the code too much for too trivial optimizations..,
> aging produces new gen, so a next aging is very likely to have to
> promote privous folios IMO :-)
>

Yes, that's my thinking too. Trivial optimizations are not necessary and
instead make the code more complex.

In folio_inc_lru_refs() sets gen, removing checks `if (gen != old_gen)`
that as well would be better. It avoids someone else later being
confused like I was.

> >
> > > +             } else {
> > > +                     ret = -1;
> > > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_MAX));
> > > +             }
> > > +             if (new_flags == old_flags)
> > > +                     break;
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > > +
> > > +     return ret;
> > > +}
> > > +
> > > +/**
> > > + * folio_inc_lru_refs_isolated - Update the folio's LRU refs
> > > + * @folio: The folio.
> > > + * @vma_flags: The flags of all the VMAs that referenced the folio.
> > > + *
> > > + * Similar to folio_inc_lru_refs(), but the folio is isolated.  Only used
> > > + * on mapped folios upon the final eviction RMAP walk. Since the folio is
> > > + * isolated, folio promotion needs to be done by the caller.
> > > + *
> > > + * Return: true if the caller should activate the folio, false to put it
> > > + * back in an older gen and wait for a second chance.
> > > + */
> > > +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
> > > +{
> > > +     unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     unsigned int refs;
> > > +
> > > +     do {
> > > +             new_flags = old_flags;
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> >
> > When the old refs already be equal to LRU_REFS_PROTECTED, the following
> > checks may also be needed.
> >
> >                 if (new_flags == old_flags)
> >                         break;
>
> Same here I'm not sure if this is likely, folio_inc_lru_refs may hit
> folio in newest gen with max refs frequently, while here we are
> evicting cold folios.
>
> >
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
>
> But I think we really need to have a variant of try_cmpxchg later, to
> skip the barrier when the old equals the new, speculatively.

Looks good to me. Thanks!

>
> Anyway, really thank you for the careful review!
>

--
Cheers,
Vernon
