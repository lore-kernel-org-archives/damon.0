Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797654114;
	b=TjKKunz2ddbjLlBZA5mXPl0JzIAkiLrC7KLUnOzsA5VrPWBp3ntkBplCbSPVD4Ex90qA
	 l9vthP7PWE9EWzUOrV+W7AH8j/CRs8qgAXF7UEBXalOAhw33VbY33OXGYLZUN6FY28fb8
	 f2ZFIhi2Bzet/tuQdM5mCb9S/vLLA7u3T06o3Ysch8dGAGVvkWN4Bj23KhXAenDp1Ypi9
	 F4n2LtHPDetF4CTE7BnzdbSSDxJcA6GNpEgZP/RDJAyURlirWWJD1Ziux4XPUeuBTgD9U
	 sBQqN9PCHfVvSOlTA8KuDdTF8ZLafEhEeA10ujutpXHzdaVUrQnDiY1eY//QiYNppCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654114;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Umrc37E+PkXWuL5AOF766NDbETByncPXh6taGG0o/G0=;
	b=uLcB8y40Ey70K1e/+fVE8ANAfQcMjnKIO7oU4qNqLWwNEfzB0RjnJwrjJcYQQCzD+nQ5
	 ZX+g9zTDMXbW7RtjTv/g2NkxHFLADdOu2fxq8i4ny+CaXUGyjGNkOsM5CtUbbcjQkUqFi
	 BmEZvj7fxFxZcLH6dAvd5HHaUI4YfmsLW4Fy164JzCwjclCN/tjZa7AzZO3xRRLjT4Bfq
	 l+lS1QHMg4PGWyVlF+1+qKqyYd3jRD3MgB5y/5hrLgkOw+CXkPOnj4kEZHmCmJyrDuQ5G
	 Em/H8BBwbtWKw1Gm9DX0+ik7gyrzaDSzzNBfWhFtMy9RMvRZhEG6Bqcs6/LpGRb00/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahl8xXJL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB13606A334;
	Sat, 19 Dec 2026 04:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahl8xXJL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797654114;
	b=WCMIKoEXehusZ+vlAxdhdZ6zF6JTnGnTWc10e/uLcY4nJAHkNvp7pMatrQRyxnD4QDws
	 uCGAftLUlvgru1/r2yS/CasfuPfbc2uj+DEoGdWxI4R31VsBYaiW1t+wOybpKIdixl4qE
	 P+2Z1hwrErqZ8cKhrI/UAu+PeWgcwNQsvNcW6a5TvsAn4tqgU49pWpSb75dDnFRc0qLzm
	 5MgNb+zCgNFbChL/I9NpZAUcuLF8qXPT+7auMrTklz0Z32tA4Ibvsq8hdBMhfF7MmcVxk
	 nja7Vzm5GegiNMsSWFRiygLGqEfD+5oPU8kM+IAKP+775Ff5c9h2+1w01lnrbeUUceA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797654114;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Umrc37E+PkXWuL5AOF766NDbETByncPXh6taGG0o/G0=;
	b=nlmotHPp6N4w+c+00jGvx5c+DDQCfTbrfccgRWh1z3ayydrURscuGfiVJ1kG83WgHU6E
	 t56f/xqNFt0y6mWfT/PZcIY5Q1gFhSgOgkKryHIfbiaFQ/Xv7yr+UW9LsJ4E4qpGfHNC5
	 k5C396PW1Ndd9Z79hU7KVDmRQjKLQs6RrFIf/adQJ1zM3DhaTese8rzgp5zR2SxnVKIWF
	 5i+gps2IvU8w3ncymBVTSshlj6Qb80+4gDZkzs2tRWom0l8hcn2DZQjKEp6SxaE45ALsi
	 +j90lvS8tJsb+RPgTfKYXg80XAgD1pxBvsAmNoApOoueoJIhlyuNcc5vze3EvKx7HLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 717C51F000DC;
	Sat, 19 Dec 2026 04:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654113;
	bh=Umrc37E+PkXWuL5AOF766NDbETByncPXh6taGG0o/G0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ahl8xXJLyquHIB+Ba5mPNy4X/QHijZ0NylHosZB+8qrEs+H119sQGSf/WzgCBpH/K
	 v7eDKoJyAh7JYMOQlzfZhmtyU+ekDbiX6f9TbIv1rZ7nRWzCWJitZ5NImF92P/lXbn
	 JcSRXFQMBdlcrowtBDyTUWQhSYSStfkzCut8kn7WfJWG9hJ2KQsrCqWMk9r36FF4sS
	 CptbpR/duZ858UcGEzSV1VfZLGLgabeHcdzDohQ5L0Fhu+CzyzBa0X0SVBTpyBdzoU
	 Dsi/Zev19Pff/x1TT+DcI1SL4lowskaHofCz0qexTkHGuPGNK6aEFa193MiSWt3nYT
	 J+Pn3ias8D0bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EEFD4556BA;
	Sat, 19 Dec 2026 04:21:52 +0000 (UTC)
From: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Date: Sat, 19 Dec 2026 04:21:41 +0000
Subject: [PATCH RFC 2/2] mm/mglru: count repeated pageout swap-ins in
 memory PSI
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
Message-Id: <20261219-psi6-2p-v1-2-4b87777e7d23@crusoe.ai>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797654110; l=2644;
 i=arijit.desai@crusoe.ai; s=20261130; h=from:subject:message-id;
 bh=hMV8BfNmNB1t9dQStQ66C2CUcdPg3prXviskvpY5r5g=;
 b=1u7JYbKnaAk5pUYJAVyY+Fwxz2i30N4lqqeff3BdKDn0L9wwTlqBFCsiMwH/OMPKYb3GkXeNU
 OHdrwcZyFHVCminP9Vb7eTV6QcARwAi50T1hF4vCKAy5/H7Fw99K4Rp
X-Developer-Key: i=arijit.desai@crusoe.ai; a=ed25519;
 pk=fhZ7RksdC2CoJKc9JE6T3wo7VKQBq4PybPWqWa0K248=
X-Endpoint-Received: by B4 Relay for arijit.desai@crusoe.ai/20261130 with
 auth_id=1704
X-Original-From: Arijit Desai <arijit.desai@crusoe.ai>
Reply-To: arijit.desai@crusoe.ai
Content-Transfer-Encoding: 7bit

From: Arijit Desai <arijit.desai@crusoe.ai>

A page that is paged out, faulted back in and paged out again before
any aging comes back with no refs each time, so none of its swap-ins
is counted in memory PSI.  The classic LRU avoids this: it activates
every recent refault, and an active folio keeps its workingset
classification at pageout.

Do the same under MGLRU, more narrowly:

 - In lru_gen_refault(), give a recently refaulted anon folio with no
   refs one ref, without activating it.  One ref is not workingset,
   so this swap-in is not counted.

 - In folio_pageout_cap_refs(), keep the workingset classification
   for an anon folio with any ref, so its next swap-in is counted.
   File folios keep the MGLRU-FG rule.

There is no generation test at pageout: a read fault keeps the swap
slot, so the folio is added to the oldest generation, and a young
test would miss read-only refaults.

Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>
---
 include/linux/mm_inline.h | 12 ++++++++++--
 mm/workingset.c           |  7 +++++++
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index ee0088345548..e47ff44a3b1b 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -358,8 +358,16 @@ static inline void folio_pageout_cap_refs(struct folio *folio)
 		return;
 
 	refs = folio_lru_refs(folio);
-	__folio_set_lru_refs(folio, lru_refs_is_workingset(refs) ?
-			     LRU_REFS_WORKINGSET : 0);
+	/*
+	 * Keep the workingset classification for an anon folio used since
+	 * its last pageout.  No generation test: a read fault keeps the
+	 * swap slot, so the folio is added to the oldest generation.
+	 */
+	if (lru_refs_is_workingset(refs) ||
+	    (!folio_is_file_lru(folio) && refs >= LRU_REFS_REFERENCED))
+		__folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
+	else
+		__folio_set_lru_refs(folio, 0);
 }
 
 #ifdef CONFIG_LRU_GEN
diff --git a/mm/workingset.c b/mm/workingset.c
index 79cfaefad772..0532f07aaa3a 100644
--- a/mm/workingset.c
+++ b/mm/workingset.c
@@ -335,6 +335,13 @@ static void lru_gen_refault(struct folio *folio, void *shadow)
 		}
 		/* Refault is also promotion, cap the refs like folio_inc_lru_refs */
 		__folio_set_lru_refs(folio, min(refs, LRU_REFS_PROTECTED));
+	} else if (!refs && !type) {
+		/*
+		 * A recent refault is one access, as in the classic LRU,
+		 * but without activation.  One ref is not workingset, so
+		 * this swap-in is not counted in PSI; the next one is.
+		 */
+		__folio_set_lru_refs(folio, LRU_REFS_REFERENCED);
 	}
 
 	if (lru_refs_is_workingset(refs))

-- 
2.47.3


