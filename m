Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156362;
	b=43t1Lds/2XZWt4dnz5rNm/hJOYLBAZrtYmb0jDMcMvHSvjY5Pki3f1zT2v77OAFTdwZm
	 HvUxOxS7XzX0DxcDRUAr8M2LOAzcPhclwo+t9pZQ4PWK3RiOuQVuimCwTRLEBZoAKCif8
	 aUs7BeoYpVDAKpVW8bOSCQ0THP9St03e9ZaULhFiFNk+e5wNu3Ky9+LfGSk+PY50rhrkK
	 XhBrcRaZ8se6wK5GjkJDQgsWbcLINKBt7XFP2PFRBlO/GWkbdGznEhISyvbEme4EysJxV
	 QlfZE8blDR519c8HmqvDdgGojI1nGY22Gxx4YM8JXB5GkXTbKbuAc11r1/LqYbLNRUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156362;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=uaamTSicmdKYHN+AODa2bR8pUOr8XnCIYuEPLAWayHk=;
	b=3rKAJugEVdqMndeICno0qGAResJrFMWAT9PiElqkvO/8oYfB3W5LwGHaDwH41tJAiPGt
	 Co58abJr4fN1Duw1IecUYxi+rsEUBOR5ikvQcjzsUpd9vXpLqh9ORFSJVjcXeWK7VEL0O
	 Rudbzag1GfH4oi19rvZnDd6X/jlIbpMr+4W/E822y2PU5+xToZiu87eI4LZzPG3WTpYpR
	 CVgQ/iVasVaavBR2zmFTxDJj7oGjA1eaThRBP2OxJxUoZXXlYw3cJPbZ3YXEEok+otkgD
	 g+pQ3Z9/ILHQRHjL54GKmFPhWf2kEBRTdst1QMslB6XbW3Gsp1EzR3zd11+XI7Pw0/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geHan2UT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0566C606A31A
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 20:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geHan2UT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156361;
	b=HxPf4U6vm4RLIH8385Lc6CJdL31NDLZk+ZeezHIaNi53IMTMWToKn7cgNX1fu/2Go9Sk
	 acaw3c38g/qnc1oAXZD0K98+pBRvz3NN1B89kR2y8jatnPkvgXXgZHJvP9DzWj1q6jOcb
	 yUU25ckEZoErGglrzdVggB6Q/L75kntfZa3JDB96X9mUJx9LsErrwhlX3E9Ahvvgp71iS
	 41XbEJkVsxAm3q4/UulZjE/2g2TmqyUAnCVDZYJbeisrpukmxyZLJ7Tx7A3zDhuffratd
	 vrY0r6cH9pJEsiegLIkOvo32Ss43o4VSX+W8bGdiSb+0VzrSqWbGIh015YBWT1Mn51Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156361;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=uaamTSicmdKYHN+AODa2bR8pUOr8XnCIYuEPLAWayHk=;
	b=SQiHGeQvx3w7HJ5biiU7DNjpXPl1JSunsgGyW9baRiufqcMm7a067R7k9mma2PlwYD/Y
	 3yyQEk/ZvJOsTj9BECCtMMTfIAKjcD516ED3ggCoSPZxv4gZXiUWAWw+ujnrgfntoQcp7
	 FHetPzhnji8uhcyxb7Tcww2WzRlwPMYlqfFped8uDRq/ZMKxtmS8/sGeSGObpSe17hLoF
	 jXoOESzuvJxtloEFncxfKg6UCUHa17GUO/Szm6Hux5h9tnkWXNBqtibTAai9uqxBamPXO
	 tdvE76FYa7c/Wyv4yzwcvaAEg1h94fQMNYJsvy7al+fJ6DzLZrXnQirdGTUXZfsODsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB25F1F00897;
	Tue,  1 Dec 2026 20:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156361;
	bh=uaamTSicmdKYHN+AODa2bR8pUOr8XnCIYuEPLAWayHk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=geHan2UTpPv/B05bPwAXdKPNfOIZOWriEVAEhSBWtrI5xDM58xL1W9kuFc7ItHK0c
	 gK5sJt6XkhafdDwba67ei5DSQoUWlwNNKtuM2bs4fDde2WwWePYKdbHliXbXbbx4Lz
	 MUz/c2Rl11mDIZjL9WxMhYuQHEXs+Kh5sG//FU/Kfg9XZUkrVb6hrEJ8rQ8TMrDpz7
	 fOcE+qvsGPvT7qcdzw41a6KL1dd3OvG2LUDRHI6k8516iuOeXHMO6Hx4lRAhXmKH0N
	 poh62qg5/bc4fg/D15+3FIdZPukugU86dP1e05EUfdcOhrlPQswk9XPwIoS7bXzTHZ
	 BUoJfyBSYecXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 667C44F084;
	Tue,  1 Dec 2026 20:19:20 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:41 +0800
Subject: [PATCH v7 01/19] mm/mglru: rename the generation offset in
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
Message-Id: <20261202-mglru-fg-v7-1-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=2491;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=sQT4NGWLqFHguKFN8ep21rIdjyxLNfBsDTxllusN25Q=;
 b=pO2bjRn89ON9wVJxJjljobmVtHEmvceXCXtn7qmQln+ddPGPk7mxbaO42U1FW2LpOzIlWVa3p
 eZ3RiAywCmaCrD6FZSeYr1FcX2j0aJMT0BjwlLrBdGej3kLAWk/ZePV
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
index 27c7bba542bc..c6aa1d4b69fa 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -305,7 +305,7 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 					      const struct folio *folio)
 {
-	int gen;
+	int age;
 	int type = folio_is_file_lru(folio);
 	const struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
@@ -322,15 +322,15 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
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


