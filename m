Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156363;
	b=L5pnW3ht6zejsxPWAdZE/AhNShuLl+X84nR1EXrxq9Na1AdOjg2COKR7M95L9j9HjhCi
	 dmJDrzSTEVbn4AfQ0Dz7UEp2pHByJnwsIcEm+NKxWLEEiqu67VFpM2rGd5yHD101xazZh
	 ni0zjcRwTNhHxGqf722s+ct/z4+7gi0ljKy2HcTUx+/JGNcPxIZnYxBfLSPDOX/Oxoqmg
	 j51ABGRFFvUKN6QCrslOAtpReGKMKFTrBIv63hDznRtu/Zgz9mXQ6NvQPaGdasXS2w9on
	 FlzxV4oMOifPnjm2eohWk/y3TtFVBSAjii9wqcjEl59pXzkJ6gPwcEYGPjHXQEiItWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156363;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=slbhZrmkgOgx0K1L0qHDbww6arhGTbhecxDQGiWURj8=;
	b=hgKdoc0rIK/7kZnHmU2QzGx3n+c7pM7BqpLQdkNxIt2xJqjp16SlF3ajth/YCZOZVkEb
	 m0WSlZL0eFlWm6Ms2uA/rnlwb0OeyBqGznWWu/5zPwznhnwVtMz4gqXDg+feCydbfX1lT
	 icoY2WzpsEJebtl9X313vDzf3QMU78xATO8QvBa+J4IhYg0v108qWhYvH7YALNrGoEMjx
	 RwEfX1FUxRO1J9SNbhnWQDFQ8UbA5UFL9iF6sgG51uViOUywFOfPv/GgLFsyFmq91sRbA
	 tHfRuBXL/2SoTlrv4Ju8pvPxUPSrbM/TX6dYPTPpRmjdz8/nICk4iIdBy9DKoiJIAYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuFJG55U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AE3606A332
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 20:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuFJG55U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156363;
	b=3PVbr3QIXyg2JqARsE0ztpmHsKKGfcnucoY+rxi7u/Ebw1G4sGWA5YT+NcE9U2hxNvu0
	 T+UWwNrAHS/X4Cuy96QITaxsjRwSV9cKLQOVY+SHdnTQ9aZoFzU1t/1u9V8CvTc3Js72W
	 xiciQQf0l6ts0URDUYNpKjF+Efix+q+weeXXNro196bO972M1eNk57nX5BaQb3IB30C4S
	 b8g4mov19c1++YxPGkzfADtyOnCspEiGWtuc9hfz2oS6ELLqORrOSYiQoXYb4kpgX7S3Y
	 cWdVHzYVKAXUbTsWGHpaevlpUDpoYeJCpVGRXnWlAec+411RIvXcdVVWCBSCwl+8xnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156363;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=slbhZrmkgOgx0K1L0qHDbww6arhGTbhecxDQGiWURj8=;
	b=PaZRmiNnx2o5s45BsKGAIDC02a4CrNJgyLJNzjh8PXNyo4ykQMAZh/ZKcxsvyKYmzg23
	 PVvecFfxMjyj5nt5O+2oZSpMzBqV1KlItSKSNuMFFihIG//0X1MAUghRCAb393LewgZSn
	 YoJS1S2ASWvwUmNi32gLNZpcaBRFZOgE8RBqmgoFfnmzGTmYWmBjC7Fr3ATRB6IqMiBmT
	 suVA2ngykZXhcv616z6KKnMTMniNrxEsHorXBesRl19rW//ELQ6hG3hAz1v3cc/7ULAXz
	 nCI9wMWF2kWDXDtgJ+ZuXR3lxH6ErL2YK6DV6ZLoWlwUZcK8jXm6v3W9g3WtAjY77Gg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D3D71F0089A;
	Tue,  1 Dec 2026 20:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156363;
	bh=slbhZrmkgOgx0K1L0qHDbww6arhGTbhecxDQGiWURj8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kuFJG55UvyaYk8zG55muG6uJVvgaJzXscf+Quu/UkiWLLd49C/a/bIAgZX2PS1Z1b
	 p35FfCzfN9+a8qEPpJZ2n9qTwFZsTV+qBFhcjo8agaslQzu2N+smoVhEPsVTqHKYsg
	 RibJf+QpIGjVy9K1+sMjiCC0yZSTP1qo44mb1qMrgE2fN11oG6dTfUm5GL/j0UkHtW
	 +wFvLBWhfp0Y0k6nRsvtZUSq7MUuzrGPR5FB6tcQ9OErojBsY+ulLw8U6bRq4yV4RO
	 lU1w1s7awaLUKQWaP8Xt79mvXp26aHErTNnm3cThJiKgd+cyzceuiuQYZ04CjKHSwY
	 ZXGbUGz/8JoQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C4DB4F080;
	Tue,  1 Dec 2026 20:19:20 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:42 +0800
Subject: [PATCH v7 02/19] mm/memcontrol: allow update of LRU statistic
 without holding LRU lock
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
Message-Id: <20261202-mglru-fg-v7-2-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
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
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=2011;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=qXFuHmDwQBOnKqZ0W0daLMxgdZg0bnsFTnVtBNCG9B4=;
 b=FE9DKqKRDprrSlp7dw3mG5Vk8i0uffWtX/MGk/JssxRgqJ6f3hIFsSm5fqyM4d9ib9k39vkFE
 0lEpl6cdPE2DSE8p6OGvQm+tXGmjEMuaVtA9+t7+xAfHE3W0MLxvQi0
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

To enable moving file pages in folio_mark_accessed directly and lazily
for MGLRU, allow updating the LRU statistic atomically without holding a
lock. It may cause temporary counter underflow, which should be fine as
the counter is eventually consistent and only serves as an estimate.

Use a standalone helper and leaves __update_lru_size() with its lockdep
assertion to the lock holders, which may batch the updates [1].

Link: https://lore.kernel.org/20261029204157.117879-1-joannelkoong@gmail.com [1]
Link: https://lore.kernel.org/linux-mm/387237c3-c2f8-4782-9ba6-481f459cf7f2@linux.dev/
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index c6aa1d4b69fa..b68b971d5a25 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -55,6 +55,23 @@ static __always_inline void __update_lru_size(struct lruvec *lruvec,
 				NR_ZONE_LRU_BASE + lru, nr_pages);
 }
 
+/*
+ * __update_lru_size() for callers that don't hold lru_lock, so can't rely
+ * on it disabling IRQs.
+ */
+static __always_inline void __update_lru_size_lockless(struct lruvec *lruvec,
+				enum lru_list lru, enum zone_type zid,
+				long nr_pages)
+{
+	struct pglist_data *pgdat = lruvec_pgdat(lruvec);
+
+	WARN_ON_ONCE(nr_pages != (int)nr_pages);
+
+	mod_lruvec_state(lruvec, NR_LRU_BASE + lru, nr_pages);
+	mod_zone_page_state(&pgdat->node_zones[zid],
+			    NR_ZONE_LRU_BASE + lru, nr_pages);
+}
+
 static __always_inline void update_lru_size(struct lruvec *lruvec,
 				enum lru_list lru, enum zone_type zid,
 				long nr_pages)

-- 
2.56.1


