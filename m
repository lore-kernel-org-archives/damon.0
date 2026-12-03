Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317404;
	b=U0eaytKCT9wwAqo8qJ51sLhtuQIST0TJlN91WjVrAgGiOiKX1RWHzdR6ludi47N7wbCX
	 jhJcJYzhAKJI/AZ/4ZxuoLCXgXtcIGePS9y3Gb+RSYxXr8jhJokVyxTVdNIlR0MxkuLc5
	 CUJvQW3hkvYZg136wEoYHeaQRDHHAr6iMfbcVi9/dG6vaEZSVMoKQUUq3v1ZIEY2nUv1L
	 WceyeEAYBCH6x5lfqC2QnAkak+0k4z9t7xnJTwy9WEoyaT6zinQd6P13Z56Jc4bSwGo83
	 V1vHPYJNQTU0KyhSVkN/mrhANp/KxdNOYzeyeDzPCD4cdVEPaxdMTDgL0McoUayPBkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317404;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y3vGMmUwf053p6qZKtayeiM+wFZid4/XR5K6pOR7G2M=;
	b=kPT9tIAmLi6h9Cts8tZ+xq46lKKq2L6++4i9SMbMylNU/Gfw8uCHY7rroa6pLREHHSKr
	 oWcmW5vU+5MWnhuB8bwyBJ3vHpIezLv0j4W7pnXDnO9+XfrlbgL3PfONk1eH3qISwV3yr
	 142AY5lCfkq5Xpm0P1xsI2reGKwuKZie3H5z7Nl4zK0/JMsW5RDZ8WeOBkInkhHGtnwIU
	 m2xBOA1Qc7RGbKb0OkituuIofRTj0ONNR6EITvTz3q7EBw+/2UpzszYnxvv1fi/Bk8sWg
	 ycGrHCL3kdrpOL3Xa6ppnKh9T4KpjgNDF6i/Ogh38Sbkdh2/hz9T4NR5hegFipgmj/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMu2daxY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DB8606A338
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 17:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMu2daxY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317404;
	b=GP9IFw/xPIzQZkv0juOc2/abq94uayvYV8sbAosi+EydELG2ExONjoY6Rla/yNS1bWmn
	 bpVZWiF4uYNqQS1SULVy37B2Y7b4FI2vuC4o+L2JBdX4AiY1yvLhBnG5xrlGBRdN/6mtL
	 haeDgHUyhua6SLnz4IS+TRQfCgS2sYDfA5lsgdq+8A1nnwrl+zcNVoJR7H+fkZXsMJQJM
	 PVwebb1qRx3GH0B4hRLfY9Qsj2hbPv6jcoMS8aQwUaC8aQhTVINwncoKXSftw+QB/2FeI
	 sTjZ4nJBjyjCQT3tgPiV6Z4lCpZM6yW3QCmGuaaJ8G7HBpJRgZNUM8UcVv1GyXkkkmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317404;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y3vGMmUwf053p6qZKtayeiM+wFZid4/XR5K6pOR7G2M=;
	b=QuHmx2fXytDifeYb5f045mlY3gh1RfZHcoSBW35Q++UPdI/EEy3l6LCWhO28CYuXa7cu
	 2XhcZQnlYjwnU14IVsJzbeWxU62Bn9NC6cHImfwd2OI04xJIKXEDR4c1FFHCujxwAc/d9
	 cRCIUXj2PODmt018KoMbgheWdQ0e0whI22q/gce9hAqJ2wKbJ3Ze2gSpbIFVZqiqmzE3N
	 mQ+HEN8sL/lpLv/IvNmZilzJmnbFz4Q/+e6aFjofSSnWsUSIk18h4XP+HvV/RoKnX7EUK
	 BO39R8kO9BR2Y3BnkWF+2+/Gi3BI8Mj/QyzYeJa6/u2HgtlMnyz8xCfADN5dyRZgDUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF24C1F0092C;
	Thu,  3 Dec 2026 17:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317404;
	bh=y3vGMmUwf053p6qZKtayeiM+wFZid4/XR5K6pOR7G2M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UMu2daxYlGNHYtWA8lY0gIm6QtUOrAyC3y6kZdzx5/qi+U/AFAhQKOOSRgtjHcxrO
	 Cp9CxPNRd78PR3oxDv1XZZeF5ciru1ztrVMclgrrpRjKSrR4av5OBxGRocI2zIq8ot
	 WHFZ1sxpVCIToeIY9ANX4vtBCb5N8TXRsOEWY9CmNLSJ3goezARYM716W5F4TmGvtB
	 WszUsafipDuf0qJvc3yyz0JLDx+LuL95UWUrdGzxZgRb2cdrJjG6Q6a1m6WAcrnxB8
	 xEbq1fxqMKKoPLde07dbX0tNorXxf8GpgxLp6dPBh9NFMnzoiL73m3eaYTg75rarRw
	 VBAN+gUfSvSUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15DAF4FA67;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:43 +0800
Subject: [PATCH v8 12/19] mm/damon: convert to LRU refs based operations
 for MGLRU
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
Message-Id: <20261204-mglru-fg-v8-12-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=1249;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ODJlx3vsP8ey0v9cSX99V9xQMozqErB4W2w9lOG+HiA=;
 b=KAzS6oBD4QzGM5w9meIm0m0odPAqwDY8qfuOevDFfDEa037d+BZN3H2UMqlgSCVmOKF5h5EcE
 WbT3TwQ/RPjAja1xk9Upimf7GUS9GmU3iBxCBSbfBzjTmj2bud+xSSL
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
corrupts the folio's refs count. That flag is now
bit 0 of the count (LRU_REFS_FLAGS).

Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
also clears PG_young.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/damon/paddr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index b9d83e64a588..4104b8eb76f6 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -290,8 +290,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
-		folio_clear_referenced(folio);
-		folio_test_clear_young(folio);
+		/* The region is cold, better drop the hotness info. */
+		folio_clear_lru_refs(folio);
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
 		if (folio_test_unevictable(folio))

-- 
2.56.1


