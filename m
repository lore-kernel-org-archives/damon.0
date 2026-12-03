Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321795;
	b=kPHZxXKPkoSIQGwCQQSraL9O79Z3a2USphtZPgPhvG51M9lHD5P+Y5qtT65JtsuTBZ4L
	 xsKKAJv3nmORhOc6Xjw+ADI7xyduMeK4NEb3DTvM6CI2ELe9Zn7WwCGRtsKu7rEkjYWwk
	 7Hw0GxH0YWy0PSYP0MDbJkBmbwwl3ZqOVVlxBY3I+0uaHsURIpLfkgen5w76O08HbiEhc
	 QSQqrmYzRrc7d0or1QaWpQzg7KMHRCG0hfhfrDDFH2rfFCZnvtSYcjqN/A65nEwlwu3a7
	 N+4ONOb0VNOl5UUiKB5xUW1RhSt5maaZUqQYj6YHyvluhSwMBNupxhR1J+gRZUYH6FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HwNkFx61rJWAYUj0Qp4Zp3jbZCGPHsZ9sF3TF1S05rc=;
	b=la65BpF62AR3vsZgjJxOiNZ6BaGT34dZfSDt9Kfot0hjxMhf/DoOBDfAoD9Ac2y8Idsc
	 +YE2dEUqrKcXFKG1x3jl+gPGXzI81bZQc90HC/RSeZLEunfbGfgJ+fPvFWwv1tWQRfu6G
	 EH5wsdgr+AQTp6/F5yOYBMmvQ4NrW1d+uisU9QLl61llJ88EpxyC57yk4GT87B50bJi7C
	 4k2gQ4xXkcKfi89Wnw8FvzREqL4OdmJZDT4PPanRGgLXj78L++OKEUIt2EvcrjZu75EV3
	 BrSkFjxvZoBwwEmYQmJn7d2v54IpS69bkABrpRtlb8HFiO32++CEYbPP77ExwpwJUbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW98N9Za;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0CC606A333
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 18:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW98N9Za
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D0921F00933;
	Thu,  3 Dec 2026 18:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321795;
	bh=HwNkFx61rJWAYUj0Qp4Zp3jbZCGPHsZ9sF3TF1S05rc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WW98N9Za9srT4P9PjzdMBnncK21WlkYOXAVmnqiZn85EMPln7AyiqAxnJjsjUTMd3
	 ZC7+1i56YWc/KVoAh0j+LYX6uQWiGbGykvAAY0iuM6cSKj2lWJNW7P1wxCAeGeEpUB
	 BtWYgoEpBOIRPC6lpw9odir2JoY/tK9ibOAH3XPBoWJiNirKi4SpyGzeUm625wAnqU
	 ZJKL9GfT01ZAYq3ZQyfrK1DGEkN1DVYieMkaIUXMRz57yNpj0NBen3YZEc4MlloUlO
	 ksLEUdkH5AXu1fnPcYYcYit4zvtZjqoTDUmtqNjYI8vD3tDSrnfzplGy2ftk0hErl4
	 aNc8nUrJvQE1w==
Message-ID: <sashiko-outbox-248361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 01/19] mm/memcontrol: allow update of LRU statistic
 without holding LRU lock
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
In-Reply-To: <20261204-mglru-fg-v8-1-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-1-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:16:32 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: lockless LRU counter underflow wraps to ULONG_MAX on
  !CONFIG_SMP
- [Low] mm/vmstat: vmstat_refresh() warns on transient negative LRU
  stats
- [Low] mm: commit subject prefix mm/memcontrol: mismatches mm_inline.h
  diff
--

commit a24f6a4c56faf2531e82abb1319104f85ad71220
Author: Kairui Song <kasong@tencent.com>

mm/memcontrol: allow update of LRU statistic without holding LRU lock

This commit adds __update_lru_size_lockless() in include/linux/mm_inline.h
so callers that do not hold lruvec->lru_lock can update LRU statistics
without relying on the lock disabling IRQs.

Link: https://lore.kernel.org/20261029204157.117879-1-joannelkoong@gmail.co=
m [1]
Link: https://lore.kernel.org/linux-mm/387237c3-c2f8-4782-9ba6-481f459cf7f2=
@linux.dev/

> mm/memcontrol: allow update of LRU statistic without holding LRU lock

[Severity: Low]
Should the subject use an mm: or mm/mglru: prefix instead of
mm/memcontrol:?  This patch only adds __update_lru_size_lockless() in
include/linux/mm_inline.h and does not touch memcontrol or make
mem_cgroup_update_lru_size() lockless.

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 27c7bba542bce..02a09a2aaf6cd 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -55,6 +55,23 @@ static __always_inline void __update_lru_size(struct l=
ruvec *lruvec,
>  				NR_ZONE_LRU_BASE + lru, nr_pages);
>  }
> =20
> +/*
> + * __update_lru_size() for callers that don't hold lru_lock, so can't re=
ly
> + * on it disabling IRQs.
> + */
> +static __always_inline void __update_lru_size_lockless(struct lruvec *lr=
uvec,
> +				enum lru_list lru, enum zone_type zid,
> +				long nr_pages)
> +{
> +	struct pglist_data *pgdat =3D lruvec_pgdat(lruvec);
> +
> +	WARN_ON_ONCE(nr_pages !=3D (int)nr_pages);
> +
> +	mod_lruvec_state(lruvec, NR_LRU_BASE + lru, nr_pages);
> +	mod_zone_page_state(&pgdat->node_zones[zid],
> +			    NR_ZONE_LRU_BASE + lru, nr_pages);
> +}

[Severity: Medium]
Can temporary LRU counter underflow wrap to values near ULONG_MAX on
!CONFIG_SMP kernels?

CONFIG_LRU_GEN does not depend on CONFIG_SMP.  On a preemptible UP kernel,
a task preempted between updating folio flags and calling
__update_lru_size_lockless() can race with lru_gen_del_folio() and leave an
LRU counter transiently negative.

The vmstat and memcg stat readers only clamp negative values under
CONFIG_SMP:

include/linux/vmstat.h:global_node_page_state_pages() {
	long x =3D atomic_long_read(&vm_node_stat[item]);
#ifdef CONFIG_SMP
	if (x < 0)
		x =3D 0;
#endif
	return x;
}

zone_page_state(), node_page_state_pages(), and lruvec_page_state() have
the same CONFIG_SMP guard.  Besides corrupting reclaim heuristics and
/proc/meminfo, an unclamped negative file LRU count in
global_dirtyable_memory() can make x equal ULONG_MAX so x + 1 wraps to 0.

That triggers a divide-by-zero in node_dirty_limit() or
domain_dirty_limits() when vm.dirty_bytes or vm.dirty_background_bytes is
non-zero.  Should the negative-to-zero clamps in these readers be made
unconditional?

[Severity: Low]
Will transient negative LRU counts trigger spurious pr_warn() messages from
vmstat_refresh()?

When /proc/sys/vm/stat_refresh is accessed while a lockless LRU update
leaves a global vm_zone_stat[] or vm_node_stat[] entry negative,
vmstat_refresh() logs a warning because it only skips
NR_ZONE_WRITE_PENDING, NR_FREE_CMA_PAGES, and NR_WRITEBACK.

This can also cause false failures in mm test suites that use stat_refresh
to check for vmstat imbalances.  Should the LRU zone and node stat items be
added to vmstat_refresh()'s skip lists?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D1
