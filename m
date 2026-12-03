Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317428;
	b=FUiymRuMxB9/RWZ+fRZX3EE/okkSIUxpVEvFEJ4zj5laqXy4rN+fqamfQANGlubJ6aDJ
	 f1Ivlmh6qhRCh8elxyloGXePekZeNv+dg8WEw38MRU5J9QY0sQJKLXLwiP6J+nUZ1vC0h
	 Uwj0Gu98D1zIUE2hSWIy+WieGW58DiPUaWMwUapG7gUxQ9IRTz+l6BtmCwFh62aA0Vx2D
	 sFTUIA8dn1vf6j1wpw2WE5ki/k88KXOBt4Ccs6yEzo4f+r9OxssWCiJilMPTPjyCWKzH8
	 Cs06tGWiRAp6beHhl1YYDwQjvSGdh/OEVF8UZcyS8pVJM1BbQBgMFKr1c5enm79MeRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317428;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/YThi6t3/6TEgfYGoPFisXrOqRjurRjWFoGiDzLqRCk=;
	b=JuV4USNUQ9QouRNIYWVxyz+Ew1nK1eYjrLcji1VeE5EcrpothxdlykwqhB0Kg1rzTi2s
	 sFwklxUQzcB1SS6GMG8t5hOaPOlB66KKnL7KNaPge6yiNvTM6qbb6on+0fS6mRWhbohlM
	 Vu9KpuulFMFwFekAtSKWeV9jiV6jqWTikWVXdjk8q4mwf37e6tXdyPu1TR/YgJVnGu0R6
	 SyssbjNT++FagfWCtb+3akQqm9HBMt7K88plpgK4BZD/t3tfP/azkoJFmkcpxb/J45sKK
	 RpdgwoxnPT/jmJgUpxk4LXKP3z7i6zHSdmX3XNoY2xcHsaAcMYluzOIexHkx41CfbMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiSL91oP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9F1606A683
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 17:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiSL91oP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317428;
	b=uYXEfanwcb4a79+rE1fZA4Zta7I0bBZmcoy4rs8Ol5m0PiDkrpSDqofvOKGZDRxf5KXz
	 0Khrwy3f9CWA4C9BcpwnEzCzM3q/+1RHzpIMQlsgB4n4NFvjdzLJpCnc0xrHpgdmtG079
	 AOhnJaPRsIQsxD7d/FNWVnbZVNW3iomYCbJeISrSTWGCC3a9nYntXwj/QHdo/rGdMlEod
	 aKwzg/FJE/RrZOqdDn/ZQGX6Jn4CtiL+Eq+8Si3LlD7WHihih89eSiAtonkmXVXxIWG9q
	 ueGPxaVRFB/oeAQX0pB5+Co16UsOb179BR7b3nkLPKg1Ld0acb/liCaGVuc/G7NA0AA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317428;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/YThi6t3/6TEgfYGoPFisXrOqRjurRjWFoGiDzLqRCk=;
	b=KntAZDgPbJCL5f3uziuG8A8zBRi6JILufAKzmZVmAGyElTUzfj9c55DOXjjqJlrARnJm
	 p5puIPwnu8S4CVTq8UU4ASuKRILKSD3oqpj1NWQmW+Ww1anzO/eNPllGAIoT3QFD6Xrq/
	 OCbVFa5xoYAs9Z5GhZblt+v9Ad6oRVmT5Ly7k8H1uB7m0Mq1KYXDAoaTeTxAykHPBxyUv
	 uS6zDOUWOTGWt67XkmFRNKUlISn60KdqW01VO/k596YZco4pLjr8PRnVNyJrO4il3qnSB
	 vsiRwSTrxe/st6V31RPeIoF5Q7NnAzAJzruprCF1kImLliL/ACPIkjav6sCIHpkjMQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C5151F00A1A;
	Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317428;
	bh=/YThi6t3/6TEgfYGoPFisXrOqRjurRjWFoGiDzLqRCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KiSL91oPQCCjQ0nUufxOeVrJUfz0Z/VmGvlcE2ALEaq/s0KSSeigrgWrTZZxXq25P
	 +g2X9KgTSwH0HsalVBtcFQKUFapo2XP/7S+MX1RXMkT+yy5LE+Qm+0w2q7bFs+1u9Z
	 Uk9lFgY2HTuW8z942szkdRqW/yS/sukDwfvZrWXgXCsJYLZPK848xRbl9Se3LRNiw1
	 pPRo5zEkvezkr0177vAHfhrE6WT1YSWoOfUfdenDVdeF+4ADxXtoLL11b2q1skgQuo
	 OheThplnNpV+GCfu7gEmvsRkcpp9ZqNsTqtPMGBTw+TQX1dgDdQuyD2R3rQQTBw0xg
	 9wBZRTbXIqIqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 483E54FA83;
	Thu,  3 Dec 2026 17:02:53 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:50 +0800
Subject: [PATCH v8 19/19] mm/mglru: make folio_inc_lru_refs lruvec lockless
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
Message-Id: <20261204-mglru-fg-v8-19-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=8762;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=B6cfyKHpHRtxbghC1y18NMl8/bjdbkbGO+Yh1HGc54s=;
 b=QRjTqe8aaxx0PRf/itWHSlpPih+DuC/yLUJU394WAosb7IEZGBV2ZM/FfQYt/tZdxDyK/0LS/
 OTEzCw79wXVAkWqePC27NuNzfShPU61voQExHvB41rBtuM/j5Th2Xu0
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

The lruvec spinlock in folio_inc_lru_refs was only taken to keep
concurrent aging from corrupting the size counters.  This is no
longer needed: the per-generation counters are atomic, and the
active/inactive ABI counters are updated per folio and linearized by
the CAS on the folio flags, so concurrent aging can no longer corrupt
them.  The same argument is what lets folio_reset_lru_refs() update
the counters without the lruvec lock.

Use folio_lruvec_live_get()/folio_lruvec_live_put() to hold the RCU
read lock around the lruvec lookup, drop the spinlock entirely, and
update the active/inactive counters with __update_lru_size_lockless(),
like folio_reset_lru_refs().

Without the lock, aging can advance max_seq while a promotion is in
flight.  Generations are indexed by seq % MAX_NR_GENS, so the folio
flags can return to the value read earlier and the cmpxchg succeeds
with a target gen computed from a stale max_seq.  Recheck max_seq after
a gen-changing cmpxchg: if it moved, account the committed update and
retry with LRU_REF_FORCE, which promotes the folio to the newest gen.
The retry may count the access twice, which is acceptable and avoids
folio_activate(), whose LRU lock causes latency jitter.  smp_rmb()
orders the flags read, including the one returned by a failed
cmpxchg(), before the max_seq read.

Also simplify the post-CAS accounting guards: gen is only assigned
non-negative values after the old_gen < 0 early exit, so gen != old_gen
implies gen >= 0, and lru_gen_update_size() needs no explicit guard.
The active/inactive ABI update keeps its gen >= 0 check because an
off-LRU folio has no lruvec to update.

Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 12 ++++-----
 include/linux/mmzone.h    |  3 ++-
 mm/vmscan.c               | 63 ++++++++++++++++++++++++++++-------------------
 3 files changed, 46 insertions(+), 32 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index e198456e0607..fcedcb41ff8c 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -358,10 +358,9 @@ static inline bool lru_gen_is_old(struct lruvec *lruvec, int type, int gen)
 	       gen == lru_gen_from_seq(min_seq + 1);
 }
 
-static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *folio,
-				       int old_gen, int new_gen)
+static inline void lru_gen_update_size(struct lruvec *lruvec, int type,
+				       struct folio *folio, int old_gen, int new_gen)
 {
-	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
@@ -443,7 +442,7 @@ static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
 	/* use the refs from the atomic snapshot to avoid raced update */
 	refs = lru_get_refs_flags(flags);
 
-	lru_gen_update_size(lruvec, folio, -1, gen);
+	lru_gen_update_size(lruvec, type, folio, -1, gen);
 	if (lru_refs_is_active(refs))
 		lru += LRU_ACTIVE;
 	__update_lru_size(lruvec, lru, zone, delta);
@@ -462,9 +461,10 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 	unsigned long flags = READ_ONCE(*folio_flags(folio, 0)), new_flags;
 	unsigned int refs;
 	int gen;
+	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
-	enum lru_list lru = folio_is_file_lru(folio) * LRU_INACTIVE_FILE;
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
 
 	if (lru_get_gen_flags(flags) < 0)
 		return false;
@@ -485,7 +485,7 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 			new_flags |= BIT(PG_active);
 	} while (!try_cmpxchg(folio_flags(folio, 0), &flags, new_flags));
 
-	lru_gen_update_size(lruvec, folio, gen, -1);
+	lru_gen_update_size(lruvec, type, folio, gen, -1);
 	if (lru_refs_is_active(refs))
 		lru += LRU_ACTIVE;
 	__update_lru_size(lruvec, lru, zone, -delta);
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 42afb5375c27..14c58bbd1606 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -540,9 +540,10 @@ enum lruvec_flags {
 #define LRU_TIER_MIN		0U
 #define LRU_TIER_MAX		(MAX_NR_TIERS - 1)
 
-/* Access source flags for folio_inc_lru_refs() */
+/* Flags for folio_inc_lru_refs() */
 #define LRU_REF_MAPPED		0x1U
 #define LRU_REF_EXEC		0x2U
+#define LRU_REF_FORCE		0x4U
 
 #define LRU_REFS_REFERENCED	0x1
 #define LRU_REFS_WORKINGSET	0x2
diff --git a/mm/vmscan.c b/mm/vmscan.c
index f30c80c738ca..8d365f80f43e 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -876,38 +876,35 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 	long nr_pages = folio_nr_pages(folio);
 	struct lru_gen_folio *lrugen;
 	struct lruvec *lruvec = NULL;
+	bool aged = false;
 
+retry:
 	old_flags = READ_ONCE(*folio_flags(folio, 0));
 	do {
 		new_flags = old_flags;
 		old_gen = lru_get_gen_flags(old_flags);
 		old_refs = lru_get_refs_flags(old_flags);
-		file = folio_flags_is_file_lru(&old_flags);
 		refs = old_refs + 1;
 		gen = old_gen;
+		file = folio_flags_is_file_lru(&old_flags);
 		if (old_gen < 0)
 			goto out;
-		/*
-		 * Lock the lruvec if the folio is on-list. We are already
-		 * doing lazy promotion so in theory we don't need this,
-		 * but for now, concurrent aging would still corrupt the
-		 * size counters.  This is a temporary limitation and
-		 * will be lifted very soon, so the lock here is not a
-		 * performance concern.
-		 */
 		if (!lruvec) {
 			lruvec = folio_lruvec_live_get(folio);
-			spin_lock_irq(&lruvec->lru_lock);
 			lrugen = &lruvec->lrugen;
 		}
+		/*
+		 * Read the flags before max_seq, paired with the store of a
+		 * gen, which samples max_seq first.
+		 */
+		smp_rmb();
 		max_seq = READ_ONCE(lrugen->max_seq);
 		max_gen = lru_gen_from_seq(max_seq);
 		if (old_gen == max_gen)
 			goto out;
-
-		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
-			/* Promote second page table access or executable */
-			if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
+		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC | LRU_REF_FORCE)) {
+			if (lru_refs_is_workingset(refs) ||
+			    flags & (LRU_REF_EXEC | LRU_REF_FORCE))
 				gen = max_gen;
 			/* First access only defers eviction of an old generation */
 			else if (lru_gen_is_old(lruvec, file, old_gen))
@@ -932,20 +929,35 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 
-	if (gen != old_gen)
-		lru_gen_update_size(lruvec, folio, old_gen, gen);
-	if (lru_refs_is_active(old_refs) != lru_refs_is_active(refs) && old_gen >= 0) {
+	if (gen != old_gen) {
+		/*
+		 * Gen-index reuse can fool cmpxchg(). Retry locklessly, accepting
+		 * an extra reference to avoid folio_activate() latency.
+		 */
+		if (unlikely(READ_ONCE(lrugen->max_seq) != max_seq)) {
+			flags = LRU_REF_FORCE;
+			aged = true;
+		}
+		lru_gen_update_size(lruvec, file, folio, old_gen, gen);
+	}
+
+	if (lru_refs_is_active(old_refs) != lru_refs_is_active(refs) && gen >= 0) {
 		enum lru_list lru = file * LRU_INACTIVE_FILE;
+		enum zone_type zone = folio_zonenum(folio);
 
-		__update_lru_size(lruvec, lru + lru_refs_is_active(old_refs),
-				  folio_zonenum(folio), -nr_pages);
-		__update_lru_size(lruvec, lru + lru_refs_is_active(refs),
-				  folio_zonenum(folio), nr_pages);
+		__update_lru_size_lockless(lruvec,
+					   lru + lru_refs_is_active(old_refs),
+					   zone, -nr_pages);
+		__update_lru_size_lockless(lruvec,
+					   lru + lru_refs_is_active(refs),
+					   zone, nr_pages);
 	}
-	if (lruvec) {
-		spin_unlock_irq(&lruvec->lru_lock);
-		folio_lruvec_live_put(lruvec);
+	if (aged) {
+		aged = false;
+		goto retry;
 	}
+	if (lruvec)
+		folio_lruvec_live_put(lruvec);
 }
 
 /**
@@ -3595,12 +3607,13 @@ static int __folio_inc_gen(struct lruvec *lruvec, struct folio *folio,
 /* protect pages selected by the tier PID controller */
 static int folio_inc_gen(struct lruvec *lruvec, struct folio *folio, int old_gen)
 {
+	int type = folio_is_file_lru(folio);
 	int new_gen;
 	bool gen_increased;
 
 	new_gen = __folio_inc_gen(lruvec, folio, old_gen, &gen_increased);
 	if (gen_increased)
-		lru_gen_update_size(lruvec, folio, old_gen, new_gen);
+		lru_gen_update_size(lruvec, type, folio, old_gen, new_gen);
 
 	return new_gen;
 }

-- 
2.56.1


