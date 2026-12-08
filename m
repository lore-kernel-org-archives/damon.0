Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761480;
	b=it7xgBJvJzXCHBXcL42RVMnWTfAUHMdB9XEd5MUK/sAEW2bPw6SV9uTAYRDhkGthWDFk
	 kXRtxQXJb/P0o9+EyZgGUY2wb4OOgPz3goGobKSDXWB8GXxTLZw6/hOSNQh7hqBmh7Fov
	 YN7I+BeIyBJzkwlh17aH+0VKYoAbYtU0vvziLPRv4KlsvEtMGmmFS6BlxKV1TFLpjalFi
	 +3Q7IVoDX/Mt1bjIr1J142jozdffoEcjjyx++CQYd57E1DCL7KEkI/tvgeLs3v+vWqCov
	 Ry1IfIxW0Kvbs8H9onjw9FYy5syVKt5b3z3bKnCxgQEVdUV8ttohQh3IUCIXxwo0mhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761480;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	b=I44GHCPYpIb7UrwwijXWniBwZHzZjTiKCAMgY32IFm1ou5oL9Pe+kE8fmbSgYNJtguwG
	 JDlLrPSAWcA5G7MI830+208fQiEF5fWAzWykIdrge3tLgauLjjGn1fStBBTHgqpahWF8O
	 JqhAcTNRd7DqgUcm4kOeDPU8NmQIb/dNptiDOLhoTpXytzhU+lhnDnWxfFfBs/TYqa8Nu
	 bhXPPYmiqv2dNvZOtVlU68+R66fshGyyaIqMOd8gK8HcbxPk9y+bJoKH+z+HikCrVkaPO
	 gRWsAD7/ukxu8d8faKB/KB5KrCs+st10FRm5vowQQiRyJZ7k8E5G3FWxbCXbOkMlvOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyXgDDXS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559B3606A336
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyXgDDXS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761480;
	b=yKy36z+9F5irFXsznqqNrezTZycGbSfu+dh18QswJnJHDfftHZEIKIeZnfugn+Pn1lIw
	 +wbOOUvPJ2jVaJXppsPZyafb4dKYFuezptRCkGvhYVJlPiVLy1kUUKFKNh/YYjuQgGCAo
	 jv0wTHCdg7QRkxVGv65wJ5wuaLBag0w5pa92TS4y6it3bNzC5L7XX9EofSNzdL868/J+r
	 IL0gw/3sq4IWNru74x/DFfjKNOEb3/vKwXeXaZbThO+tUxgizGPTRVpj6vYo16MBpx9ZY
	 jlxJj0zIB++lk1zsJLBc6AOlM7nH4rv6XMEXszsG46xK0z161O6EHVsGG+/2WSyeI5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761480;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	b=eO3pj9aD3r2Fdl+s9sUze6OEq7lq/1JxhLUnxNsr7ufLYLNY6YL4cPMYSJzAVcYdKDil
	 mRPwtjaGMS5N5WHLZ8Vyu8zoh1cBXodcd1I/l16l+Txt6vRldoWQ8MC7jSUSM+PkYoEmL
	 8jUr7u98Dr+6Oiv2vtvcp54dmf6wrzMhs/4npbDgA7AqhMaXNVI+dS29qIeWreUKVnuTT
	 CQdLXCxrhzBHt4MuKHwsbIOKoZLeL4UsyrkS2Eepn3fbA7K3f5etCMm4+oD+aBgQpQ7PH
	 +2A/wfIBBkBgQhInXSA+T33P3mR/yMM9CAfntx6LblBZvlZV5fY3cCfRvai81Yk6VAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF8FC1F00A06;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761480;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hyXgDDXS0bYQ196J2EkJkGDGSrr1kXzMo/07PB412OhPeMTWKmiqi8r2JgiukAX3f
	 j2S7KBALIx7//oOr/nwWm/LcbSG6UNMNepszLnXjZ9lwlUErhTFLBDY0Im65/QLDVv
	 IpVyxeHs5umj1tC0wjjcwGfcOa2XC0pFitsQhNYmxeS8RNWXg95YHsaqFDl7j0lU1S
	 muiu0c9vaVIY6uSYc0rYfN/iOK3BWrLt4l5bID173kjJXkZDo/hPMwEOR//yG5cLwT
	 Jr6JyaPiLvkCDeKZ1lW01+IqSHPiQAhQGVbZC5WabsgQO4q+5lyuue/VbZTusZqEU0
	 N4D5wlz+EtN6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C9FC5154F;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:31 +0800
Subject: [PATCH v9 01/19] mm/memcontrol: allow update of LRU statistic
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
Message-Id: <20261209-mglru-fg-v9-1-9a20fce0c70d@tencent.com>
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
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=2011;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=QynBJfdaa/sFwF+BQ1CMao8O32YlJ/FMth5MT4ifFyE=;
 b=eBP8GkWrwqt+qDP/FZHRT/doOPMABDeMbC6HX1PIQcjhCsBamFz7+HuSRegVSZvuFvSXc3bCw
 jVvgwAdIUQHDXYZX7ZTriX0ZIeGYmYlAiDz/UqTT942MCr3fyVRY1Zq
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
index 27c7bba542bc..02a09a2aaf6c 100644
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


