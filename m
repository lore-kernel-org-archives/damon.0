Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317428;
	b=eUuVxTKbPnwv4LE9O1Vdg1eFoALdA8Dako7U447RziGjqfZSpiXCVLqJcJwx0vx7qlkw
	 8aVP4RyPVLwfBtzgWB2UOXHEoCV1Y9DE4c0rwydCDhr+kYcELSbe60vzhAZJi8FGIyPIX
	 prHn5gezPTRYqHuaXGF+DJzN7mqHJzN/jjroYnpZkSKsR7T7Toghm4ou3epOk6seFcFRd
	 yrsn7IbH89/Rq5mHBnpTohov4fQKOLk3GgPiRGcbKQUbKz0ENuToIgLKZmDHZVu9E+g0l
	 nT/4uFiuNlIdnR3S9ljjaQmIKV36b41eiClZMAabPMTwr3M7n3NSirAbsE9Ny08rbfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317428;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uwexFwTLuNXGQYNUq2Pv92U6BqrPHg+uZ2VOpNSjcGk=;
	b=Jis54WDBME6VJYWKyrFvAEMz59zB0HePiDJVGSBc4KfkOKh/Q7UnGeKD5g7a2+wlTa3N
	 jU3soK+4zveJqYIXZYl1LO2onv+F604j79pa4wPYqbRGDZNOAbde2L3UPcR0YdSEjxo4S
	 1aAgGPNd2wru217yYJKg52Robez70gevU8Nw4+8G26O6YJH3UV3fwGQx7Z339dZFpQ3Br
	 QfD2aKvSPm5wA4ZXyCRV6e7hrmj4r94NEItDn6noHUibA1W6ukqU3NVK1COGwpKUXCdkJ
	 Fnf6NyKWZIrIZttvF9RbbEbQNvNlX5fbi6qKAJVN/cSBKdgKx6X5pmzbtHLSyhXxuGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6KoKQR0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BBE606A33A
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 17:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6KoKQR0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317427;
	b=0JHf/ODJ4fS39HR1vbcgsdxGIMLX1XN4feXMdGLgPLtdjBtFfSURESsqP6zkKnffEU5R
	 LHci3oly54TFeISTsfOSYh+RoEl7bJPZzviUYc4ZU1pPPx7bTFoHxQ31knswjr6MPrzNU
	 zHaYad7UPOtNdxOUqOU5PeXFZtuqeDWgqTmvtIcYpg1LjhOJPbmMAPfQRJOepqtfh3JlT
	 YCMF9u+gW24j6rqTKbxldRrWh2HSnXUWVooJdRMebImjoEuSiWRFEc+0DrNd2e2fAhRNe
	 0/WEdJF2Cpb+gHv0d3RHZSS9609Yf2XtKDFeXZPW4jibOBtrSF2AXM0Ci0bGISqTdVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317427;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uwexFwTLuNXGQYNUq2Pv92U6BqrPHg+uZ2VOpNSjcGk=;
	b=FgYjfYfRpULTxV2TLqzbTW9/37Y/K9OxjCsK2KI22w0iDb9w7scQkmynFXo+6B+56CNc
	 +Ed41dwOkfFRLntzoBiEy5hidtzF+jmAye6cUEZ2EpUe+RO9L8mQM90C2fFk8fXYHJVJk
	 rYVQPbXTqDps5Y64XllcLrpMl9YnZxL8DNq6PLwm4NaIiNUR2dG4CX0PfzlNKOGyJFnn0
	 0LjTGiY1DVqiW55dvOYs00BGg2mBxrEWF+8JPtvzRbzIRU2zuLvYhSDyQ4qEueNVge+kD
	 MsH/2Zd4vHLI5RRJP8D1XlO+QV2YlAr8dsnkF7U+qK54cZyhA7NjZanRzQo4DE/p7tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27BD11F00935;
	Thu,  3 Dec 2026 17:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317427;
	bh=uwexFwTLuNXGQYNUq2Pv92U6BqrPHg+uZ2VOpNSjcGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M6KoKQR0RXNUahDPNvk5IMw/AuDFBO2JvkL6hp4Mb4mG4o+adgedONmDI6hI5bTGZ
	 GpdTbTUX0JnOztOrnp5mi4P6Abab8X273wYwtvsKbHpyrqLWicB2dXatISg92MJeNN
	 EXHx/tgrnyJ+J/ui9vZ7yRMO+iOKWMbJq4V5TbWhJ7mmDm1qVIZGl5JZO0KC9Eo+TI
	 PakXlJ5M5bDaSZQVLgQsko4I7wNsJTkmUnMcZ5jazhiVJE45TcKYCFoQ9NXRV3yWhz
	 iC0OPaQh2UUD+9NCNcfKImZCi47zsmTZtf4mEXlW/74MsYU/jIraJQMFwCtpr4tGg7
	 n9JcziDp8pxNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C026C4FA77;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:47 +0800
Subject: [PATCH v8 16/19] mm/huge_memory: mark folio as accessed more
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
Message-Id: <20261204-mglru-fg-v8-16-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=2344;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=i/gmt9EcEqxHEK7ewYzdubOFG1TOjrAvbiPZYuGGc+E=;
 b=9OBJEMugtHoakiOmwZ+k7bT7wsJ1LtTrA9mj57XCFs9mD/XwJKSUbnQDvX2vZCG61L8L3auBd
 47YHYyo+9/DARi5O8XKSLOwbW7WW7tMbHFwZJ+iHhaWNkWc9drF58D2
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

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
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
index 415df65c14bd..e9f9b924e08b 100644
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


