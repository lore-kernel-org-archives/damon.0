Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424795;
	b=cuhmSCbtABzlTVcD1W5+AG4z6poN54If06nkHDPINYcNIzEhT6gSMhtEKJEgV/cH4SEs
	 5FVTEAW3eoofjaoGj79fyS//Lgf/RQV3rOxL4czRS9zSwES5RfXNwMuNs2WHDZfnEZ1y0
	 FfLnuNFlrDMGFO1DZ7eSAtg77AWLg5t1Kt21Hm1cMLloTmO+NvhYHf+rmJlBjzgCYa2Ot
	 NQ2ZkGJY6NJmtlYHPqoiq0O4/odTvwhK/wHeu/YkkTFHdMkE8KvaDSkb31/HolejS2MKs
	 hlZKxYguilH01HkNpmDbJH4ezg81BLLETRuBN1oWA11j8tdj7BB6LU0qqHp3up0dFcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424795;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qPHZXbJmFWL/pV35CfAja0iGUosxroi71ghuE7lR1gM=;
	b=1J0UOopGy+gjqoKgfDwuYPFVLhri9IY1uB+M/dKzzTW4HIbwkDohD95zfxcNvqpt0yBB
	 vJhz60EYA5hVIUr5iBGdN46y91+2ZfASHXSpaV/b0lt3sz8ISluT5oyeYe9HjdwgeLpBO
	 o5Ja0k1koOqjMjnN0lt5dqeqVWamf1RVVxL4glIKEB2uZ6Zf+BiFnv2MElYeAmhzku5rO
	 ynB3sk96SRYtplfBlj2PiBPqIMVMkjyZ+VxCOxET07a8ONDmE6yULFDN/xcWPGvzopH6i
	 HktKDc7Ih2LY/goXq4jvb4jn9YNroU2Io48StEmy4+UNq3hc3BKL72ZPmfHB6jlf9Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIYRtvZ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9540606A32C
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 22:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIYRtvZ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DED81F00A21
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 22:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796424795;
	bh=qPHZXbJmFWL/pV35CfAja0iGUosxroi71ghuE7lR1gM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dIYRtvZ49w69uCvllxA1T/AcYgsgszCzRQqV0R3XOFtE5NsmtPiYPiAh4Odd9Q6lO
	 j0ePNxJP5aAiC2oIJov9Hv8VwI73q/qKPNuKOAPKkZWzT5CsLivz4xjtWVi8jkGYor
	 i2zeFqTwIzd/ejIJYxNl5JShVACqmeszOupY7XhNNeJxh2YWGEboXyWMnH7Hvg9t5C
	 m/BGUC7fO2GTDHH7u2hKb6ECLUN+Fg/IUPL1d6rHhQpfHEM23YoCq+1h7rk6ulMJYS
	 l52uSpImMBtdeuvlocjU5OKElhFq662UWyQWc/a9Jl5+bON7fn3b4DFWdHTD5/nioE
	 GCvfUxByHQpTQ==
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so14424866d6.0
        for <damon@lists.linux.dev>; Fri, 04 Dec 2026 14:53:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9vau35EgKeH3486/HYhYypYVyVDv3m+MJ1o+TF1yw/orurlyHX8I+coQGVOBs03IXu3JIww==@lists.linux.dev
X-Gm-Message-State: AB4q+uE1vXLQN653HtGYVAA3AOWrsXyinTONPs2K5Y+jX9T9Xw6wgjK/
	oCOgu2Nm3ytMwULEfDa8YfXu8P1NG4yE2MXTuFOvNPD/P7zOmMOvYIE8MdeqG3djdM4KOsgyhj6
	+jtFX7NqfeJoBdq3GqEf1nKSQExOoI8M=
X-Received: by 2002:a05:6214:3d9b:b0:921:3a0b:673f with SMTP id
 6a1803df08f44-921e23b0874mr53884406d6.7.1796424794491; Fri, 04 Dec 2026
 14:53:14 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-1-64f81c876c15@tencent.com> <sashiko-outbox-248361@kernel.org>
 <axIMH9p09G3jZPSr@KASONG-MC4>
In-Reply-To: <axIMH9p09G3jZPSr@KASONG-MC4>
From: Barry Song <baohua@kernel.org>
Date: Sat, 5 Dec 2026 06:53:02 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xn1kB8K72VNsNjVuXpLWLU1oucS=A2-n2zKawgjN=ZrA@mail.gmail.com>
X-Gm-Features: Aa3M54obX_VUjX18pY9jAxWofk8jFuZwxhqlbQbbnHFaS7UET2-SXl2CqHzysdc
Message-ID: <CAGsJ_4xn1kB8K72VNsNjVuXpLWLU1oucS=A2-n2zKawgjN=ZrA@mail.gmail.com>
Subject: Re: [PATCH v8 01/19] mm/memcontrol: allow update of LRU statistic
 without holding LRU lock
To: Kairui Song <ryncsn@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Nico Pache <nico.pache@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:27=E2=80=AFPM Kairui Song <ryncsn@gmail.com> wrote=
:
>
> On Thu, Dec 03, 2026 at 06:16:32PM +0800, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issues to consider:
> > - [Medium] mm: lockless LRU counter underflow wraps to ULONG_MAX on
> >   !CONFIG_SMP
> > - [Low] mm/vmstat: vmstat_refresh() warns on transient negative LRU
> >   stats
> > - [Low] mm: commit subject prefix mm/memcontrol: mismatches mm_inline.h
> >   diff
> > --
> >
> > commit a24f6a4c56faf2531e82abb1319104f85ad71220
> > Author: Kairui Song <kasong@tencent.com>
> >
> > mm/memcontrol: allow update of LRU statistic without holding LRU lock
> >
> > This commit adds __update_lru_size_lockless() in include/linux/mm_inlin=
e.h
> > so callers that do not hold lruvec->lru_lock can update LRU statistics
> > without relying on the lock disabling IRQs.
> >
> > Link: https://lore.kernel.org/20261029204157.117879-1-joannelkoong@gmai=
l.com [1]
> > Link: https://lore.kernel.org/linux-mm/387237c3-c2f8-4782-9ba6-481f459c=
f7f2@linux.dev/
> >
> > > mm/memcontrol: allow update of LRU statistic without holding LRU lock
> >
> > [Severity: Low]
> > Should the subject use an mm: or mm/mglru: prefix instead of
> > mm/memcontrol:?  This patch only adds __update_lru_size_lockless() in
> > include/linux/mm_inline.h and does not touch memcontrol or make
> > mem_cgroup_update_lru_size() lockless.
>
> It's not touching MGLRU code yet, and I think this is really trivial.

I guess we can ignore these kinds of annoying comments that are
driving people crazy :-)

>
> > > diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> > > index 27c7bba542bce..02a09a2aaf6cd 100644
> > > --- a/include/linux/mm_inline.h
> > > +++ b/include/linux/mm_inline.h
> > > @@ -55,6 +55,23 @@ static __always_inline void __update_lru_size(stru=
ct lruvec *lruvec,
> > >                             NR_ZONE_LRU_BASE + lru, nr_pages);
> > >  }
> > >
> > > +/*
> > > + * __update_lru_size() for callers that don't hold lru_lock, so can'=
t rely
> > > + * on it disabling IRQs.
> > > + */
> > > +static __always_inline void __update_lru_size_lockless(struct lruvec=
 *lruvec,
> > > +                           enum lru_list lru, enum zone_type zid,
> > > +                           long nr_pages)
> > > +{
> > > +   struct pglist_data *pgdat =3D lruvec_pgdat(lruvec);
> > > +
> > > +   WARN_ON_ONCE(nr_pages !=3D (int)nr_pages);
> > > +
> > > +   mod_lruvec_state(lruvec, NR_LRU_BASE + lru, nr_pages);
> > > +   mod_zone_page_state(&pgdat->node_zones[zid],
> > > +                       NR_ZONE_LRU_BASE + lru, nr_pages);
> > > +}
> >
> > [Severity: Medium]
> > Can temporary LRU counter underflow wrap to values near ULONG_MAX on
> > !CONFIG_SMP kernels?
> >
> > CONFIG_LRU_GEN does not depend on CONFIG_SMP.  On a preemptible UP kern=
el,
> > a task preempted between updating folio flags and calling
> > __update_lru_size_lockless() can race with lru_gen_del_folio() and leav=
e an
> > LRU counter transiently negative.
> >
> > The vmstat and memcg stat readers only clamp negative values under
> > CONFIG_SMP:
> >
> > include/linux/vmstat.h:global_node_page_state_pages() {
> >       long x =3D atomic_long_read(&vm_node_stat[item]);
> > #ifdef CONFIG_SMP
> >       if (x < 0)
> >               x =3D 0;
> > #endif
> >       return x;
> > }
> >
> > zone_page_state(), node_page_state_pages(), and lruvec_page_state() hav=
e
> > the same CONFIG_SMP guard.  Besides corrupting reclaim heuristics and
> > /proc/meminfo, an unclamped negative file LRU count in
> > global_dirtyable_memory() can make x equal ULONG_MAX so x + 1 wraps to =
0.
> >
> > That triggers a divide-by-zero in node_dirty_limit() or
> > domain_dirty_limits() when vm.dirty_bytes or vm.dirty_background_bytes =
is
> > non-zero.  Should the negative-to-zero clamps in these readers be made
> > unconditional?
>
> Actually, look at it again, this is a pre-existing problem: MGLRU's
> walk_update_folio() already defers __update_lru_size() until
> reset_batch_size(), which is a much wider window than folio_inc_lru_refs(=
).
> Reparenting may also cause temporary underflow.

That's true. These days, UP systems are hard to come by. On arm64,
for example, you can't even disable CONFIG_SMP.

I suspect that even if there is a race between walk_update_folio()
and reset_batch_size() involving lru_gen_del_folio(), an actual
negative counter would still be very difficult to observe in
practice. It would typically take a large number of
lru_gen_del_folio() calls within that window to drive the counter
below zero, which seems highly unlikely.

I tried disabling CONFIG_SMP on my x86_64 machine to reproduce
the issue, but unfortunately, my desktop fails to boot and gets
stuck at:

"clocksource: Switched to clocksource tsc"

>
> I'll post a separate fix for this, as it's orthogonal to this series.

A separate fix seems sensible to me, but I don't think there's
any urgency at the moment.

Thanks,
Barry
