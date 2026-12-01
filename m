Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156387;
	b=OC6fygqbTnJDeRIltgnTykie/ieP7wbh4UmeLbnKO8/RoLnbAu5Z9GlDTB/wS/rgbdmG
	 y9HFoYy3E1Ca5e2vSUkU18+GH8j2qo3FNDgNkcEMPW79Y+dyeW+ri15WDw4eowwLitpKx
	 EkMvlXyIJhXdoJ4aeaOf4zq+Qo0NmliB9pdX1iJWvBRekUk0FaNvWKDz3btpCQYMuz+1r
	 Mnbuysx2f9im05+Cd4Kpw7EuB6LkN5eteAfzID7Y/SZRc33q/cC9yv5xXePWR88ygmYnM
	 1pBX/Kf4pqScNMDE56g/ccIwK8guwrelwnXcJQNFAh4aCI2pK9pUTzf9Dl3zmGB1vcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156387;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8QMm67cj3sP5JDq6M6x8zQ2a1XbA3Fi0yuEQ1niugII=;
	b=GF8N8zo4dKa1Ru0I0R0WaDzwpfSdNvLhKpl7KELeyizb11e2mEMEhLHqJyrEPXATXAjh
	 OJuyMXPkDwek8MPzv5iOnB560br2VeecFoFm7aIUaTBoXshaslxiyC73bCRRZXVp5NhS2
	 yCAkKxyDn1M+U0Q/4GBS0XAEE6CoDS2HyBcePNnoLJ/8Jjr3WCDA4jWABSZZVEALDIr1D
	 xvZv2AfMOtWvRY4lL33ocLs2zt2dLB1encSnl/vCKiHplQjQ3WkWwkIku8RE2mUI3z0O0
	 mfNR57dS4NKSY6O9qzVz9wkf5RrMiABlkS2d0IHbUks+KmiszO6L7InYMHhRfAuXF/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvkDPZUY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC30606A32A
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 20:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvkDPZUY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156387;
	b=e8NJ9N9lc9332hdvEL9rSFdvsXwA8nkdGyQNQDMpCNx2QfYIjACGBkFbgPgxOFv2kVqq
	 Z3P7is799kRHuJRFM7N/cuqFNCeaW5ngHLxs+kZLQDIc+bnbux0meC+EQs/V2QdPJ1c0T
	 BgiiWrF1mvVhCee7eozyCu6R6WxfZ64rRparztH+gZiXcdK66bFLnjlUdJEnDwq8ux9ir
	 AcXsWIWgUEykN2Wge5x7CBeXxzsTaiwUlZxbk7jNhyr3Mm6AVITZ2Yk6X12y85nti+2Vz
	 Az4vFtCgJxvf6ih1a8doR/4sETNQDgp8Aji0TBuCdakIUA2JRBvy7DGyHPVe7e7POtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156387;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8QMm67cj3sP5JDq6M6x8zQ2a1XbA3Fi0yuEQ1niugII=;
	b=IRFWsMg+to2c3WHriPjcdOJCHp1PjdLpH/hVjTFl8bqMlAmw30tOM2BKqsfBa5XYLFx7
	 jhXDW9FDn+qYuTRc1Z08XNHp+nVGbePIbVU8nnJT0agSfaHSnTuJ1YSvNtYhFqcp+j+gx
	 490RM5leLXpVM47qUAcMH30VcpXPF+HoWYueq2RQd8hutWIc+/k7SoypZQ4DjUXnNatIp
	 /dDiVLmwEDMtZrGUudxW7VLBuqMNlH2+/SV2qhoA10UTOgpwbhjn42xFElO8PLnJJQTkg
	 SSseyoRhQaP2W5vMik+CLJVSJS5neIQIlDPW3hgzTpET/SZhYb1vSkfj62q0CvwR7DA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 404A31F00933;
	Tue,  1 Dec 2026 20:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156387;
	bh=8QMm67cj3sP5JDq6M6x8zQ2a1XbA3Fi0yuEQ1niugII=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nvkDPZUYOSYFInlq+kqCut+bDKp3LH1p2bUDGG1HNL3i86hABKH8QbXNLo+z+ScI+
	 2eD7tsmxXjyZjDMMxUQxzQPPpoIwbpLs8O1gfYAHSZBIkC1zS9Bc/pixums5TTuEMj
	 LkXxl0v9k0nqSz2LG+NxDxMh83KcimUNz3/UWfJq+XgKZK/BrPGGLtiLBew9fJT1XM
	 R2OeJ/uTs1IXN5dSGbmA+R6wtoCeptXdRh+ii64QYhOMYdD7SJ5pnrWPIHWSxTDiGl
	 4jbxThNP4Uf9RrgC62PL0AEdYMS6q6TOejwOvdMCHUbwgVRo0uvnL3z0W9fF3zmrIU
	 OhZq/qr9qr31w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 476B94F0C7;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:53 +0800
Subject: [PATCH v7 13/19] mm/khugepaged: convert to LRU refs based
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
Message-Id: <20261202-mglru-fg-v7-13-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=1412;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=gU/D6GGKgw0HJudinBxMjKx8b2iv1hFOPQdV7odkssE=;
 b=D8GPC/hEIsdb1GX9+1OtQs0W217wjVdLQBOWDd3Xh/Oxxktrinu04l/Y2iCO3RjUSyWY3nXIc
 mEBdM/7KMpKD06qPJ34TTMozKgUh5/xxm1j+I94WZ8kOwyBx3Rd5aKM
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

For MGLRU, PG_referenced is only the lowest bit of the folio LRU refs
count, so folios with nonzero even refs no longer have the bit set.
folio_pte_referenced() testing the raw bit misses hot folios at
refs 2, 4 or 6, under-counting the referenced folios of a candidate range
and aborting otherwise good collapses with SCAN_LACK_REFERENCED_PAGE.

Test the refs count directly when MGLRU is enabled, mirroring the
smaps conversion with folio_test_lru_refs(), which also covers PG_young.
The classical LRU keeps the plain bit test.

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/khugepaged.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index c27c967d3b66..9fdbf2f148e2 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -579,7 +579,7 @@ static bool folio_pte_referenced(struct folio *folio,
 		struct vm_area_struct *vma, unsigned long addr, pte_t pteval)
 {
 	/* The folio was referenced previously ... */
-	if (folio_test_young(folio) || folio_test_referenced(folio))
+	if (folio_test_lru_refs(folio))
 		return true;
 	/* ... or the PTE mapping was recently used */
 	return pte_young(pteval) || mmu_notifier_test_young(vma->vm_mm, addr);

-- 
2.56.1


