Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797654114;
	b=do5tj98bQgq1iJz7tiSRpzey3GUG9t/N7fZnhMY3ky3xCbDk6Uz1/inTPxRR3A6McWUb
	 5KZNNBjZHTFoftgpt6CHw7GpUjhnKJzMjHHK3wXMM12Gq+nbPLxICetCc81kbYvYTVxGZ
	 KcPFD+g3TULhvV1Nmlj4lTmAwYHbmd9bzp4Tk+Vpyo0uDzkpFt/3lberKuxDMkD9b03P6
	 0jR20FxSzp2monjqhl33JN+vZXwb/5WKok4APh/Ep4x760qWloCAjQvv7QrQkqYoReq8g
	 g76ASA6uekWKS/gK96uD2T/7nbpP2FhLQF3jXI0hat2jc+K7jR7ueJ+pvKMo9muEEqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654114;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xKGyznLCXGyFf6L1x9Syockilzx/8YvtzyQzJ1RapnY=;
	b=q6pgIiv45xTSLcD0sn+s5TD3dUIJvBpQOnJv8bsbg6wLkisifKQQzZ+XOONFV78fajCT
	 FL9efGYMyRXMOCEFzXAiHHmUcXkbkPuQQN7Xw2Gk5GGQUfPjTvhKbPREj1Zf8MQhHhUtb
	 Ibnp+5mrfyDQE903/SsB8gbAv7+Kam1QCOsoqYOFsW9d3h+T5X3JfrgJdRq5LF9HKIjxZ
	 I3h3UfCzIl7N7qSJuD529aOXNAz3GB4ymRFMLE00lUlF4NWaPewthrRXoqskv5kslwvXs
	 /mslm/E5c2TpYPaa9aId638Vq1lYQCB0/TpZxrBAAkk0BkAo1kWlujsYIaUbJBnkcmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbQ43wkJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB61606A33B;
	Sat, 19 Dec 2026 04:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbQ43wkJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797654113;
	b=x+OrtfhteFGjnd7JZ8VIlp4yX5Kmbad8FJRSjebo4RuN/De4HekvxlOFMscM0RwuUnm0
	 tKQ2FgK7eCF+i2K6sRXo1Y/BdcNW8cqyl90RnTUH2zxzVHworbsTsQoT9BWSTgdFTbMTK
	 bdRCL7Kwn56wdYNCO9ukhXnnsktgyFFjhJNjPOY3u1lnMWv1EH4R7q3OVtwz2cUAQ3bnF
	 GjvkMqxamaNBqgmrIqmoEhh9JxUuYmSaqtfPD31jsFlAqnF2JLTXrFlfeUrMKgU6LZiqf
	 ORkgnUwTCmhBCUyRdrUySgfdau0+OUXcFULMPgu8j2t8bPlQxmO800aVg3jq6lPhG3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797654113;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xKGyznLCXGyFf6L1x9Syockilzx/8YvtzyQzJ1RapnY=;
	b=JdsRdAGudiA0dXzEXcCXeDOmgzzEdS7t0HraeFx64NEfApjP/CH9N6OAjhANzDj8Y27U
	 QKTmIE+hg46v/Q+AJ7ZEH3JBGpzSCiQFdRaBh9QBQzih+EpWmgDvv0IjEQXSfeW4fI1JM
	 lgyXdWrId5DgDxziBftl2O/owPWGJO+mhlynYdPRRWWoolB+0np/bB1FOGehre3LHQISl
	 ZXPr/D/yJjKe9Em25/YPzfW/Ae1l0uTLPnUFkC/cy7Q7V2eMQ9NviMFjsyk9HqpLp99tk
	 2hplvTlnV3o2ymQTtN8J5dqBQwqPy1vch7+fIxBNThzew12xp0dguklI9b0ixZRUAfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3BD7A1F000DA;
	Sat, 19 Dec 2026 04:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654113;
	bh=xKGyznLCXGyFf6L1x9Syockilzx/8YvtzyQzJ1RapnY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EbQ43wkJ5k3yLy3ST84fUg8lOTuK6ZKHOjXntp+WzxfNDaZ9/8Eku5I7WcG09YatM
	 vuCM+KwegHNlpI/ovKFAAOM18RnyCg38f1XTswhTQdzTNMpSlFN3swr2pTxStRDJ5x
	 r0RzXZYvMPw1+zWpSMPf0Z4o28D4Bl8h65c9wqX72t596tlV3yrRJGecm6J4HDkuyt
	 UWo9TT051wkNcGRRnhnfHCShIqDJxK5e69P/QZPKV3g77lBt1tdlk6cjaZIK8n/PQL
	 QnbbcTOQ+FeJ+dfqcrxAeoNI8L7+l3VDuG5Nk1YfgEz1L782uOGYdIVMU8c/uFNjJB
	 +GR5UqaZLzCcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BCE3055694;
	Sat, 19 Dec 2026 04:21:52 +0000 (UTC)
From: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Date: Sat, 19 Dec 2026 04:21:40 +0000
Subject: [PATCH RFC 1/2] mm/damon/paddr: keep the workingset classification
 on pageout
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
Message-Id: <20261219-psi6-2p-v1-1-4b87777e7d23@crusoe.ai>
References: <20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai>
In-Reply-To: <20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>
Cc: Aveline Noir <jm5905938@gmail.com>, Kairui Song <kasong@tencent.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, Yu Zhao <yuzhao@google.com>, 
 SeongJae Park <sj@kernel.org>, Yuanchu Xie <yuanchu@google.com>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, damon@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Arijit Desai <arijit.desai@crusoe.ai>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797654110; l=4168;
 i=arijit.desai@crusoe.ai; s=20261130; h=from:subject:message-id;
 bh=g19lCLjCEzWNyTm+2pQERqDp7rdmPYxKhbIu+rfdGwM=;
 b=0fvzVr5ZyGAaXOQzevNq9ki4TlK/iUp7/64vkBthUr4HX1OKMHXT5uAvsktpBgMDrLgy1dcjj
 LgN3k0mmQZjA7AxitEmCJ4fpn3zjtfodAc9Ny2olQBGP5fJ9I6/zUYd
X-Developer-Key: i=arijit.desai@crusoe.ai; a=ed25519;
 pk=fhZ7RksdC2CoJKc9JE6T3wo7VKQBq4PybPWqWa0K248=
X-Endpoint-Received: by B4 Relay for arijit.desai@crusoe.ai/20261130 with
 auth_id=1704
X-Original-From: Arijit Desai <arijit.desai@crusoe.ai>
Reply-To: arijit.desai@crusoe.ai
Content-Transfer-Encoding: 7bit

From: Arijit Desai <arijit.desai@crusoe.ai>

damon_pa_pageout() clears all LRU refs before isolating a folio.
Under MGLRU this also drops the workingset classification, which
MADV_PAGEOUT keeps on purpose so that the folio's next swap-in is
counted in memory PSI.

Move the madvise refs cap into a shared helper,
folio_pageout_cap_refs(), and use it on both paths.  The classic LRU
is unchanged.

Link: https://patch.msgid.link/20261209-mglru-fg-v9-12-9a20fce0c70d@tencent.com
Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>
---
 include/linux/mm_inline.h | 21 +++++++++++++++++++++
 mm/damon/paddr.c          | 11 +++++++++--
 mm/madvise.c              | 18 ++----------------
 3 files changed, 32 insertions(+), 18 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 01cc4da50da9..ee0088345548 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -341,6 +341,27 @@ static __always_inline bool folio_test_workingset(const struct folio *folio)
 	return lru_refs_is_workingset(folio_lru_refs(folio));
 }
 
+/**
+ * folio_pageout_cap_refs - Cap the refs of an isolated folio before pageout.
+ * @folio: the folio, isolated from the LRU
+ *
+ * For MGLRU, drop refs below LRU_REFS_WORKINGSET and cap the rest at it: the
+ * caller suggests the folio is cold, so the eviction shadow should not record
+ * its hotness in the high tier counters, but the workingset classification is
+ * preserved for memory PSI.
+ */
+static inline void folio_pageout_cap_refs(struct folio *folio)
+{
+	unsigned int refs;
+
+	if (!lru_gen_enabled())
+		return;
+
+	refs = folio_lru_refs(folio);
+	__folio_set_lru_refs(folio, lru_refs_is_workingset(refs) ?
+			     LRU_REFS_WORKINGSET : 0);
+}
+
 #ifdef CONFIG_LRU_GEN
 static inline bool lru_refs_is_active(unsigned int refs)
 {
diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 76eb45267283..d5138a8a6416 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -296,10 +296,17 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
-		/* The region is cold, better drop the hotness info. */
-		folio_clear_lru_refs(folio);
+		/*
+		 * The region is cold, better drop the hotness info, but keep the
+		 * workingset classification like MADV_PAGEOUT does.
+		 */
+		if (lru_gen_enabled())
+			folio_test_clear_young(folio);
+		else
+			folio_clear_lru_refs(folio);
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
+		folio_pageout_cap_refs(folio);
 		if (folio_test_unevictable(folio))
 			folio_putback_lru(folio);
 		else
diff --git a/mm/madvise.c b/mm/madvise.c
index ff6486573e83..761e37655167 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -386,20 +386,6 @@ static void madvise_cold_prep_folio(struct folio *folio)
 	}
 }
 
-static void madvise_pageout_prep_folio(struct folio *folio)
-{
-	unsigned int refs = folio_lru_refs(folio);
-
-	/*
-	 * For MGLRU, clear refs below LRU_REFS_WORKINGSET and cap
-	 * the rest at it: MADV suggests the folio is cold, so the eviction shadow
-	 * should not record its hotness in the high tier counters, but
-	 * the workingset classification is preserved for PSI.
-	 */
-	if (lru_gen_enabled())
-		__folio_set_lru_refs(folio, refs >= LRU_REFS_WORKINGSET ? LRU_REFS_WORKINGSET : 0);
-}
-
 static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 				unsigned long addr, unsigned long end,
 				struct mm_walk *walk)
@@ -477,7 +463,7 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 		madvise_cold_prep_folio(folio);
 		if (pageout) {
 			if (folio_isolate_lru(folio)) {
-				madvise_pageout_prep_folio(folio);
+				folio_pageout_cap_refs(folio);
 				if (folio_test_unevictable(folio))
 					folio_putback_lru(folio);
 				else
@@ -585,7 +571,7 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 		madvise_cold_prep_folio(folio);
 		if (pageout) {
 			if (folio_isolate_lru(folio)) {
-				madvise_pageout_prep_folio(folio);
+				folio_pageout_cap_refs(folio);
 				if (folio_test_unevictable(folio))
 					folio_putback_lru(folio);
 				else

-- 
2.47.3


