Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656265;
	b=Z8zbH9lTrxqiGB1pZQUY534YXVwGN3WBhJjcIs/lsGXkiId9AoKTbliFcEuhRfzeKfY/
	 +1Q1Xx9PymD3TwogEDWHvXyr/Wm/lWdWHY9a1ebhizB3jCLxB8wEXwAUP96lYiRXQbOUL
	 bwgKhYpzSKZO40JTAxonV/B9g8H87xNtBbn7iMYG368O4SvBU17hFV4XoWZr8zgCzpC3m
	 8qLYMVke7NHEfNaCHZj0u/bva5SVmKoc/6RKo1F6+aREH3x/oHeimv2GaBYa/1vvJAo2P
	 gTaUAweaK67g7wjm6kz3O31Z/51qP9VbNDfLW7KtqQ/dOmpNQOBJi+SPYI0eLdCtjhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LbAHyg/it7ZVgpsEOgCPMImA+bxV5B3oa7Y+0ImrmE0=;
	b=Aaj9uNs8hgRkz5sxT0LryJg95wbESAbwB2hLg14KNnrVUEMvJiW2RofNm/GXkigDJN3I
	 FlVOx4q5YaEh4rCRXQYbOsEF9kZ82TNeGKI0NKBiEsPDKWsikosD1+8M4ZQTjDTf8mpwp
	 KPtm5eMpcXxT24CHatLmuzw9toq96582b5b31HcIrJljFhh3hN+5Rx3ruKngEAlNgX/v3
	 RjZbg5A94KH9vAGrdc/nJJKH05YZWC8eAv+gk9FiPkgLC5gCn1RUHOnizzA8ctt5f9w3G
	 w4Lxy3OYfz1Zt7msEyap03YprEhiwMABwgjFHaOjhwF86DQ62/v3SKgpb86E/ZmrZqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHhdrZqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D63D606A689;
	Mon,  7 Dec 2026 15:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHhdrZqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9021F00A10;
	Mon,  7 Dec 2026 15:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656264;
	bh=LbAHyg/it7ZVgpsEOgCPMImA+bxV5B3oa7Y+0ImrmE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZHhdrZqxzXTlwGJtA10BynwtMH82wM3WdnuZ82G7FtgZK52poe+2hxgiyg+9Xn5Dx
	 IdhR1a+zzkZWro+rC3ZjRwFKVhEWzpCSinec1H4Co3GD+I7tnJzoC9xdDGNu2bDUrI
	 wuvkM8lPUWAxR0Us5hfEK+PCMwUdlw5MiVHONwrcJB7WI6wIDAcxoCzCagDVi/puxl
	 m8CwRU1NjhyjBnKVJomIhPHC81ELdjbJIeALdHuFUCr64AzP9zX4dX/K6kByaVK6iB
	 7+EnpOREja28IQzn7n+W6l/fgB3zVqiRhdyTJakD380dLAycWYfRAuJY6Xvhw8NRls
	 Bgsw37a3TwB2g==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>,
	Aveline Noir <jm5905938@gmail.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v4 4/4] mm/damon/paddr: prevent address wrap in stat walks
Date: Mon,  7 Dec 2026 07:10:48 -0800
Message-ID: <20261207151050.88453-5-sj@kernel.org>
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

damon_pa_stat() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can consume CPU and system resources indefinitely
while accounting filter statistics.  Users cannot stop it because the
busy kdamond does not respond to DAMON sysfs input.  Regions ending near
PHYS_ADDR_MAX are rare in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: c0cb9d91bf29 ("mm/damon/paddr: report filter-passed bytes back for DAMOS_STAT action")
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
index 98edc65be0fe..1ef4ed1d86af 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -402,23 +402,28 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr;
+	phys_addr_t addr, end;
+	unsigned long size;
 	struct folio *folio = NULL;
 
 	if (!damos_ops_has_filter(s))
 		return 0;
 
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
 
 		if (!damos_pa_filter_out(s, folio))
 			*sz_filter_passed += folio_size(folio) / addr_unit;
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	s->last_applied = folio;
-- 
2.47.3
