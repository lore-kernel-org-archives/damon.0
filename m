Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656264;
	b=LD0oumNB9ilyUVVvV5jfg94qAmwJzMx+OcyGoAKt938GCXZCjwDdW3zrEq+Rs2ZTZY6L
	 OPEJZg2LoZz3TIPHH22jRElUXkq4zbjkXBWK2SrzhRb5QLUbeuAy0Sih8JtRI3Zh3amRL
	 PSTbcarg7GsA4KpAVJZKRi7YMueKV0bLB11GHRfgZcvepSsni2d5i7nhkGJ9R4ys0JDVq
	 GT7vILWqEAFcGyObSiu120HWD1rNmYmsJNqYJ9596VNCCrSfXnAuip1qgmfc583VPax6I
	 7uhciwWHeKHKybBtw9MlFJgLNXNp9svq0iZK0U1cqux8FoTQlqwl/TbUqLJE77WHCRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kdjf3Trgi2qW4PBWS6N4ZV/mrfeWOHtybIiDuN7YzqQ=;
	b=1HB/lqmWm/frbkTdadJBHmpv4bzBn3a4QhZqSopXLg2fzQ9o0hMUGVxQ9mI2cU6235y2
	 VD61DLExYNugAnSHu9EOmfb/RCedd82tPMDYu5PYoPuklV4J+NCKbWQJ4EWXJttPG4uYT
	 ncghc8dH6lRrPofVaDzimIa6HmmNUeVzY/1ZFeUPZ7W8ws9P+fZZi72zzWcfQqWKvAMek
	 ov3dkMxYJgTit94TLKya8JM9v2uqZvOwFequXir4ajGgYc+DM+W0XD4PEKOpJT32BUl/f
	 z39ym534QCQzQ7J4Jzw3JxhALoIzEkp6XM9yOGEgjIw/l+cJpf3t9NS4yZkDRkZ2xmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNBkoBLu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5118160A2600;
	Mon,  7 Dec 2026 15:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNBkoBLu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69741F00A15;
	Mon,  7 Dec 2026 15:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656264;
	bh=kdjf3Trgi2qW4PBWS6N4ZV/mrfeWOHtybIiDuN7YzqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CNBkoBLuOJfFUvl49K+OBx+oagPw80iXiIP5VcQijkFNPL/G6uo3WjY95W0ooEj+M
	 ykni6ZLKkxYpGiNGdh0+4XZKzo8yMyu3WhcTO5YmSjaXsCAj+dCOY5MrGN8P0l52KJ
	 wrVzO5smSVysJ2s6i/fAVNQ8Yorx1SUhYsqEMZKUhxu5v2Ch1Iq/m13EgUfaFhEYZG
	 61OH4YYNncRfyoakZNxKpC4hawXq0Sp4tWuoUgLeg40kAq3HJBbC32C2XMqiX39xbY
	 OAxgqZKFWWFvzmMnA8Zh4Fa9LZeRvWDjWemxsDZD0jl2wo0L8I8YBxjLwJJTarj8H7
	 l8IsCr1x9VGKA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>,
	Aveline Noir <jm5905938@gmail.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/4] mm/damon/paddr: prevent address wrap in LRU action walks
Date: Mon,  7 Dec 2026 07:10:46 -0800
Message-ID: <20261207151050.88453-3-sj@kernel.org>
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

damon_pa_de_activate() advances its cursor by PAGE_SIZE or the current
folio size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can activate or deactivate unexpectedly many folios
and consume system resources.  Users cannot stop it because the busy
kdamond does not respond to DAMON sysfs input.  Regions ending near
PHYS_ADDR_MAX are rare in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: 8cdcc532268d ("mm/damon/schemes: add 'LRU_PRIO' DAMOS action")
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
index ecf065dfddb9..026dda569dcf 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -309,14 +309,17 @@ static inline unsigned long damon_pa_de_activate(
 		struct damos *s, bool activate,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied = 0;
+	phys_addr_t addr, end, applied = 0;
+	unsigned long size;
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
 
@@ -331,7 +334,9 @@ static inline unsigned long damon_pa_de_activate(
 			folio_deactivate(folio);
 		applied += folio_nr_pages(folio);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	s->last_applied = folio;
-- 
2.47.3
