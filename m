Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317425;
	b=GPWixrLUnd8uSjN7RserWf+9M9JdH9HCuSTplX/uWGsnmGnoYSM7ycNwcIW/eLEXwFd5
	 cOO3YP7YkSHmndnnCrzmU38CtfswbDro7BBymLFveSvglVO6ZFtOt5VG5Jwn2gOEX9i0i
	 6/ni5RBVZH2xPZtQw1ahYEb0KCEBN4knQJUEGTTaf82bFOKXWm6eb3vKpwpdwcKTmzvMG
	 uKtaPAOLpcMIbzhCsblYjX5IT7Zx3uAd+CYezExsmE0szUFgWqI/5m92NwLwweLW9WLj7
	 6D5MMHZd4TEkD/xVZO2Bth1zf3XA5sHmtfVb3YMpLOHPWdfpAmDzXun1s6F+u7/XDyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317425;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iCeCGqkumO6xibRcjMnjbDE5QHgubrVAJPdXroQ49DI=;
	b=eCB89DfdO7fcT4uFnmmW0ZlI+XEEKXcqdndgqCMfi7PzxKh/T9NQAi/Sj/MaEVUj11KT
	 3s4nV58GwIHu5AX3iaSWAIXJePLVlfr+QOmqJZWhg3kudgs57kVZQDNWocaauLw4ngLys
	 b9CxUYmf3+EbZ1IjIa6kzbmAHsE32V1ZDIPUXjcTX87p11tPzcIASkqyIPRBeLTSSqTCj
	 L+VzkKAwjK5jEnSLClgrfDVMORRE8uyeJd5FR2YHgR6B+5J9VzCxXI7CKrG3O8b9ADs4n
	 oPc9KlubvtJQBbcvIrhuZJFgzEslq7zMmR4m8AW8qnl8RHEP6YVd904jRTbW0dHJNnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8SXXIPM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E846C606A6AD
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 17:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8SXXIPM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317424;
	b=g8U/aZO5wt9ugpHcuJ5B0M8T/rpnW+cRJdMzuTy4b/HkfHkz08OComg2RJq80CV2nrwM
	 9QPCkX76u2YQsVpayMD571mO+5Rt1KoWgXMAim/Bi3yh+jWS/YhnvU637fNSVYIIGQXah
	 BGaQHx3HZ4qmfoxxltrN3mtUrVbY1d0JYGS7G37K8mQ9OKzCzl3jSPZ6U9GsC527LEqVc
	 ddnCdPTh7JFd7tI0urImsSM1/Sw4CUudtPWKdba0T9YPLrLA3X5DURohP2H6WYi+Lhg/p
	 A8N4SdO2xmKCMxxaoq9NwvMWoq2yq+AA/5qa5mfdc1yfGE+GvqP2paOB78rFNKZopeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317424;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iCeCGqkumO6xibRcjMnjbDE5QHgubrVAJPdXroQ49DI=;
	b=hToNpJVgBxPq2T7+m898+nVEs3XhjPcfBjPGSL4tSBnBa/YyXjY4+tAYwRXftey9KtKX
	 6gpRj8Glo3j7vOlLpZ2ceY6lAtU82kEwOEl89QrvKH39VDve+TgkAcjGy6YGJ/DxxNsUQ
	 w0Hm/iCq2YopGXY/DuuSlHdebhWQHKhkJwI0vUx4j0Vk+DHpzqrHd5xIcFNIsmjFxhKxW
	 zvO9TK/GAUkXqU0zW/HTgDgCitWmgFilu6AoHOYiDKfRIGdGS6tLMaKEDAGOaVKu/b6Wa
	 fNBk7J9mwHY562bI3dpf6Xdn/QeVXp00n+CWQ3DKyW68wDysYpflLfDf3j1SWCykksg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B1B41F0092F;
	Thu,  3 Dec 2026 17:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317424;
	bh=iCeCGqkumO6xibRcjMnjbDE5QHgubrVAJPdXroQ49DI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q8SXXIPMVQxz8Uc306l0QsSh1TXrCYjTL/HEbo2ECD8j4zuTBGNpjW6KfK0VRVETE
	 2YQNh9oIe2BIx8zpXY8lPsO4JtKwbEA7vOAHqEOuoLglmyRT2BQ4VJ62MiLUNflCV9
	 wHQkmnPXJblvm1pbLNtn7F3d9CB3sbJUT6Qx99ikc9x3rp8PIuBWhTtb77+Kja/8Fr
	 P+c+F09vwemfg1l3zphuYyp1pbgvsN0gGtS5sQtkQksf5zXUb1oFycuyBZ9UguZRlo
	 /JdoL/0qg54LWvwKEvdBMlNZ9QdsqfnKo8JtVl9QO92qri8A86hz5DApNvkagzJSed
	 ldwOlUFK02kRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 679344FA6F;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:45 +0800
Subject: [PATCH v8 14/19] mm/madvise: adapt for LRU refs based operations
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
Message-Id: <20261204-mglru-fg-v8-14-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=4183;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=hamC6WMp4qrAY6deqY/3MLtX0Ot/IeERZ53Gbf/1J/s=;
 b=4SldrhI8T1aD4+TbhXeG+NvoPER1ahJIWItwvrntO3bSxTdDDMUYXPJZ3ry3WDygSYxMx49QE
 Qeq3z05yhYAB3F80sMgsFGeE9FggEU+4Dzi0Q5Ji1nX4fik/pPUdShV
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


