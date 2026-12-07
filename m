Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656264;
	b=HM956bqly+VxfbvhBqfXH5T8xxwNUaecofgfATo/YjPzd55B891M8iwMcRHG5F7ZsfQB
	 2vQihLjCDr84o2iPJu/Zzz/REkCSC1aF7OZz+ISiTmODtQxyd/HHzE9PkTgrM4Rf9o4GK
	 oW2Z97is6ucoJfwrql6qDayFyG7HBB7mD+0cl9h88fSP684loKvOMN7QED63Dz6KF3WGn
	 KcmiSZ4UrHC8UuhJlxXwjbBe62twrgq3XJJKD6z/Zku2+ArERm4oN/RpiOZgLaA8a6A6R
	 r0z8SjDlCKHk3CoUVRNZeRYGfuuQxbbCVed9h9ZwZFyvDT3SP9+47omX2hpg8DEKIsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+w+eGpnXLWqrzA1LFK8e3jX52ybFbuG5tmJUOaQvunY=;
	b=b3z0bl4HvSjd/wRQBGIO3Mx2HrQloBlRYL84Rny9THaGdVFestiujS6wKN6N7hXXHVTw
	 1m/RCNgIHrW9O5U7oQMLrILt5ulPP7iK8VXrs58ezlKoHf0PwcCHsiNbVIlzQ8QdkBxMf
	 1Kr0XDBYhumKfJf2TEefog9VD3PD6AtUe0Mz9/xUv4iBdgovHwWG1kh5CnnuDPpN6Sxog
	 EeW0rbmfwoGPtpS3q0VM7AiWl2LgtToDjryAnm5vzfu9bPBFvon+uUZPXdqawjNRHcDJk
	 hF5NKvyhXLGDrVMp6OFEVl8RboHazIgQGW/BnPZ2aQIKFNgCTpjhA0LBeGDKcJ9CgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IilEE7WT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAF360A2602;
	Mon,  7 Dec 2026 15:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IilEE7WT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26A781F00936;
	Mon,  7 Dec 2026 15:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656264;
	bh=+w+eGpnXLWqrzA1LFK8e3jX52ybFbuG5tmJUOaQvunY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IilEE7WTEX+T7mB0nrMFFPHEArFIcLg9coiHx8G6bepdL6CAG6dhyyubsBTaJOjAf
	 HDWOMK7anvY43O2jTuLzamL3TkmNxgdtkh6E/UL+w/o6nJy1O9Ctrz9NrayugXElJ2
	 mIur+Kc1ak+8bvTOuriSbK98c/CnBsQ3153AkuMAuAOs8LQvQPr5lFMa772786r/QS
	 KJ93ARP020zWvmUIZq1C3iR+UNV0LyK31FhAWGPunPb2QYJkCnifFYq4x80RaHRtHk
	 T2FPCvaFrlJ2k9SOkvnwaK7d5BcLjxRC/DOW8+4hzL//7XEqxD8yTTm7IHcPkY4HEf
	 HnG3BcraszBEA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>,
	Aveline Noir <jm5905938@gmail.com>,
	Honggyu Kim <honggyu.kim@sk.com>,
	Hyeongtak Ji <hyeongtak.ji@sk.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v4 3/4] mm/damon/paddr: prevent address wrap in migration walks
Date: Mon,  7 Dec 2026 07:10:47 -0800
Message-ID: <20261207151050.88453-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207151050.88453-1-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Kyuwon Cho <kyuwon.cho@skku.edu>

damon_pa_migrate() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can migrate unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: b51820ebea65 ("mm/damon/paddr: introduce DAMOS_MIGRATE_COLD action for demotion")
Cc: stable@vger.kernel.org
Cc: Quanmin Yan <yanquanmin1@huawei.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 026dda569dcf..98edc65be0fe 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -361,15 +361,18 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -384,7 +387,9 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 				folio_is_file_lru(folio));
 		list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	applied = damon_migrate_pages(&folio_list, s->target_nid);
-- 
2.47.3
