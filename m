Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317387;
	b=Nv+uOGP4oU1HsepUPpvfQiDlmof1ynBWs4Z6b4VaVE3YxT5dyZHqmS/dBzJq02myNvrH
	 /S2TD/v9m3CbXHnwDkrRGd5U8r+isJDD1Q8l1mvoPAtyDjLRszw8/tq1CqIXGpwuEkMos
	 5IwnoQex5rTRiI3NNV/FVA844YneZV2a90BQ/fRVV0WC5lZXAs+LuYxNijMRAih/Yx3qU
	 wFEq3yl2KFkF/LZfTmVy8cRW6ZHOF63PQU2y0AJj/pOiE+/Q8C17uUfZ9mDzgGxwuW072
	 56wkYwbHCZyUmdHE9swLOyEflLfULvT7lflnZkTCQJ3WBhniEV6dypbwRkyfV4cE2wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317387;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YH+J/jb0lm8KmIhhkTBWLKhsgYVw6dPO+2dfk+maxY=;
	b=rBhyghmbYW1fKbcVclhKit5bXeDtfKAUlfe13fSbhRqPUr5MrXF6AaD7Lxgtj6rmPR8+
	 Wu9KOSxAtfGnKj3mZpCs+fc1HMBtdurLQfiQBSxG9LCqH2uF+UwbuSeT29TST8AXAPqx3
	 03Jq9pdGfqBbVG0CyRExkvt1hp2ytCBOir3VzcMYTehuMKQUxIqwD8BKpr5rEmPV16y3h
	 C+bQHT7ZUjkLVn5zaL9C5KfG8v2EtXTQgRLF3A0eqHoIeDhbafw3l430mEe/qHDjwh12P
	 g7kPTqQacbPpuZNsHniES32OKSKuS4nK1pBqT3phCpGneM9ql9KKXCz/Vz06C+lKT8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5rNki+I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B3D606A330
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 17:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5rNki+I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317386;
	b=V20lqEUafCx+6Cunw4zT3Lil6JZUDTjCfnabGK+t467k6R2FJurGRxrGV24gZ9gkmAaA
	 /U4qIzNWAOe4MkEpqE3kd4Z89u0MLw2+GFakRdCVOtwtGz1QZcZSWVdihbLDzOPcK9Odh
	 bP1yGCrbAKVGiHOZtnbuFZ+zMR5/IQ9DaABubeRNHRSfyPB6iWGoxa400OVVnzPHdf9y2
	 cE7JZaPEqZD6oIK9MbUPFy4EK9Kc07jSCrqkYtXjQt0ugpcL7J2Fgbncj2yFWqrVVZ7hO
	 3bCuQ1r/xB0oUdRgyWRYuc7ZKqyb1aq4/UtQQ6bxQnFkdxeW6gadTRB5IygjxWOptqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317386;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YH+J/jb0lm8KmIhhkTBWLKhsgYVw6dPO+2dfk+maxY=;
	b=NQlyIm02eKirvn18TRUi3geJw4fL/w90qSq+BUBkiWDUHZTkMkMPL5abVNkVlWsLXole
	 s2L4/YUz9/vVoyP+asWNDZTLF6A3e8LQO+BqsHQ5K1G6TUihHF/u6OgOm303SrMsZOP2s
	 ESuWFmQ5Weq77pGrWX3+SJDOWYyMWSmcBJ6TXwbknlb+lb8PbKLQy4Uf0fFg1u+zMRoCr
	 +YLCRdRklQ0U7Jd1Ig6m6Ce1/gIMyYKMQ5uL83l4XGBWMvuRFIPWjhXHZ0zw0knY0OKKo
	 ElAEk+RvDu/7nCzAqDuU5DkQQTzPZ1HIbaeMygIsz5yPGPb7t31MkCEzHMk6e6aP3Jw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE8991F0089A;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317386;
	bh=5YH+J/jb0lm8KmIhhkTBWLKhsgYVw6dPO+2dfk+maxY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a5rNki+IX+lcJ6S4soD8fYPpruNCfwi7o++90OLZi5hz2bzNEz7sZyUQc55LzDExs
	 RxShPNJpPJeWCII33tbBhqddThu04M2FoaRIlqH9Lb/b/PjDVvlVboWPiB8a+IEUHN
	 yiVfj+7pOiI0hE5OMra1/6bSBcW0y23jqgrz7ljyfH/myJNJbdILz8c1TeZQbL2l4y
	 a4icEw/XAJwRdS3GqeH1rAgyXhoo1Fx27rv0YBDdIlNXk2iwkAhDXMywOEN9yQEvRx
	 Z079nJC2diVZbwyWp1Smni/SgVQ6QErpwwXt0e6F0N0Cz0KHuYjdIUbU4G9IpSELdq
	 zESAd7qPCbJ4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5AC3D4FA3F;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:33 +0800
Subject: [PATCH v8 02/19] mm/memcontrol: avoid potential counter leak when
 reparenting local stats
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
Message-Id: <20261204-mglru-fg-v8-2-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317365; l=3543;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=HhIgm7kbmg392KUqchNv7aRfD7tIM1GUt4SiBxG7mHY=;
 b=M6d63W/ch4Ptps0Y+TVuc6XwvZbUxCH9WqV8DsKAnuFq+M3zTs/YYNrvUkXqBHuPte8EYV1Jp
 yIk5nI9qwznBVhfURTl+sXit5QKgyZzmSk4dJd3PG2gOKbRg3gmqBLp
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

lruvec_page_state_local() clamps negative values to zero on SMP.  That
is right for readers reporting page counts, but can be wrong for
reparenting once MGLRU updates the counters without the lruvec lock.

Reparenting runs after the forced stats flush, so a negative is a real
balance that has to move to the parent, not be discarded. We will
introduce lockless MGLRU promotion which may cause following problem:

 1. A refs CAS on a folio on the child's lruvec moves it from
    inactive to active, and its active/inactive counter update follows
    as a separate step.

 2. A concurrent isolation of the folio reads the folio as active,
    debits the child's NR_ACTIVE_* by delta before CSS_DYING is visible
    to it.

 3. The child is killed, and the two __update_lru_size() calls from
    step 1 land on the parent: NR_INACTIVE_* -delta, then NR_ACTIVE_*
    +delta.

The child is left with NR_ACTIVE_* -delta while the parent holds the
matching +delta, and reparenting the child's raw value is what cancels
the parent's credit.  However, if the child happens to hold few enough
folios for that counter to be negative, lruvec_page_state_local() clamps
the child's negative to zero, which drops the debit instead, so the
parent keeps NR_ACTIVE_* overcounted by delta, and its active + inactive
total overcounted as well, permanently: the child's local counters are
gone once reparenting is done.

So use a raw signed helper and reparent with that.  Ordinary readers
still keep the clamp.

Reported-by: Kunwu Chan <kunwu.chan@gmail.com>
Closes: https://lore.kernel.org/linux-mm/CAN_Opa-+nb0vxQ+HsENCG2fEEMZoxG9Sy_DBC4CLkWjNLzDWKw@mail.gmail.com/
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/memcontrol.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 475201bf762e..b75a61ddeded 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -569,11 +569,10 @@ unsigned long lruvec_page_state_monotonic(const struct lruvec *lruvec,
 	return (unsigned long)READ_ONCE(pn->lruvec_stats->state[i]);
 }
 
-unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
+static long __lruvec_page_state_local(const struct lruvec *lruvec,
 				      enum node_stat_item idx)
 {
 	const struct mem_cgroup_per_node *pn;
-	long x;
 	int i;
 
 	if (mem_cgroup_disabled())
@@ -584,7 +583,14 @@ unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
 		return 0;
 
 	pn = container_of_const(lruvec, struct mem_cgroup_per_node, lruvec);
-	x = READ_ONCE(pn->lruvec_stats->state_local[i]);
+	return READ_ONCE(pn->lruvec_stats->state_local[i]);
+}
+
+unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
+				      enum node_stat_item idx)
+{
+	long x = __lruvec_page_state_local(lruvec, idx);
+
 #ifdef CONFIG_SMP
 	if (x < 0)
 		x = 0;
@@ -602,7 +608,8 @@ void reparent_memcg_lruvec_state_local(struct mem_cgroup *memcg,
 
 	for_each_node(nid) {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-		unsigned long value = lruvec_page_state_local(lruvec, idx);
+		/* Reparent the raw value: the clamp drops the child's debit. */
+		long value = __lruvec_page_state_local(lruvec, idx);
 
 		__mod_memcg_lruvec_state(memcg, nid, idx, -value);
 		__mod_memcg_lruvec_state(parent, nid, idx, value);

-- 
2.56.1


