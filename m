Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366224;
	b=b4wYDUvyBji9l8fcC3BPKgDEb/e0GSOkygK+X8+2lbbj7xidtLPe/0MN7/ZsrARdSrlg
	 juwxAGxT2Xr78Nv6nLvXCnkcZja/h8vmzXi3Wc0vq5gpDYB3O3C1AQd7j5EODlJmLAOuX
	 4Ed0lORiEOCixfPyKZrkOv3IClet6VaAEtFNZAMj0VhLTh+MaDnxvHXJWIh9+7+Ne84Z0
	 tLK8jGJRb99YNCu2Pj+KWKLqA9qxKf4o2lWcFhBT9Q4z46AA/SOnkqfo62/sifXm1ZE5B
	 YNT9MZBiDUUQT7mhk6MfuCNWGaIYL82tBE3/AMHA9JQUp2C4M8vpB4NrV8D8/m9pgqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366224;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aSjOL8rulGE5u4mdEFrvOKkZ3dR5vzdl6SYRSoy/R3Y=;
	b=PahDIhW+6koAX4zvYbiDubpnYrHbpwqWho0ROOCfbUhMwknuXWcNA3AS4RD3bwBcin+U
	 nmuj8Vlg2HomcFNt2uLNgs/JSWuYnwE1U/qkYQ5e5kMeBJ/DL9DOVaUeWJGqTdKRukvcT
	 EV838JLgm5sTrJ5YK9EhMXaYTVWtBbKaFKXSHnCUo3kmgf2b5AKNZzF2ZYlLQzR6lomdK
	 XlA5FJ2/LIwlqXnHksxxdIYlJrfSUpu17usiyDeeWq3i5vgPlA43W06iVmBcVYv/BtJQ/
	 oy575F/Dw/1cwlqSdEwh9hMyP4KfpzAYmydTsU8q3ei1phMyNqHjwetpqp9mBryPxEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=wotnItNg;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=cFHEnT5U;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DC6606A32D
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 06:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2DC6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=wotnItNg;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=cFHEnT5U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366222;
	bh=Kmt/WwGrHccstnjFisiNCXoISR/Phj13MVV0pnja8aE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=wotnItNgFIAXiS98dZR8WSV1cgPp/J1nnRSNofLh+UDrP+DqRF2honOYJ6zS0PrtI
	 iKwN9TldePQaAB4zojm4epTE3pzTdZDAbXY2UgwTbVIi0PlTfLeDDLKiFnkRVwv/WG
	 uKAjQc5Tuk2wV1CcSTS3XGlJ8t88lX1Mmw2SSwriwrZidsNljdyqg0uFPd4WajqztQ
	 dR8ZaBhin07W4m8zlwVNBJhHRaUlXeYyDUpeNLS0Qi+fi9fur2Ld3Ls5cSMWe9Glrk
	 UBeTDb1O4gvjXXEX6sRjhLJxpCCVEpoAU16uAMGlIFeBBgr+g3ZzbIREdzz66LtjMw
	 nRsyrPw2H6qTQ==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id Barl6COfTZeaj2yhvrDQBA
  for <damon@lists.linux.dev>;
  Fri, 04 Dec 2026 06:37:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366222; bh=Kmt/WwGrHccstnjFisiNCXoISR/Phj13MVV0pnja8aE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=cFHEnT5Uek1TSmFNqUstS+UnM+0xmnHft4IWPAbyXxZz9xffmc52qwogSjf0z6A0o
	 ltbARSmf4Z3UlkVhiqnTuCdMGYwgky9Xni4T5NK5oSj16OcBBkk2buhg5XOKNMT1AF
	 v3K/uJ36AIGnbrQ1oBTe6DABjQPZZTGlgYpv0hZl6Bgr6BdxA7dy5jQfNQvXj2HoPK
	 mWFzVpnso+AOHlRWvjAiiFgyoXn80fhoKWyXrcn33m1ldy7XAi1g+Jfm5zQ5qzVoB+
	 VEou3b526wGn9NrGXjjnJc4wrP1OCfH/jL5UwP0f95vOO7ApeBmuYGByLSeIqbev4W
	 FrscLPGMgrpqQ==
X-Session-ID: pfD4QeYyTmCEhxxcVs5y+w
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eZnqKqMlFqJZ+HmwKo2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id pfD4QeYyTmCEhxxcVs5y+w
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:37:01 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 3/4] mm/damon/paddr: prevent address wrap in migration walks
Date: Fri,  4 Dec 2026 15:36:58 +0900
Message-ID: <179636379461.1106205.15590955676206233502@skku.edu>
In-Reply-To: <179636379461.1106205.17118044826561378975@skku.edu>
References: <179636379461.1106205.17118044826561378975@skku.edu>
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

damon_pa_migrate() advances its cursor by PAGE_SIZE or the current folio
size. If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero and make the migration action walk
almost the entire physical address space.

Saturate each advance at the converted region end. Calculate the end in
the loop for now so this stable fix does not depend on the separate change
that hoists the conversion out of the loop.

Fixes: ec1d5bab0689 ("mm/damon/paddr: support addr_unit for MIGRATE_{HOT,COLD}")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index ad6a6651ee77..9b57f5e9cf63 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -437,15 +437,18 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
 	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+		end = damon_pa_phys_addr(r->ar.end, addr_unit);
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -462,7 +465,9 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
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
2.43.0

