Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656264;
	b=W3ucVNbbWX7qoR7J0eVKqNT6MEAXtuZJiOOtRmBke4C1gPT1bNYR111vYuUyWF1jfkO5
	 sDeDRJ8RA1lnYAIQS6+XB80fYGCI2HboiYINF3MQSdbi+MDB2/XFij3YWC3rctmmVRYJ/
	 Z78HhDebLMJVEVPa5oYtmE8cMg4K6XxT1YmzIbnIZMdbh1kIqGmEUYBVK2g99o/2/MBBM
	 g+gY+J0DbcEhGVjnN048k4mfSGSh65ah7NlX0QFzLINxQt5cSMMybgT3VRTdzGRH7O8GJ
	 cFvob1I/Msl4OuwJkU7ppTmkWpsWPRgqM01NBtgdGJwXIMYvPi0DgEBbni4d6eMw3FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iOau1VPyOak0SHT+CwLLRigX2pcyXCCL4TmTh1tIN4w=;
	b=XYqqVMXkE7jghSfFkt9tAPdk0bRZyEW+pcp5utEITEdIPecEPZ1TV+WPjpdOSgaMVr7A
	 KzcHtTifVyjjs9xh5mGJ2MutmEfBa7St3ZEx/gntQEwqUBuaSJeL0hF5MJ1FVuKWHloyr
	 hC8NAPMpGCMFuFJ1ghq1yEiCI7oG2asLlYoRPgldPV2HJ4/cvbLeFJwHueMyzOVRs6E/o
	 U/nPCSkjRf32g1l8Qy8zFYxamj5bd5lp+ujaarq1mnKpyC/rwcQ/GM/D1QU+dE5ckVGb6
	 z7iT2AvWhpn5B1naiyhLqc7QlZ8gGbOAbht2NRx0+u9hoQm+XgYzk4N4KhKVoQ0YjZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJr6hRIz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0377D606A685;
	Mon,  7 Dec 2026 15:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJr6hRIz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51A2F1F00936;
	Mon,  7 Dec 2026 15:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656263;
	bh=iOau1VPyOak0SHT+CwLLRigX2pcyXCCL4TmTh1tIN4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NJr6hRIzP5SNpq6U+w31LpA49ps/Yka5BlVx6xt+Yx2z/6yNMCVwB+NoOnCo8rSel
	 eIs6YzjH3n50NSn+Z9tduzlMQ3K9KH5CdOO9hkN5enZ+YHg7aqS+/FcoExZwhu9KHb
	 CjgF49hVgsdS7Sa/2p3I6B5eKomGPnDoltcy4KbzhFsCE28MrXSqyZwaqe52Rajezm
	 8Nt3Vx4vL/qv/M/EO7pNhDjAJn2Ob5LQTnDz6Qz5hO8U4I0NqyLYQg6YGmPI9bgEk2
	 l/cKNp0gDTKg35tlWx+GZGHb4A4avNz1fbCpmCrd0TzGHkeH8ZHcKJa3Acflq509hm
	 G3xgtHFsZzaIw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>,
	Aveline Noir <jm5905938@gmail.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/4] mm/damon/paddr: prevent address wrap in pageout walks
Date: Mon,  7 Dec 2026 07:10:45 -0800
Message-ID: <20261207151050.88453-2-sj@kernel.org>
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

damon_pa_pageout() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can page out unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")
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
index 2cfdc356b415..ecf065dfddb9 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -245,7 +245,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
 	bool install_young_filter = true;
 	struct damos_filter *filter;
@@ -267,10 +268,12 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 	}
 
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
 
@@ -288,7 +291,9 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	if (install_young_filter)
-- 
2.47.3
