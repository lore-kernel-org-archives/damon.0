Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317394;
	b=RoHgB3H6cChJOvuEo09LUhWQhfw4E9BiafKuxPggq6OMvLeAKB0YQXup/6ezZZPm63RZ
	 HOEtyOrsicCpgb+6mXnuyRlsu/grsq+DBcwMxy03tDrJ4lLKDGquiVlii+f25/6OIyLL5
	 aQ7Zv1/2/oF0hOIOM2/6QLJt7dIGyT0qfrRfwsLpOTzj19MGCZFK4nYPxGH3N2AeD6d4r
	 qLMfrg+DUqdMhTyPN5NgxbX1vsC36a6KqSg25lPgP9GmO1CSnmVUOuMR4gVWROxCbOdjI
	 XlG6MVILq/gf0YL0z9w/rcAHgc5S8AjDBHDxzAYlFR0oZuH+Be2oQF+C/5OcE5OYL/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317394;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	b=PYF96gyn+hB5LUSKggYq4Ovbo7+bxFOr2rbSBYMjLcmED0Hns4ikExPtcBN3OJwghsoa
	 unRooN3Zg5rArGTbNLP3kOv+V6DZaFwIgwQW9gftdp87mLFSOibaaeBk0Gtchx/F204Hc
	 cxRDPqQYP+B33RY6eInyFBCXRIYcpkHLbFieqzsW2mCHY7VdftyBqcAAg+hK1T4KcDknK
	 4llXE7c5BMT33XzpCAHxI9YAg+lAxnLdMGpKTOz7wHeRxRF8/Vp7XUb50e2rdnL4z7Cw1
	 wJFYG7nlz4B7iTy/gBwiK0CAA6/Z+IldHELjoGwh8h3JuyhaOgJw8R539ZCbdhz6kCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFWzkoRC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B15606A686
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 17:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFWzkoRC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317394;
	b=L1uqZx/4zyevhcwtnWH145SWAVdYA2vy9x3r8gGEacBBrv9tSfdLsdlz3t7dYnLomF2F
	 2UMVDLuX1z5YRwymEBYTyb4l8UCWYYsalzF6XNSbF1wJkFXjwoNjZhQ3+4m0Yy3lM6202
	 GQebgmFvZQnPBKenglyU7ZjIxiV4ty8k24JbOxdOpqv3anP9S9qndg+6gkoorrJa0ts3c
	 JRXJ3zXzqK6w3N+2bZpr9geRpjJTveex7myScaOBezT5M9YJnH4453dQ0y8xKiVBu+6jR
	 yNe5ErsP7YxYnq+eN5i5Smjd4W8nqDSjhE4twYSjQ2Wx9D8qcPMcLHxBh5IPgR2muDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317394;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	b=NS1ahREltEI84NnClSGwA4MSmvm3tplBjevxL9pn0wuHitBdkJbMDuaKzxvyvCGwPHOt
	 jYc6CnZ9VGLnqWLjRsgAaw9Yipl1ToNXA2FL+GttggfQ/XzWbk/vCI3EQVaOHaDHnMWLc
	 6UkngvgnwcftMHG9ByGQ8VaStETwa+MDirNVntanYYm+qM/aODk7+lvAJ0kTRJs5DRQBy
	 BzNIBK+rG0hBEJeNu6CnFBLk327YUjxg1PcGWX3ETJRARttmLWLA2H1SRb3U3WZksPsh6
	 9zGpWJ2W2Ew+doihSZcdPT/vzvSP2EdRXCt8nOtuc05YS6mCZP8CfWpj6xOBwQAVJPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A44021F00896;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317394;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mFWzkoRC5pdf6i3qhUrrsfdyGK8qGKLjmwHaR937n/FGrmYHhlNo7ADMERCRB8Wwm
	 6PVF9enH/92BDl7fzln19tlG2bzgdQX+l/ZWB7mhRcoU4OAP8Y/LNGF0hSD26KU7+D
	 iN/+E0la2P8yXjGW3Z6NFpHND1PGv9vBr2gD53xO/x6kC+bJzlhEMMF1bQWGFitSHg
	 zz1bBZ4VDTr6YC4lZgW9mjqWdu12e+oDCG9BjyuNTwJESRgK5hF5lQeIrYgxChirgp
	 v2SJtErHHrx4oD092lo11NXtwNEqz/a699sctceH+VzYG8U0wCukdVPM+aQ0cCMDjl
	 E4yfYdw2vKKFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DA3F4FA09;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:32 +0800
Subject: [PATCH v8 01/19] mm/memcontrol: allow update of LRU statistic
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
Message-Id: <20261204-mglru-fg-v8-1-64f81c876c15@tencent.com>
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
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317365; l=2011;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=QynBJfdaa/sFwF+BQ1CMao8O32YlJ/FMth5MT4ifFyE=;
 b=J+Y200yGyz36vcPqLhWyYYQJMqGQs4Zp6mhK0ZecEJ7Rkl+plDRRK8UV/XKimne9GJMmWJAGu
 WgP1/qQKJr2DYRvk6kRH1trMX1xu6IoOuHiN3wKDdAy75DngsVv8twC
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


