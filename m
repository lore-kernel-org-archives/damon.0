Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156396;
	b=Xg20zh7pkoQQsfC07EL0so8brZMf5BYnVA5Lm2kOVFIYX3+oOBEqt7ioJhWtIxJyCp/2
	 16rwFz/h9h4bbQW5bGboRH/95VI2Q6sUImS92uFXed7WOv0JRA4Io/Zg133E12RSE69FN
	 P/ZSvGRarSlpkJeDkx5jpQyMu4rGHt5bkbQSUwFHeK+sSicCVR7YS1k5JI7s/BIMXrAXg
	 Yie4X43Q2cl5fT3K/fmIeonJibcBnIyRgZkWpXVfurIpGVwYK4NGAMwnrodZkjjpyLgUW
	 Eou5ZgdqC3N+njnaT8mZYvxfhzaUPKMuGpwOIHk+7vJ4UJ1tRsmtHBaPfk2k6T7jJVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156396;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1J45cczzBjOu7gP5DjRgN28S7iq+O7rU9mDQ+J+0+uw=;
	b=4JeR326MluPqnBa73kaT23OUXfEoHiIxeDQI0pGCO8c8EBTuqgaJQBsWRwii7WygUp2Q
	 JRtKEJe7kIC6Ufu/+B7EVCrL7mS33NZRUgy+Fvo8vDuTxGlaJ0DYGqK5qCWHM/KE4iSjC
	 z+WlF6YUs059koIHbS0SEu2qgluvK9QGyMrRXVq5uROuBmCpWnkK3H+/464J3JtaAb2GM
	 lfS01GQEzK3LPgwScsAawInNAw3dR7L8JShO+Id9KQAZP21v2y1C/O8wKCFGXysqBJzVI
	 BXkMgiWTVzLEXiMT3qazriflz44qTRe5XUr/p/Cy/Kl00L2i9HtQ5xnQn7j8tu8xdGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTyNMREM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3DD606A693
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 20:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTyNMREM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156396;
	b=yfmGMcNF1mxw5ERJkDGV5fbF2urmufNpN78r5zlhi4rkzKMyZ3EHP2OZTU78ZWFqKy9Z
	 LJlcY3hke1VcjTsHHkMkoyEJP/PyJZ2NZ0kJvCzLjKl/YznUbOsP8kBFd2bw5mTIM/iWo
	 JdJplNbaUwZkHT82eZwYlj0s6XVB1H1ZTSrYohGm+MYcyrDFIakfev6bVB5gmIZC6fkId
	 B8X5fR8rjWTFIjxuaKwz8w82Jd7PYKVsOkLZNAgcm9tu8wiA5Dj6NciXgfMXPCBFsLkqD
	 CaFCOizmaPw+LPehEkWYR3UaA39KN84waBtr04yxjSSe7GQH/cTiLPHj7b9urDRUlVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1J45cczzBjOu7gP5DjRgN28S7iq+O7rU9mDQ+J+0+uw=;
	b=JZsg6cT1+q2TixaQDscXw5VJ6fxPo3Zr0k7vkEFBADVVtUnOPLKdrrHEd5M77pQEWvpw
	 L7PUSeId0BW4G1sbonPTZVD+q7uFLjLyDKy7lYYgfPp8cUXibwcUslXiu/IlqEFyGlOcE
	 1E84rLNtL+Due4lXHqlcgQA7ZtMivDoHmvks0PP6wb4SOmA2nd7qkXJYHconGo6SEHAXC
	 e3UrsPXQYjFmXYnAIiMb5EXApHgM8dE24DeRD7zA5n0mY70PjrsybKoPmi0dj0+wcLQZH
	 qucQkFpy/0nWCdOHy0p+cs1XFBkgC5dvmhvvH3uyZOZUr45JlSIIpZvLaaEDQb1l/Lw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0DB3E1F0089C;
	Tue,  1 Dec 2026 20:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156396;
	bh=1J45cczzBjOu7gP5DjRgN28S7iq+O7rU9mDQ+J+0+uw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NTyNMREMI5ZiVmw8If2LznhwIAVoVGvB8jRsbAHRvcCvPRf8GzR4EEJz4KuSbZRY8
	 LwS0fIsAaEp7DQG8gdkAbjLLeDtdMo9m7tblW8e/AXXsbe26+OHcV9PNwqvk71nDxS
	 blzoH911gubgQnsyWGrTGh1TyVANgNWg9aZdsZT9pP6tiVuNf8ln5nox43aQjSx+jw
	 ooQvEjwfzt85QWF4W2f2H1Y4P2FJsLm4616CdZUfgI+Ner811qh2iLUMfUnVWe3sFd
	 BU5QcsKIrr28uOwHCyrlfbcTdNCkzCBSa5njxiO5zbZxODMqZ3o97uwTQA2V/t4s5n
	 SyEoUwlQg8MCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF88F4F0D1;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:56 +0800
Subject: [PATCH v7 16/19] mm/huge_memory: mark folio as accessed more
 accurately on split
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
Message-Id: <20261202-mglru-fg-v7-16-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=2343;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=9CLt9iLw7SH+cKPJ11VJ0FnylHCqZNlcuXuK+ieLD9s=;
 b=mnfBBdix1p2HmhaCwu5ge1zxCJi2SLWvPu+xYDa80j/B73EWdAQW5tQZyXf4WhgeAkv0EdbY+
 ZYmxi8iboyGCZ0fVrpbaDDRmpvtznffw7Nn7LpxVBjl+C8GTsZS1Xjc
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

The behavior of updating the folio's access info isn't consistent for
huge mapping splitting or ordinary unmapping. The page table's young
flag has to be translated into folio's access info.

Right now it only checks and sets the folio's referenced flag, which isn't
enough since folio flag updates on access have their own rules. Ordinary
unmapping (zapping) calls folio_mark_accessed(), but only for a VMA with
recency: vma_has_recency() is false for VM_SEQ_READ, VM_RAND_READ and
FMODE_NOREUSE areas, where an access carries no recency info by
definition, so a split must not promote such a folio either.

So use folio_mark_accessed_vma() here too, like the zapping paths. Keep
accounting the young PTE as a cache access, sticking to the current
behavior.

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/huge_memory.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 7c535d3bc501..fc4ae1efed17 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3112,8 +3112,8 @@ static void __split_huge_pud_locked(struct vm_area_struct *vma, pud_t *pud,
 
 	if (!folio_test_dirty(folio) && pud_dirty(old_pud))
 		folio_mark_dirty(folio);
-	if (!folio_test_referenced(folio) && pud_young(old_pud))
-		folio_set_referenced(folio);
+	if (pud_young(old_pud))
+		folio_mark_accessed_vma(folio, vma);
 	folio_remove_rmap_pud(folio, page, vma);
 	add_mm_counter(vma->vm_mm, mm_counter_file(folio),
 		-HPAGE_PUD_NR);
@@ -3235,8 +3235,8 @@ static void __split_huge_pmd_locked(struct vm_area_struct *vma, pmd_t *pmd,
 			folio = page_folio(page);
 			if (!folio_test_dirty(folio) && pmd_dirty(old_pmd))
 				folio_mark_dirty(folio);
-			if (!folio_test_referenced(folio) && pmd_young(old_pmd))
-				folio_set_referenced(folio);
+			if (pmd_young(old_pmd))
+				folio_mark_accessed_vma(folio, vma);
 			folio_remove_rmap_pmd(folio, page, vma);
 			add_mm_counter(mm, mm_counter_file(folio), -HPAGE_PMD_NR);
 			folio_put(folio);

-- 
2.56.1


