Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156389;
	b=lx/lVLHtd4JKi6SzrYN0AoZiQPGQbEh/a8dsfNzkyMlgjsn5nLbHrB6kbXXJrlXJFN3I
	 JcLPa8v9yX92X/zDUI0XKnG7R/B64zDsA9lFbI5Hk5/M7scFxOJ+13I6d+gtiyf2YwT2+
	 fhkwFxafZiqaDcf7hQJAmDvBtmyNrJ99XzNm+jrmYJnEP4LU1N+lfJ6pLkBW5BR313x3z
	 yXp+K0S4OoRreeXwUkT4loJdw7oEowlkmxcURtYYy2AMB3Zod59HwFrmkPIZCbaqM6TNP
	 vgqnN7S4MNSkK6AY0Hh92FQLDzPbJ6Lx339DLap4iDvIDSEJnIoyEPV2Efzr9Vutf9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156389;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kOjccge26rcBtMheu3COJ+A8gBAHHLlutX8+XkDJRlQ=;
	b=A+IBcmUxxKFMIyxsYgNszr1sM1GM0cbFlE4EhlsiGGA4g+CgwGRYoyCK9J6ZNyvshlfL
	 fcCzoDxcvR0Gm5aFEE9NrIopqknlmBf3vxujO5c4ozZWmlmVCHKvJM47PVMyO3D+7NIS4
	 DiUCzCow9dRvglg14XHUxq9Q7wQLoXTuUUMUtMF8USPygRdr5SeQ1OVxwkUqkXmLsQyyn
	 zl1srWc6Oq+XatJo897m6R97Xu+EdP/VB5SXkZDmveDlxuT7NeR7s9fA0tu7gZxHh4USq
	 K4XQPFgGma+zrrwUjx9Lp+aJ2vCC/7znqDSxlKssiB/y0J8X6LfhliR98/HLtIJHc6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/vrWTQ+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA12E606A688
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 20:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/vrWTQ+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156388;
	b=tU5Ed2qrO9/Ohwg84gq7YMAWrCc1i8FWAdsIYJG99ufMXVfkiEMfc9PVJXHmgEN6QMtE
	 83KrJvNcYs4CUzL/aht5crRcjpgV+kV7U+C8BNi5fzKP6Ayuy3avvzsctxwirerLWuJ8j
	 MxgtpSDChhFgvM7DTY6rkx3BCk/nM6eCrmMx38Yz8J8hs7XRsnQdlV2HYK3iRH5zz2FOQ
	 IYhSWuW97dlUGuP4F2s1WxEJuMFYzoUClwfW7LmxSVmlfHsm0JtGlwphFPXETC2U+Toqi
	 a/L30Eba29dgZ14i5TAbH1+nK0PxXnfD0O35o0nDsXN5Y6QXRe6ziwx6tLIOZBs/wJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156388;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kOjccge26rcBtMheu3COJ+A8gBAHHLlutX8+XkDJRlQ=;
	b=FdUMppSatPeCTwRXyfqcyisAdQ0v8amQbWeNEkGTjRA2wcsf7LaZrLYBpfcXCNImosrB
	 JbHu7T5yAHKDHV7Gq43IKWpddOHIq7Nxm6Fg3fifrbqBuQYdzR+48dB7EDAOtiDZCiYET
	 U2E6ai7QC4WfngKTOjSgQQ1LDnse7xsOQ37L0xAbH65YH+CTLzHfOsYQUnV4xIKtByiUP
	 dLuLR/uSjFKm+6oKphERERN5krJCS1L+6WYG7XSqnB+S5uk9VU5xrayHOUJnmtxLYqUmu
	 MrBw4A7gQXzGDX0HXOgi7RW8rngV/2gFUsTaJ1eiC2Ulq38grA6NlVDi8X+rlpb/nsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 37CB11F0089B;
	Tue,  1 Dec 2026 20:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156388;
	bh=kOjccge26rcBtMheu3COJ+A8gBAHHLlutX8+XkDJRlQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F/vrWTQ+R9Sv9qkyKeeo31tcQ4upmIfZDyprFbF57dw0oPy9C0Z4M2tufRNJZYo+b
	 p3ijJ/wNRdJaymzrX1BiqNrtVujbWJq2EW0OHFsirv/2HqlfSDglC448B0RY100+dC
	 7IRvSd6QssqLeXBeskQ69JaIF/fAXMhRwzttObuPZ6uF+3DLsmkhhMsbpDzHY8J4mH
	 /nv7JPwATkvTtT0NIlfWojTOdMloTIXqMGz1uEqikJnLibceODuh6zC0X0w914vSWl
	 LZzK5AcSaistfgAZ0amBWgIpirimyzGF3L5IqRoEaRT91VMtWZocgV8XVmB+N8Kz9z
	 L+DfUw/WNdQFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBB8E4F0BF;
	Tue,  1 Dec 2026 20:19:21 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:51 +0800
Subject: [PATCH v7 11/19] mm/mglru, smaps: convert to LRU refs based
 operations for MGLRU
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
Message-Id: <20261202-mglru-fg-v7-11-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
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
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=4223;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ncJn+owZT6B+rHb6Ri0WytLZu7qbTAsFNOaDBndj/b4=;
 b=sZv/ugL2gIgnTuAhB3XPzQGBhnuvegO3g9l4T9LkSZ1LcJvT4hLfNuS1ybdyJCek/Q0wJt7w4
 Jhf9ZAo6kjdBzu5i5ljdv7ej22tD7FGZAbrtOxyyEurALYe//pIO2Im
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

PG_referenced is only the lowest bit of the folio LRU refs count
(LRU_REFS_FLAGS) now, and MGLRU never kept it stable: promotion used to
clear it, and now it toggles as the count grows. But with the LRU
referenced count as a stable API now, we can use two helpers to provide
in-kernel users a stable and sane reading of the referenced status of
an LRU managed folio.

Add folio_test_lru_refs() and folio_clear_lru_refs(), which cover the
PG_young page-idle hint and use the refs count when MGLRU is enabled and
PG_referenced otherwise, and switch the smaps paths over to them.

Convert smaps as the first user of them. MGLRU now reports every folio
with a nonzero count, so the reading no longer flickers and clearing no
longer results in an ambiguous status.

The classical LRU case is unchanged, and its internals keep using the
raw PG_referenced helpers.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 fs/proc/task_mmu.c        |  8 +++-----
 include/linux/mm_inline.h | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+), 5 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 0d1c941790b0..44a347bc65d2 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -890,7 +890,7 @@ static void smaps_account(struct mem_size_stats *mss, struct page *page,
 
 	mss->resident += size;
 	/* Accumulate the size in pages that have been accessed. */
-	if (young || folio_test_young(folio) || folio_test_referenced(folio))
+	if (young || folio_test_lru_refs(folio))
 		mss->referenced += size;
 
 	/*
@@ -1693,8 +1693,7 @@ static int clear_refs_pte_range(pmd_t *pmd, unsigned long addr,
 
 		/* Clear accessed and referenced bits. */
 		pmdp_test_and_clear_young(vma, addr, pmd);
-		folio_test_clear_young(folio);
-		folio_clear_referenced(folio);
+		folio_clear_lru_refs(folio);
 out:
 		spin_unlock(ptl);
 		return 0;
@@ -1722,8 +1721,7 @@ static int clear_refs_pte_range(pmd_t *pmd, unsigned long addr,
 
 		/* Clear accessed and referenced bits. */
 		ptep_test_and_clear_young(vma, addr, pte);
-		folio_test_clear_young(folio);
-		folio_clear_referenced(folio);
+		folio_clear_lru_refs(folio);
 	}
 	pte_unmap_unlock(pte - 1, ptl);
 	cond_resched();
diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index dde3fc6e7c0c..d3f0c29ac340 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -9,6 +9,7 @@
 #include <linux/string.h>
 #include <linux/userfaultfd_k.h>
 #include <linux/leafops.h>
+#include <linux/page_idle.h>
 
 /**
  * folio_is_file_lru - Should the folio be on a file LRU or anon LRU?
@@ -524,6 +525,40 @@ static __always_inline void folio_inc_lru_refs_fast(struct folio *folio)
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
+/**
+ * folio_test_lru_refs - Test if an LRU managed folio has been referenced.
+ * @folio: The folio to test.
+ *
+ * Returns true if the MGLRU refs count is nonzero, or PG_referenced is set,
+ * which is also correct for the non-MGLRU case, or if PG_young is set. Kept
+ * as a separate helper, to avoid splattering the lru_gen_enabled() static key.
+ */
+static inline bool folio_test_lru_refs(const struct folio *folio)
+{
+	if (folio_test_young(folio))
+		return true;
+	if (lru_gen_enabled())
+		return folio_lru_refs(folio) > 0;
+	return folio_test_referenced(folio);
+}
+
+/**
+ * folio_clear_lru_refs - Clear the referenced state of an LRU managed folio.
+ * @folio: The folio to clear.
+ *
+ * Reset the MGLRU refs count to zero, or clear PG_referenced, leaving
+ * PG_workingset alone for the non-MGLRU case, and clear PG_young. Kept as a
+ * separate helper just like folio_test_lru_refs().
+ */
+static inline void folio_clear_lru_refs(struct folio *folio)
+{
+	folio_test_clear_young(folio);
+	if (lru_gen_enabled())
+		folio_set_lru_refs(folio, 0);
+	else
+		folio_clear_referenced(folio);
+}
+
 static __always_inline
 void lruvec_add_folio(struct lruvec *lruvec, struct folio *folio)
 {

-- 
2.56.1


