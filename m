Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317394;
	b=UGOZIL5nqKB4NS9Wp3hZK86kObUdP/SyVJ6fAQmIdnrmteDvVb8cdC7JzVDMOhW3YvGE
	 05Lr3i0HNyWvMxxqcNOEt0kQYaj9nRHjwfZU9TrHE8f/SbNLOOzddd8fly5b/eim3VWiA
	 PdsVxPlohsYsx2YXf4/iqwBtk1NpS7ftlW9mvxZkZ35brw+3YOMNNuV2HdQeB4bcGnnUX
	 Hw1UmsjJCaQzfLwvdwx7bJaXHh6O91aY0frGsCrfKbCiGDy5+zp3UeFwmbP/Eapxitfut
	 ePwrckKVINeezYG7/eIvamYldXXZR5y+ba1matga4E909CMAeCKWpZfFYPCgRzP3+ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317394;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0dEIZANMVzaOedOJQ0qaUVzcAn11mImQewWf2kMz4jw=;
	b=oAdMVcyz0jkhnhgjspi7KGPNOfN/jlxOZgVZOoCxkgR9Pc4acu6xrmiw6yZFzm33Crgq
	 h49/JO6h5Gny7oJ618DZM67OXoJMWXXKIqpXhYdr+bdty2zroIOFicnJKcrUWq71KCgxJ
	 LzQu2FIcAGX8film04E2fO0O3Jz/EvzaWZVr9agThkIB+jJhVW1kXOr5+3b0VaRZMOhJY
	 vRiUCwekSvx5HaaAIwfScxNGxXZY4YSIsxkg8sds8CHSGETc0t2+rsmgJwme8bkcEQfwk
	 VW65/Z5DV63okbAuKkigce7x9OMqHKcY0zQB9daOQ/vFLafbq6YyurTAOYGGNB5kudA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0AqU78V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D117C606A689
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 17:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0AqU78V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317394;
	b=P2uWo9NvHZ8XF3MIRi1prhCcDRBFqHEPouUMB84lqhln01Uxz1nbhq6q+ntXMUgHwYfg
	 E+0Y+wGC2xmcx5xKJ28KGHJk709UUOC71BpGj2cHoyGBTjSvHpy/hVQ8swF9XHH1y11JI
	 PqQLq4Bv6YWs7rSbqDfaTILxrQJID3wAXPd7ERjl0+ZBST429QhkXFh0WvIcQuIb3bGqQ
	 pcAjZq+LRFhpmzYsP2n50L3OpyXQTwPOvUpAFLbzCthlM7rL8mdCE+OuDRQJ4RcZbasZX
	 Rdi8XIFQ8Gvgdd6bcf5MHcH7Curcs1YtXG1JDnKX17Ky0LOOBfplGcNXqrXxUq6kfkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317394;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0dEIZANMVzaOedOJQ0qaUVzcAn11mImQewWf2kMz4jw=;
	b=kHqRwWxseFes40aCvTiNdrRJn2OfyH2rWsP+0us2hygzsxIoEo+zncjCq9rTLF5qR7PX
	 UkI9hKhFnDRmB1VvzCyEkD+UA3ZlRqx5VS9BcFUuL5CADCTdtY9dxW47UY8c66Ty/fTj2
	 KkkPxJNCnhajgbt3IoRwbdpwmdd9AHMMTPsrrgtMzco/EvC5Zv1BldPM0rvcphyJOX0vJ
	 tHwfSHwrzrJn0Pb7Rzsl3xyc53JgB+8dGrMajTYq+Hyx/8PiRjn0l3MqpYfEKYXmhr6pU
	 d2nny57Knau59BLVO1b/9/h4yczT8cb/zQdrUuQIJLtC97R7uCgaFyDIKrLlZsghChQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 633F61F0089C;
	Thu,  3 Dec 2026 17:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317394;
	bh=0dEIZANMVzaOedOJQ0qaUVzcAn11mImQewWf2kMz4jw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n0AqU78VUkgrluuAyVkfid5PtWBrMAP3sE74bWLwt/14ESwmMoa4xCcqBWAYbSHiJ
	 g2IJZ48BgdvWsfXVqNa/hs4K3vkQIEvXLjJMiVLpK1ImxMrxr98sE95maW4AaGNHRd
	 mR133ix+OlUHms+uTNAaHzoC70GFvwUIzXJbmdqKdauq9Vx3BWTTLc4FHK1w8/8yfr
	 8bAsWVQx3sfOs41AUa2QSsNOTFII5YJ8l2Q8n2+006NipJ3vGeLzosETqKy3bf0sdD
	 WbvCakPk3SJVQ00W5zVvKy7S+n+MNV38DiJTmVp91LacTEB2ExpX+cPn5PeDbWybeQ
	 tWdeZVwkTdkgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 094EF4FA4F;
	Thu,  3 Dec 2026 17:02:51 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:37 +0800
Subject: [PATCH v8 06/19] mm/mglru: skip the flags cmpxchg when nothing
 changes
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-mglru-fg-v8-6-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317365; l=4140;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=obRLNxQ0dDL4AjaOzwQA3156D12H2K4FtEhGYBcneME=;
 b=aQt4M+ghhcLVRjW2ziZ+SFauMyCg4j+Q/QxYgCmu36FOKbweX/s8SJuF5r2GsmD2ufAA4Jqft
 QBEYHUdU3zxDSvDjgxd/vX3D1A5rHsoX7kmSyDCUJMg8sZu0ydb+Les
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com

From: Ridong Chen <chenridong@xiaomi.com>

folio_update_gen() and folio_set_lru_refs() always end with a
try_cmpxchg() on folio->flags, even when the new value equals the old
one. The locked instruction still takes the struct page cacheline in
exclusive state.

That is common in practice: a folio mapped by many processes is visited
once per mm during a page table walk, and after the first visit it is
already in the youngest generation with refs cleared and PG_workingset
set. isolate_folio() and the eviction paths also call
folio_set_lru_refs(folio, 0) on folios whose refs are already zero.

Break out of the loop when the flags would not change. The update is
complete at the point of that read: the flags already hold the target
value, and a concurrent change to them is ordered after it. When the
cmpxchg would have succeeded, the value written is the same, so no new
state becomes reachable.

What the patch drops is the retry. A retry re-reads the flags and
recomputes new_flags from the newer value, so it overwrites a concurrent
update with what this CPU wanted. For folio_update_gen(), a walker that
read an older max_seq can lose the cmpxchg against a promotion done by
another CPU, and then write its older generation back on the retry.
folio_set_lru_refs() can likewise clear a refs increment that raced with
it. Breaking out keeps the newer state.

No caller relies on the full barrier that the locked instruction
implied on the skipped path: the eviction and isolation callers run
under the LRU lock, and the others (page table walks,
folio_mark_accessed(), lru_gen_clear_refs()) only care about the
resulting flags value, which is already in place. Note that
lru_gen_inc_refs() already returns without any atomic when refs is at
LRU_REFS_MAX and the folio is in the workingset.

Tested on an i7-13700HX with turbo disabled and the performance
governor. N processes map the same 2GiB tmpfs file (huge=never) and
read every page, then one aging pass is triggered on their memcg
through /sys/kernel/debug/lru_gen ("+ <memcg_id> 0 <max_seq> 200 1").
Time per aging pass in ms, median of 5 runs of 10 passes each, averaged
over 2 boots of each kernel:

  processes    base   patched
          1    32.9      31.7   -3.5%
          8   195.1     160.2  -17.9%
         32   755.8     592.2  -21.7%
         64  1597.2    1260.6  -21.1%

With one process, every visit changes the generation, so there is
nothing to skip. Before the patch, perf annotate attributes 53-58% of
the walk_update_folio() samples to the lock cmpxchg in the inlined
folio_update_gen() in this test.

Reviewed-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
[kasong: adapted and rebased for the series]
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Vernon Yang <vernon2gm@gmail.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 2 ++
 mm/vmscan.c               | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 48d617bb04e2..a86f680f1257 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -255,6 +255,8 @@ static inline void folio_set_lru_refs(struct folio *folio, unsigned int refs)
 	do {
 		new_flags = old_flags;
 		lru_set_refs_flags(&new_flags, refs);
+		if (new_flags == old_flags)
+			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd70cbdf461b..c1b24e4029e2 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3337,6 +3337,8 @@ static int folio_update_gen(struct folio *folio, int new_gen, int *type,
 		lru_set_gen_flags(&new_flags, new_gen);
 		lru_set_refs_flags(&new_flags, 0);
 		new_flags |= BIT(PG_workingset);
+		if (new_flags == old_flags)
+			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 
 	*type = folio_flags_is_file_lru(&old_flags);

-- 
2.56.1


