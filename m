Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761488;
	b=PVi5YCyygkN276J8BArANaBRENZQnlnwrnQh0pJoU2GOPB0FvK7Gah8dNT/e43fo1otf
	 FKVCZZ7zD902madJdoNGQKbssqXgar1rPqGEv0vPWTq8ySYQou+rTH+QLfJPQO7kWzPIK
	 JH1FQ3V+ulk+x3WZAsAnB2ZNDozWlrozAucs03siBU4zGzjK+pG3a3os5ziXqRpa/rat5
	 yZttdXY5qw6WE9A8oVCxJDQ4jpSyUIu445gK+p3FiZ1b0y1AcNWWnY/5eXYhHluDwNIBN
	 Y+SkBjlXQwiKnkHaS+yESmwEh/UnyAlZPmmN6n6J9NUpA54YfC3wvrMWwl7kKH2rs1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761488;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iCeCGqkumO6xibRcjMnjbDE5QHgubrVAJPdXroQ49DI=;
	b=Cy8DWyOhScrKz3xT06a93XdM2dPpcHQfDbkDkGofXhhYn5izeA65Y+GX6CVJq4497t73
	 PH7XcOhU/G8ldpuEHg7+Db9HfruKkA/TKRNMcgVzIw//VAjnuZ0D+aDLgYpzK/jlzB+qP
	 nFf+uFr5uuMCrCZ38s+xWcpUEE59wfLpYvBTSryNFmfMHe3HzMtGfzWjhW4aj0dg+dp91
	 3MmWQl4mt1Fh/VH8RVSDbrvom/IADddWGYMJy9rOrEqPQzCMH9fYw7QAJ8uPeZa5KIO6z
	 sS9VOQH8rLd/46wHzv7kuqtBFLzLVF+xgXvGNph2ZQ/k8BrtlnDBviDTFTQ2IWixgGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOgASS2a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4150606A692
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 20:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOgASS2a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761488;
	b=nhH/tF/FJCQgBjtgFijk0s3cwuP3fqw3MJa6sfTJq2/67GLcterzNdM0EdqIMLFdrYdS
	 gpd+euu6hlRLaLBn3aDBMJ55K453OMmW8FLv2CqJgbu/jYZm0nuEEzO5n+Ig+5N4+R+xs
	 lOUTgI1d3h5e/xPOlzE6BSPJNcwsQWPSI9Vp7gTghb1Cze/AoXyU37W6TZO2SGlm5SJYB
	 7zcIkbcxhCxw8hk/kSjDjNWpFYAHo77LC7aSyPhitovCxgjvvab2AqAuAjwWdnSZImvwO
	 46vgtaqwuZWXSf1zKjWAulcpckSwPE5FU6fPNNy+Evehb4wY28s11lCTXSSzIGInGEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iCeCGqkumO6xibRcjMnjbDE5QHgubrVAJPdXroQ49DI=;
	b=0WomBWmsS1rNn/qD8f8H0N6M9eYb/EZqZhOn2h7fgh+qQz28o1/5Bx4yTUb46APyylzf
	 BrRkvWb2gZUDweHPpgZR0p0X1eI7wQn5NIZkEH0cvNGHr9f4fT5JXHfcj9nSFKd1/hiB7
	 nilYijMMpdUKfHMIX4pgKpm5WzuBg3bn62wdsWHENTbbuNoX0GQFF+laYcRks9IQlzL7n
	 uHJKOWodWFSgieRnzNDMrN7YvhnkqRA2FhhiIRZ23cQIdTBlu8LrS8rOu7YpMJ4JyMNXC
	 oCUzeu1DTw3lekIbt5SQNutBWcv9PBXtmi2Pygp0jRpRb424P3kE2or9FvHSCaBwNQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D84D81F00A2E;
	Tue,  8 Dec 2026 20:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761488;
	bh=iCeCGqkumO6xibRcjMnjbDE5QHgubrVAJPdXroQ49DI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bOgASS2a1Chqt3ykUnqBlvaLk9SghOxhqvcJZYlHHwksfNN1PlFPshRg7A/cJndbj
	 rKqumpdf8J7bqX5P7xB9HA1QhkCKwJ5DblUzGsoSp7KCUAlVwEBHd7S5DwxFbewvJ1
	 M6ZOBhv3zNwOd63t42SdlfCbFCOuNTPVGkT4Rv4BKIYN6S7o4frRaV0Xz6V9iPB6RX
	 C9pHSllDLcygROANHMOo35joHje1uB66u1hkhO2ZfrQs/jp1urNdDG9zqO+OER5V4P
	 UCmE7eGi/LCgihDFefOdPLmb4oHAjOkPL1HsyXXCHaA6msTtNVZN289MiqhGz71Jod
	 noxQE0nbpnBdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA20A5157E;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:44 +0800
Subject: [PATCH v9 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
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
Message-Id: <20261209-mglru-fg-v9-14-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
In-Reply-To: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=4183;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=hamC6WMp4qrAY6deqY/3MLtX0Ot/IeERZ53Gbf/1J/s=;
 b=r0OEpQAfeiIeTGwh6DKnGgjfyTJcDWfJWgSg4TPCgu4zC6O965C7ecNGPRIL7IU16kwa80V3o
 fsZkMwogAPhAbpOYxRVjNEwWjXbuiFsBh3RayQsAT2awNS6kFd35ul0
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

For the active/inactive LRU, madvise clears PG_referenced so that one more
access is not enough to reactivate a folio, and keeps PG_workingset on a
folio demoted out of the active list so its refault is still accounted as
a workingset refault (PSI).

MGLRU keeps that history in the folio's refs count instead, which now
lives in PG_referenced, PG_workingset and LRU_REFS_MASK, so writing to
those bits directly corrupts the count. The two hints want different
things:

- MADV_COLD resets the count in folio_deactivate(), which also requests
  deactivation.
- MADV_PAGEOUT clears non-workingset refs and caps the rest at
  LRU_REFS_WORKINGSET after isolation, before handing the folio to
  reclaim_pages(). The hint marks the folio as cold, so the
  eviction shadow records the capped count and does not inflate the
  eviction/refault counters of the hot tiers that drive aging, while
  folios at or above the workingset threshold keep their PSI
  classification.

PG_young is cleared for both LRUs as before, so the referenced walk does
not count stale history as a recent access.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/madvise.c | 50 ++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 36 insertions(+), 14 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 227f1c759668..28ffaf921e9f 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -368,6 +368,38 @@ static inline int madvise_folio_pte_batch(unsigned long addr, unsigned long end,
 				     FPB_MERGE_YOUNG_DIRTY);
 }
 
+static void madvise_cold_prep_folio(struct folio *folio)
+{
+	/*
+	 * For the active/inactive LRU, a folio demoted out of the active
+	 * list should have PG_workingset so its refault is still accounted
+	 * as a workingset refault, and the referenced bit always needs to
+	 * be cleared even for inactive folios. For MGLRU, MADV_COLD clears
+	 * refs in folio_deactivate(); MADV_PAGEOUT handles refs after isolation.
+	 */
+	if (!lru_gen_enabled()) {
+		folio_clear_lru_refs(folio);
+		if (folio_test_active(folio))
+			folio_set_workingset(folio);
+	} else {
+		folio_test_clear_young(folio);
+	}
+}
+
+static void madvise_pageout_prep_folio(struct folio *folio)
+{
+	unsigned int refs = folio_lru_refs(folio);
+
+	/*
+	 * For MGLRU, clear refs below LRU_REFS_WORKINGSET and cap
+	 * the rest at it: MADV suggests the folio is cold, so the eviction shadow
+	 * should not record its hotness in the high tier counters, but
+	 * the workingset classification is preserved for PSI.
+	 */
+	if (lru_gen_enabled())
+		folio_set_lru_refs(folio, refs >= LRU_REFS_WORKINGSET ? LRU_REFS_WORKINGSET : 0);
+}
+
 static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 				unsigned long addr, unsigned long end,
 				struct mm_walk *walk)
@@ -442,12 +474,10 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 			tlb_remove_pmd_tlb_entry(tlb, pmd, addr);
 		}
 
-		folio_clear_referenced(folio);
-		folio_test_clear_young(folio);
-		if (folio_test_active(folio))
-			folio_set_workingset(folio);
+		madvise_cold_prep_folio(folio);
 		if (pageout) {
 			if (folio_isolate_lru(folio)) {
+				madvise_pageout_prep_folio(folio);
 				if (folio_test_unevictable(folio))
 					folio_putback_lru(folio);
 				else
@@ -552,18 +582,10 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 			tlb_remove_tlb_entries(tlb, pte, nr, addr);
 		}
 
-		/*
-		 * We are deactivating a folio for accelerating reclaiming.
-		 * VM couldn't reclaim the folio unless we clear PG_young.
-		 * As a side effect, it makes confuse idle-page tracking
-		 * because they will miss recent referenced history.
-		 */
-		folio_clear_referenced(folio);
-		folio_test_clear_young(folio);
-		if (folio_test_active(folio))
-			folio_set_workingset(folio);
+		madvise_cold_prep_folio(folio);
 		if (pageout) {
 			if (folio_isolate_lru(folio)) {
+				madvise_pageout_prep_folio(folio);
 				if (folio_test_unevictable(folio))
 					folio_putback_lru(folio);
 				else

-- 
2.56.1


