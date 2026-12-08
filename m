Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761483;
	b=xh0vNFA1UkJQcWUflEKgnNN6FJ4iEWTfJCBOvdpuwSoivltiWjX+YzaB5nr74VNx1yz5
	 cAQyiP6AQGken3EggkZ4gXnFydIci3+RtcAjOJHcfF6oojOAlcbkTsJa39rmwDC9U7/Nx
	 k49oJHdC0UB13JLf+NsKcqH/AdpXdKsWNzZZIjajS0vk3iHufv+nIKeq4HfPJ0iyggJgG
	 Ov5cojEoIgtnCUiXYztBJ+fzfLHVAoFtJxOcfzGm5NPE9W0EQflQ5OrYsS84TZdRjHpGm
	 wmGSmD04OQb257d/0idkRH0ubTN49PzA8AfuHIga91wzpQpN37fvib/gLcygQGDJtXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761483;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	b=5dBF0FEqp6lpmqFpaFhw1t/0oCM77iDA3fhEMR1+xiIt1iAQfsdaFsDFBsJ602z4WSqH
	 +WIFt/33zcnh+ib555WpDSoScC+fpnNSKekrADJXXe44tRcE9XZRXDHNl+ceXyfLeWJwh
	 elLLx6FsBeIugSYqVrRCbdpkiBbinkJT0TYHAKv6dnaU9u/5pYTjGFrsCnZexTzKjppku
	 mfAqg8omP2ToIIQOQLvMtvOI8n7rAvpj+AD1BtCPzckKXuLushZNNXbAcNarSH7FF15ZR
	 jfuNGT7ojSQW3o0Yp+HOHRW9YHrqM0EPfISOUgRCNJemK3YQ64LxETTQSoK2Y/sKbYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0OBb9YF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA460606A33A
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 20:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0OBb9YF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761483;
	b=3qepFH8nFERR7NTjHdrU4lazTol66ROboGSVH3Pna/CNtJqdt7zC0lR+uXq6VFxyaQiN
	 bMz0kkR8TJ1xBVDWx+BMZrmhQI1JJJtnuHKoiMV3CjuJyHonkT6ULFzk5GN6DMBVjW3/u
	 9QOXHglBgaKnuLWoNG7YVk6xJ8jd5npb5rkCi7VM4pBSzcxD2roW9ogKbSOguOXkqFMfU
	 ohU2Z0FoeTOWS9IOI+9zCfEL2+KhTn/ImBim1EDoE7+2grlZF38xrl2E/bd7NdxQWdVms
	 18QH+D4txhZVMvi0FLapqLg0DEwnTu5NsRZqnd+Om3SXunvovW/mBfgMQF/3WTj55hw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	b=2GFzmTDvLDxcnH6VYYQP8ZoesCbCkHYK7lchPEe0TyyWLiOicyIMW1jORPUfGgaDiDFg
	 y3PDaQ+yLHFn9JEK2spJj2LKAsQawrS0gJVRHUsmDLq5hU363Vl9xWcmj31BWVAdZ32R+
	 J1qQ+bPeBG/3tc9S2jwSiv8Ps4WzDNO4/63MlSVQPIs4ZGQwDwqm+GY2q3i77tSDbPBUs
	 4ASaAok/FJlLOlMVaGZwWjQpZ12JcvV3KfdEEbmqe49EUzygWvVpAFOjYP2QVJn2I31Z6
	 DciMS54N1pmoTVAIdK+Y/Xxk+kFltnDNQJuAMgBCswlE1a2NjR6TH/teopICyLo6rkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF05F1F00A1B;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761483;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X0OBb9YFLuIdWEP12R3nhWvFO8r7fWrJS8P9gsfEHhftN2YHc1D+CecNonmMuwFMN
	 fjK3Q51VYmeWUPu9dM25b8irUIAUuW7xCn0lHzFhm3m23VHYNm6bw75HPQodEfH5kz
	 VYwrVZkMxpL35pIcGzHDasmxU9Kwy0RHtedqXThhD9PuUnNVNk73VqvpIseBvGp4dn
	 nIfo+QaUQm4dZ8lzUt5aJMhaPxZ56dUX8ivvMdDP6M+HNE9DxWvDclDrgPxmrPmEi/
	 P9NvYRBYcAKgjZvSvYh8xGtY3fro3da7qELI8rz3QB4RKkH3vGz361oiXHiGVkOo5O
	 SYtMOppODEnRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6DF551558;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:34 +0800
Subject: [PATCH v9 04/19] mm/mglru: rename the generation offset in
 lru_gen_folio_seq()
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
Message-Id: <20261209-mglru-fg-v9-4-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=2491;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=j9hVMTxtPoZhyRqrKh1wNgN5F0akVAhzMG1d5NLPrNc=;
 b=aX08UUeE8rtxnoj5FKOwXrCF8uA2x270TXDEMOV0qdrOK1bUPOhGqSOdswknjRL6GRRHfBFDF
 Ty9k1FlvJEFDMXcj3ad5GA1UTQS+QvCUUCNKAVlVv3Yc3tmt4CixjiZ
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com

From: Ridong Chen <chenridong@xiaomi.com>

lru_gen_folio_seq() computes how many generations below max_seq a folio
should be added to, but stores it in a variable named "gen". Elsewhere in
MGLRU "gen" means an index into lrugen->folios[], i.e. seq % MAX_NR_GENS,
so reusing the name for a relative offset is confusing.

Rename it to "age", which matches what the value means: the newest
generation is age 1, and a larger age is an older generation.

No functional change.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
[kasong: dropped the comment table part, the series rewrites it]
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 02a09a2aaf6c..b68b971d5a25 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -322,7 +322,7 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 					      const struct folio *folio)
 {
-	int gen;
+	int age;
 	int type = folio_is_file_lru(folio);
 	const struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
@@ -339,15 +339,15 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 	 * |<---------------------------- MAX_NR_GENS ---------------------------->|
 	 */
 	if (folio_test_active(folio))
-		gen = MIN_NR_GENS - folio_test_workingset(folio);
+		age = MIN_NR_GENS - folio_test_workingset(folio);
 	else if ((!folio_is_file_lru(folio) && !folio_test_swapcache(folio)) ||
 		 (folio_test_reclaim(folio) &&
 		  (folio_test_dirty(folio) || folio_test_writeback(folio))))
-		gen = MIN_NR_GENS;
+		age = MIN_NR_GENS;
 	else
-		gen = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
+		age = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
 
-	return max(READ_ONCE(lrugen->max_seq) - gen + 1, READ_ONCE(lrugen->min_seq[type]));
+	return max(READ_ONCE(lrugen->max_seq) - age + 1, READ_ONCE(lrugen->min_seq[type]));
 }
 
 /*

-- 
2.56.1


