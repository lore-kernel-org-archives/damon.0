Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061751;
	b=iZE+/Hfmd1qMgAPx7tmznyvTY7CNS4G1weXjr8aH6gTD9MFXEzTHCStXpvS+LPQcYrhN
	 d/l89fOU7l7aDNwfq/YKIWlmZIbGMYii3C+Zh3v9ekvXg41jqTvHsp6i64/EF6toCz9+d
	 pOd/IlQChrwJje9cOlIVs85GjIWx0nPd/GJ0q44MjZ6ZOeGUfFtLjejNN0PabE1UYHGe3
	 XW9YiPy8CWC2NDwKMw0iWr2avqqOx6nG1U0RhHjqM9hlhT6NX3CjcAY6V0RI7x5XkU98F
	 iV3ctuT+0eqfdHGLdKjjPKTSzQZuunYTsn10KVQrmNGCsgSe25i3ISM74txx+mfKXnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
	b=jTFxNTHU9ToPYGWC3Wa9ecfc0abAdH27nFa3Ut/CUmag/2e1lo0m+/QmUTRpUXNikaE7
	 GQu3tCrBvJHKdOvFegAjGi1kRucPhEbHvezNHACuhnz+wH8WYNokbbmzpH4UOGVRqSfMp
	 hVpZqQlnq41rlX47sPFyMg3M7J5xVyB0t4nmvabnhBh77zEJm5yYd4hadq7vL/kcg16qC
	 SYiPpnp3CtTKATRadUf8aGb5EYH/4FFbVWbRJ0G1BVOtO27F8zUnWkoVpkAhNH6b0JlEm
	 12dLkxp5VUSg8bCpdPdFfr9FuL/JUyf6XlktlckbhSmxKtvMetKeH1Q5cCsIYkaRkvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4p950ED;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA232606A32D
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 18:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA232606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4p950ED
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c515369b627so1209842566b.1
        for <damon@lists.linux.dev>; Mon, 30 Nov 2026 10:02:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061749; cv=none;
        d=google.com; s=arc-20260327;
        b=gryb5o8RfTzNfqYsUFRKAMaMDz/vhPEggZ6P5SrGf94eRdLV/6PHZ8RRyGJ5WNJ+fj
         ML19NwJCiPYxsa/Qq86U7obxh1UoEpup5nJZ+JiKqQmva2jcU0DXyRc76kNre0XkU4Ik
         hpEnWFZe0X4Mkvcp7us/DiZrDm3I9CC+gNFbIQG7ziecb0OSQaEMopoice7+/HamrW+V
         CoLKMQ03Y0L3LY2bxZ7PNUUYhUTvTqdlaSeDAwzv1u9WhFcSh92vYAgiaZ/spaIIqWrq
         GNqIW6cOMUTW9BxOukC31zEHfkizWo+PeCIynIItZbu11dql+5v6MrjEnI7fulEyAxEV
         64gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
        fh=W9NW4ZyRmkRStF2KZjwPrpCSrBcw1vr+UMwhKqgMoPc=;
        b=s/sr0NtiiB/Mk/0aRDG0pmfIr/KUCI6MtmqGkH2YLfE+jumwMKFr7Aem2P6aGgx9NV
         7Zups/NuAA1LwRiXlfk/2MUgkej+iqBxO7k0vZdnY2JN2LvrCKHnSIqACb9nuaQMzLyF
         1QWOijobhrnH/s4N60Mh1iD0ILHugHI5zf07U7bJqY4mni7+y9vod+5NYIxorRwakkus
         uHrR7LZJMwHyh8Fz6uWWKPTa3c/lTCV4iXemX9ogLevYCFPg6MJeyQov5k8mxXvp38UE
         e1NApNWRzK2V/7Dv5jd1hUvwQeqCbWZi4L2k9MobjWIoxjKdwHe3252C44Lr0vQWUThk
         rUhg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061749; x=1796666549; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
        b=a4p950EDOFMkWZ6wr5P/8wpDWHAkeRTQygeLYpz/sfqlGIqGueY3daCGv7hWFp162B
         8irbTDsmSYH//NWCyU4ntnYN8297JMiM/RlFa8CLX/Q46bg/KIKmFPvIKig9lcWOa+PK
         EJNj8Vvuy1FmCVWzun1p/U8ucbvj5UvEs1gKvOfoQwesYo4/kiugs2oMzL2STyrjP/om
         APPEurzBbWOvKD0sfb0efQdiKsSiAk0XTnMjbXAHquf8WcmaB0ar/6RiO9Syk5y5mYmj
         0kpxITr50VcOpjbPDMq/5q5+o3ib8L/WZ3AByglrSPmtVPA4zP8why67l/1t3lz1sNN+
         Y+HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061749; x=1796666549;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
        b=BCQPwds2GDItoItS3gh0kw2cHykoslgGTAlp4thCCsXTnL9zeAeiSQqOWRvAC6qpJ6
         X8LWqh7SsWGFp0Dc+exZfyYH5WXN23wfUu8XI5kHtMepEDbqd3UrjMAbotbWC0QG7gSu
         Q4rAU63SuXYDQTswuDSVvqbcB+w/ghBMo0fiIUsih+ubyNWUWCLnpdOFwOkiwoneNDaW
         8BXMpd/UKZ6HeyCljTULY1G4nmPxoogzSIrEZJwy2wIWOUBnpxlH5iCxkzunBOxl/7nX
         LQsE4g2zY1+4FMnDOrqPm3gj3WqxcRTPpJVixEwooLSG221qhGN5um2GVTSxpbojF6nn
         SMaQ==
X-Forwarded-Encrypted: i=1; AL+hErGKZvTosnhjAy1XleL3nOka/j3yIe1Q8ZzB9yoOmsSuuyltuQzDr/rbEG5oWj3TABbDrFIf2Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z8xRWsTf5RxcYdOr8O7GCtKgTLLKQVNhZigLhgjHGB5CxdpfOWE
	tHQ9/pBl448bUHtmiQgn3XhWJirVH3czVP8RhNNq8hEkrZQKQbxcFpaH9ssnLTarwDV31QQn47Z
	54d8NWHUorVIn+i66IU0GBZObza7rKRQ=
X-Gm-Gg: AZFdTZcWAA3vD/2oQc3EEicy8CZKm8ewf5SJm51HqkSqVlG1ts9shKqkscbMLmxHlQO
	hJ0q3mahoZsnYM/qKk0R9zt7o441kPFdHVc35tpFjsKPfe3hXvX0dJgSeAx4OQKdBRr41WD9Nuj
	pjUNyYmO7y2zNS09YsC820o7HugVpSQ2TrndN1h8UxM32rKRocsONWtoy6v9u/BcNi/toMpdiuH
	R9Uk9I1zp7STGLmFiFuvsxjhIraZpAfSLHUpMiYtbsnJl20ePO6OX/pnXBJ3ctCoEoX0afKPTm2
	qALt14nuFoL6wiGD7btXt46mm6Zcyf8tbMJSw3PTRBRwLe9UvX8LM/QCcjRjwBxp3qgYblwIqz5
	jDFXv9i2BBsVZjwKOiqz2u9RkIIQt8JsF/a5Yerj1gKbJvBO59BlR9TfQ/5GuaebOM0uU7w==
X-Received: by 2002:a17:906:1553:b0:c50:576f:b39e with SMTP id
 a640c23a62f3a-c513ab0cf13mr1915326066b.26.1796061748703; Mon, 30 Nov 2026
 10:02:28 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-17-8ffea39934a6@tencent.com> <CAGsJ_4zuAmNt9xYJdU1dmc06PRsCnDc8H+hV=5vU6oRAyWsSCA@mail.gmail.com>
In-Reply-To: <CAGsJ_4zuAmNt9xYJdU1dmc06PRsCnDc8H+hV=5vU6oRAyWsSCA@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 1 Dec 2026 02:01:50 +0800
X-Gm-Features: Aa3M54r9FNifyaYwFQGYPGZ2Kiva6GpJVv19L4IQB_JBLceAkSEBg8OPIgQSdG0
Message-ID: <CAMgjq7BL8b6acm_y-0gK5pn+v2g-UQ8s1t-7NTd6ho0iGkJnLQ@mail.gmail.com>
Subject: Re: [PATCH v6 17/18] mm/mglru: folio LRU refs based active/inactive
 number accounting
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 6:03=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Tue, Nov 24, 2026 at 2:53=E2=80=AFAM Kairui Song via B4 Relay
> <devnull+kasong.tencent.com@kernel.org> wrote:
> >
> > From: Kairui Song <kasong@tencent.com>
> >
> > Currently the active/inactive LRU sizes exported through /proc/vmstat
> > and memory.stat are derived from the generation window: folios in the
> > two newest generations are accounted as active, the rest as inactive.
> > This causes several problems:
> >
> > - Unmapped file folios can stay in older gens despite repeated use,
> >   so active files can be under-reported, unlike classical LRU.
> >
> > - The reading is jumpy: on aging, the second-newest gen, previously
> >   active, becomes inactive all at once, causing a huge drop of active
> >   folios without any change in use.
> >
> > - The reading is reversed on swapless machines. When swapping is
> >   disabled or unavailable, MGLRU ages anon by moving the gens directly
> >   without walking or touching any folio, to reduce the overhead. So
> >   inactive anon folios can suddenly count as active, or vice versa,
> >   despite no change in their hotness.
> >
> > With frequency guided promotion, hotness is already tracked per folio b=
y
> > its referenced count, so we can do folio level accounting instead: a
> > folio is active once its refs reach LRU_REFS_ACTIVATED (currently
> > LRU_REFS_PROTECTED).
> >
> > On reaching this threshold, folios are accounted to the active part.
> > On forced per-folio aging or PID protection, refs are capped at
> > LRU_REFS_WORKINGSET, dropping active folios to the inactive part.
> > Note that on swapless machines anon refs are not reset by aging (the
> > shortcut skips the per-folio walk), but the counts no longer oscillate
> > as the generation indices wrap.
> >
> > The accounting is now per folio and lruvec independent, so no size
> > adjustment is needed when reparenting a dying memcg: the hierarchical
> > stats keep the counts in the parent automatically.
>
> I'm still struggling to understand whether the local LRU accounting
> is correct here. But if there is a bug, it wasn't introduced by
> this patch.
>
> [...]
>
> > @@ -4743,7 +4823,6 @@ static void __lru_gen_reparent_memcg(struct lruve=
c *child_lruvec, struct lruvec
> >                                      int zone, int type)
> >  {
> >         struct lru_gen_folio *child_lrugen, *parent_lrugen;
> > -       enum lru_list lru =3D type * LRU_INACTIVE_FILE;
> >         int gen;
> >
> >         child_lrugen =3D &child_lruvec->lrugen;
> > @@ -4756,8 +4835,6 @@ static void __lru_gen_reparent_memcg(struct lruve=
c *child_lruvec, struct lruvec
> >          */
> >         for (gen =3D 0; gen < MAX_NR_GENS; gen++) {
> >                 long nr_pages =3D atomic_long_read(&child_lrugen->nr_pa=
ges[gen][type][zone]);
> > -               int child_lru_active =3D lru_gen_is_active(child_lruvec=
, gen) ? LRU_ACTIVE : 0;
> > -               int parent_lru_active =3D lru_gen_is_active(parent_lruv=
ec, gen) ? LRU_ACTIVE : 0;
> >
> >                 /* Assuming that child pages are colder than parent pag=
es */
> >                 list_splice_tail_init(&child_lrugen->folios[gen][type][=
zone],
> > @@ -4765,11 +4842,6 @@ static void __lru_gen_reparent_memcg(struct lruv=
ec *child_lruvec, struct lruvec
> >
> >                 atomic_long_set(&child_lrugen->nr_pages[gen][type][zone=
], 0);
> >                 atomic_long_add(nr_pages, &parent_lrugen->nr_pages[gen]=
[type][zone]);
> > -
> > -               if (lru_gen_is_active(child_lruvec, gen) !=3D lru_gen_i=
s_active(parent_lruvec, gen)) {
> > -                       __update_lru_size(child_lruvec, lru + child_lru=
_active, zone, -nr_pages);
> > -                       __update_lru_size(parent_lruvec, lru + parent_l=
ru_active, zone, nr_pages);
> > -               }
> >         }
> >  }
> >
>
> The old code also skips updating the local stats when
> lru_gen_is_active(child_lruvec, gen) =3D=3D
> lru_gen_is_active(parent_lruvec, gen), as we skip
> __update_lru_size() in that case.
>
> But we do have some code in mm/workingset.c that relies on the
> local stats:
>
>         if (sc->memcg && shadow_nodes.memcg_aware) {
>                 struct lruvec *lruvec;
>                 int i;
>
>                 mem_cgroup_flush_stats_ratelimited(sc->memcg);
>                 lruvec =3D mem_cgroup_lruvec(sc->memcg, NODE_DATA(sc->nid=
));
>                 for (pages =3D 0, i =3D 0; i < NR_LRU_LISTS; i++)
>                         pages +=3D lruvec_page_state_local(lruvec,
>                                                          NR_LRU_BASE + i)=
;
>                 pages +=3D lruvec_page_state_local(
>                         lruvec, NR_SLAB_RECLAIMABLE_B) >> PAGE_SHIFT;
>                 pages +=3D lruvec_page_state_local(
>                         lruvec, NR_SLAB_UNRECLAIMABLE_B) >> PAGE_SHIFT;
>         }
>
> So unless the local stats are transferred elsewhere during memcg
> reparenting, this seems to be a pre-existing bug.
>
> It would be relatively straightforward to fix in the old code.
> With the new code, would we need to account for active/inactive
> pages on a folio-by-folio basis during reparenting, or is there
> still a way to transfer the stats in bulk?

Hi Barry,

The local stats do move in bulk, and they're moved after the lists:
memcg_reparent_objcgs() does the per-node lru_gen_reparent_memcg(),
then reparent_state_local(). reparent_v2_lruvec_state_local(), which
reparents NR_LRU_BASE + i for every LRU list (plus the two slab items)
via reparent_memcg_lruvec_state_local(); v1 does the same through
reparent_memcg1_lruvec_state_local(). I also added a fix for that in
this series, and the comment above that function addresses exactly
your case, without it "the ancestor would only receive the negative
deltas ... and its local stats would permanently underflow".

The reparenting race might look ugly before this series, but there
will no longer be any race after this commit as the generation number
is no longer bound to active/inactive counting.

The old conditional __update_lru_size() pair wasn't moving totals, it
only re-bucketed pages whose active/inactive meaning differed between
the child's and the parent's gen windows. With refs-based accounting
the bucket is a property of the folio, not of the lruvec, so it no
longer changes when the folio moves to the parent, the child's local
counter already holds the right bucket and bulk transfer is enough.
Nothing needs to be worried or walked per folio.

And here for the lockless updater: it resolves the live ancestor under
RCU, so its -inactive/+active pair lands on the parent while the
child's counter still holds the folio, and the later bulk transfer
cancels it exactly. That's what patch 3's raw signed read keeps
honest.

I'll send a v7 shortly and add some comment or commit message on these
too. Thanks for the review!
