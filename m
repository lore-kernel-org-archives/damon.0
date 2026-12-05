Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435529;
	b=Vx//NL+ot4a7Uhjug2cAJZdtBKhiVJAr7m5Vy4GnJPPyFgyTb8VQJaw0WmNgQDTpT4PH
	 m0Lmefdt+IFZQzM+k6TVzZ0B8AZRRcY/ILKnZ+ilHPf44skaJd9tvQuSpBvkRrAD/ORnZ
	 d7gr36W22L5qYK1I38tLKgMaDehV70Z4ZzCx4OiZmOGa0FPftEzFCRXuN/5xggJ44eXcQ
	 KsRhoQqzWyVzzRDiHcRFkavoS5uh87zePt4XByPnErFFNJxDWU+RCDY+BmiZvD7l5R517
	 lGQJzaFY7+vAuLo/aXWYGBrAngUQx1H9XSJiIkiXdgLS8gSj9++CTNfRomorWLIr/TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435529;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=acR1i/akcgg/feTNgG9xlw2bwb6Dp08ZDvkRarHcGAE=;
	b=Ziv/VxHOVo49T+EgMM2Cwqj6gU6JSNS4r93RH4/LL+WaiYWWsopJULnge1vhCabSsDLK
	 wFCkrjA6CgDuXqIiqoVQ7p8ntpeQizev8GDYCdhdrEojl7gEqveHK5GSnTsLJ8Wx5jpfi
	 8ih40y5xXjY9vOEYvqIOQAP707dci4VNC2Do7WhA3SaQqn/ZCo69Mkww/lTgG486wqBiS
	 ahXwfyTBjeSqn0Z6rfmi/saWDsV3M2GbZuftO3LdvQPG4LMi7GsHOI+VqU8BG5Ooime3h
	 0BOk2F7q9YXvJHDJvMChBRnoQXWc628PKzImW500fa7BNxaAx0M0S3QXxLryW8F5apw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=GiOHXa2L;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=m+LAw8k8;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7788606A32F
	for <damon@lists.linux.dev>; Sat,  5 Dec 2026 01:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7788606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=GiOHXa2L;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=m+LAw8k8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435527;
	bh=Nntz6kldaojxyLGlZ3bgi8la+Iihb2V0l07kaVnP+eA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=GiOHXa2LDNwbScv2d0E2VA0Pw4VG/yp9RudlgyW0gLgl0MobQPIVoAhFYi+1H6Kqk
	 47jEqBV9pUAXqc7dKBYSB9FhzLeJL9B2E34Xs8T0B5GJP8YADVhrZsV9N8JamSmIJh
	 CkBZnu8wH+k+/9cogh5N/yu62w+cHjbGPcT6n0afU2S/yz3nuEURDHXPSU9E9/MaGu
	 ESj3uj704ON3vjMredqHD6+++QVj5TG7ourjCYKZcaCaVPoSqRnvyJBID5oNs3BcXv
	 PTJIKUVNnKTdljZzzO5ipaPVraDVSVAW+xzoHYQlapW6P5Xw6XJPEeiW0KVY1jGM9m
	 xKTJ+WN01P2uQ==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id eMINOHxnSii7Tfo3a+6+ZA
  for <damon@lists.linux.dev>;
  Sat, 05 Dec 2026 01:52:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435527; bh=Nntz6kldaojxyLGlZ3bgi8la+Iihb2V0l07kaVnP+eA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=m+LAw8k8j5dylEuYVFYVDVQR+d0hUFwetx3a49jmZfV9lcg4ioY9506zW/kfo+3fy
	 At7D51fsYRcDLab8zcZE+UomYqNlyEKdkGhqMfgnUZhJ5whxoLOiYQ0JerYEik6EsM
	 CFgmfFUi5PLRIu6e8S9phBcZoWRoJLJIukaNaq+4VwfkcWIV6IFUvmUfFqNo8XpZMz
	 nlTo5FWSmNZiUCtJrIboQGYLk0HyCGlRtRur/1nqoIl5/xvNm7pAtG4qOVYqv5g5Nx
	 wEsq8X1QlGeyFIHRl8HrXDFvLKrWXPNWug6FkKM+gL0/jtj3qwOYljQUPTJNvleTjt
	 u1Dn2IlkH4M8A==
X-Session-ID: o32NXF2ARvuZUrvu+RP4Hw
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: sZKmFAMlFqJZ+HmrKouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id o32NXF2ARvuZUrvu+RP4Hw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:52:06 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 3/4] mm/damon/paddr: prevent address wrap in migration walks
Date: Sat,  5 Dec 2026 10:52:03 +0900
Message-ID: <c0989169a19319f175e23c51ece906d0de3231ca.1796405525.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1796405525.git.kyuwon.cho@skku.edu>
References: <cover.1796405525.git.kyuwon.cho@skku.edu>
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
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index a90ac8ad9043..0962a246cc2d 100644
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

