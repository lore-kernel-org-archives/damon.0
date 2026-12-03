Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317423;
	b=yl9otEOOkJa9hNM3hyBA/YuhqPD9/kiaJXU+RFXdH+bXJqLWflaZxQgE0mebUD3j/8T9
	 a2HSqsfX6TAlAm5k7AnZ+8ObotNZ0LCWFEypYLHYlyY5MEHoQK2FO6VmiHfRtFqdD+TYy
	 k4P572w9+YPZPJHVmoWdKrhPZsidcHqkLIRyoRVZe7v9qJCMeMIfWcijb5lTC6UnBgcpC
	 T8AHM1tmdnuofuQACOuuOncIBd6YnT2JFWUUfM+lFeBuGQ0fVTps5FPguy0ckQyNwv62P
	 JvZKUtuSr9tsqF2uOU0U+trWmqNzB3Atmz08r7rTy9U5Hs1C/unRMgSY7I0eX4OHMmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317423;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	b=B7BShH/Vu3jzG9X13751A5FbFekoEM9edN4Yo4eosI784sNEtcTh5visUm9gXkrprxLO
	 NjSCGjNXb/mAd1QPMzBo38Zhsalt4JFEksad7z5EOBVKm+o1tSkxiucezic06XK2AZqFw
	 Bj3dsMYlduFLPmfkeaNSVFGhMmU3NsioKIo/ix/lcAVEShf3V19xrGcr6WFB8HBrLpSSR
	 k4wnWR3vL5Vn0YsmrVg5UziyiLhY8gxA0G3c2iYr7MH+IFEO/y0qfDnetlyWgXDB5Uw6g
	 EJXPKu7+MF+thiBxGIaQKv96BnUS+WVAJSAP3P/zLuckh/NZo/lxDD3fyJWFhH2eg4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0AoYcJA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD78606A333
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 17:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0AoYcJA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317422;
	b=g8lljsPAmtkUYaIsZ2i2PwH8MjGyfh8j5T26NKxjRTFWBx41YQgsv+6VPFbi4FkhGnE2
	 fkapyvetQSZGF16tHLm7qUdpCkTWe+33DKZvqH0NlMAMmLtZ398+ixDo2KmQP7REwrQFr
	 IxiwUXHN1gsJLAmzCqxWsV0L0JCSkvXhquJr8EXZkY/pjvULSn5/babH3rvvRzE7D+Agt
	 4eNsEE4jdxk/haqCWtV9x2eSrdGz9mI6cI84huINu2DuHolIsPQIWRPxEWxv0haADa/DQ
	 HqXUMKe5DZysy5jc/wTKR13Owv6oVGx9ej6uOIivtKqVsglxQpd2+2mYIQX8CholbIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317422;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	b=a+mFkK/t1AnzFAQmTMr5HGFm9eejjQM+BchSOCEsk7voSp/TLtfQLqm6eUae0mUTir5a
	 lvWx2EBDY2rTodo2bbAJfOZdfT/DrIF6wTM1uPUHtGbZ7gmdzn3xs7GD6IsdjxnOwmfA0
	 VQLuFjDWEUyi5ffm8f+I2D7XJQDa5Ssu7sB9FGSQJte7/Qf0x1pBxWpBV1c1k3tCcySBV
	 deLiXqtaNIDBaUnf2/D2eOGBh+W1Fq40Vq6BYuy+gKgWdQOFb2QgtZoYbOhiOPZZRlDbq
	 5hYHh6rC6W1UWfAF7ywlV9vKeLsQIoQbodUgJSwKgQRtZgwmkA2VgCbHP0yeyvnwo0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E18C1F00930;
	Thu,  3 Dec 2026 17:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317422;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K0AoYcJA9FB3YB+mAN6OyoMfQSsoe3ryRsikPAlE23zee7NXp755IBOZQCaTRiSak
	 rrRUsgLaQL2LJoUDcG+6T4QTZQpnanwwlYN7zBTDCT44v2cKl8DGk5/jFEknAJyhPO
	 i10RsweKQJaPG/NkZUAHi8HOyKkpx+UGUct0R5ON99LBqGC87SotA1av7H8aLNf76C
	 tLR1JUR1xb8jlwXZXFOvtR7L851dHHxk3hR3cW462LvPrhCp7OQ9B4INTEDdj0lhl+
	 cleStXHXIUDZ17WYLhwLIxkiYT88GeUorSvOuon2h8MGOs/5By4JVDEvp8//d+qJfj
	 brPt0jK7Chx2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E9CC4FA6B;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:44 +0800
Subject: [PATCH v8 13/19] mm/khugepaged: convert to LRU refs based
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
Message-Id: <20261204-mglru-fg-v8-13-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=1413;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=cQAcnNasFU01mvUvCF9GvuMPL667mUAjek+BDTy8wbQ=;
 b=KW5fcrZMsjEH+zG5qByDnd6B97KlQRhP9Gg050g4Sk2RYJjDBl2BfLPlhSPI2r6oyngNa39+N
 hdxQd3HjDM8BScomuRQP/NUnTkTLGaSrGl0OrTm2rflG8CpCM6zxqW+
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

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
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


