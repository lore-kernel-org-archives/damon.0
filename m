Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761490;
	b=TWf+ZKBeRb4v2ab65qeHOcGy6FvTrR7AH+lPh+3HNdUhb2OscVIzai1ZOjd4FwOnlyZn
	 mGTjfeo6tCKJMNYdyde08GNCWzM7xkBsxkBQJfTGcdLhiCUcmmximSmyXKGs9A5+6Ar9J
	 bQQ9y4prA69gy0/WEKVv6ixBo0/wXL1Ihk5/GPIkeCtAHPODTJN6VxslkAWIrtDkL3E/0
	 tKjGW3KjtdCQFc5QThRDKz1EVjdarDjljqUEEOWabcv8IEBFx1JZzTlcAhuDtrczZsfJA
	 fClAf/1/Uiw1iXz3Ie5Z/D3EhEiQBXIOA96y79Y2kSVy1qqPL4fb512w5EFqvhfFWjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761490;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YPbol5Djy38fr/YvBWZs2nB0+9dYe6G958JQT/lBmU=;
	b=pYNBytGoqg7xa8sprzs3KX2ianasEks6gA9Y9imlz4hMl0F4xTHgFEaWPwDXLFoRUaGg
	 36/MgX+yHuLLtsDzX2jbbXy+te3MqYvM8N6eovK9uTQsxWIZb0nb/6jZfibwy8UsFIVMU
	 n/dIjkruwXx3QNPqhwT1vHzWWJ/DVAMH5S1rCr8bwf+zJMS2XIjptmXn4ykyrPCLgEHpR
	 uidRbd/yfn5QW8LD6r5oty6hk4+jQjtcfp7g02HA/E5y0tw+Ls5RsKKLXcWZ4hGsQ6MlL
	 58yC7ebD9oDXNABiowqv/x2WpwcujajWjXXCwMiqddkCnj7O44nqgdPIvPmXPAyGUhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bA+A7KXE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2E5606A6B5
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 20:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bA+A7KXE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761490;
	b=OgHi55Gs1rHkyMPgn+tDgMiNiX3eD1usvwzUbX0x0vv62gsZgxuf0SPUKWfEj5055j61
	 AOa0Mim1FHWCVEX29v7Q2G3RstvOk3V66OVlu+3CTuJdvPNq3lMnnhNqmypHXn1LmuzPY
	 zW041oSVhBgVaSQEQxtyOpjFc6SZWhB8vPPJCCAoHDHRGM8bTvRgkvIgy/taEY2ERYh0E
	 xhYmVKxIiHAOppMLcZkVyOpCEyX68xBcfeu19qmzAOZc6YyE0AFdUTf2iz7EaFZlzeqBp
	 W+ONcvjBhNoicW0CeOFyPfeyePWdXhMQ2WE3QHuKZX4QqaPROL/1iS4FINX5GxQyf9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761490;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YPbol5Djy38fr/YvBWZs2nB0+9dYe6G958JQT/lBmU=;
	b=vhF+ljQnoQMOY4Y27yvfkBAq2DDtb9bOp++a0oEi9NjA61MVI3vJSHZ0dySJCqfBskWk
	 0yrAyfyADTBAhtY5TXV/RhRIo6LHtpSvV7x3FktUOWhz4S3PWpZntPHcoK0nMAoyzNbjl
	 KwnlMtk4h+HPHkZbyChQTkPeVksbF52e1jBN/dhN5L7utvh0ECppes2ff7b4nrcKvfKhM
	 2xPNWroer9o0LGTSNS7MiUKtHU6an1/Tlp6qe1eQV+onMr8BiADK2EOJbplKmT8m+kp5i
	 noI7rgS5kXvj3p3Bvb4UHBU11vem/dE1Q1/70ZCrFi7iOXxDyzgqNrvfFTp6/JNbGSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAE1C1F00A1F;
	Tue,  8 Dec 2026 20:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761490;
	bh=5YPbol5Djy38fr/YvBWZs2nB0+9dYe6G958JQT/lBmU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bA+A7KXEgUwGmKxiXoOGqcNLQADAcCK9JqVp8BGZxhnSZhR7qCKwfM9I6IMVM8MQR
	 Vuzo75DDaQhaKLDzKQBbkORH7h1WRLfR5gL0YD1ApC7ZMISfqdkXHet4fxy0jzKb67
	 A0gfJ3sSHdPwaM5OQp01MBS4zzM1YqSY6fU1CGdMEC3eDUlv/n1Y+CQQ1v28WTntrY
	 P9g9xK062eXYW7HdTbjyh/IlN8Ixvru8WqLa9/95mcFk9aBOZDc9CvXfjm5+XSIgga
	 Re4tuieIXhyexaoBxL9T0l2SSRoz2qn+bhjHc+cwi25o3EwTX/EQEqYbF+r7vxC5TY
	 J4+YFSZtlFGWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E92951577;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:42 +0800
Subject: [PATCH v9 12/19] mm/damon: convert to LRU refs based operations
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
Message-Id: <20261209-mglru-fg-v9-12-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
In-Reply-To: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=1249;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=JCVKYHgYCgfJ0ZBrHWk1aUWpcVlYTfDqdfVNPXPgeik=;
 b=0ZNXxWCN9qtbMg9V1lELZFHPO3/U5sxOokKclPimYfcbpMZ4iDMjtm+JvQ+SrQyKKDNiL1H2X
 WVpg3bduVbuDP5wSOiojU1GkQSazcowOiyhS1n6Vpw3fACt17TsDHxk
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
index 550170c21d43..d392c83fb5ac 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -293,8 +293,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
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


