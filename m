Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156368;
	b=dcFB2rJUA3uo5t3q3MB4uvsIXFRZzKxajc4U2s7ILU8kHAlxOtKmMhQhMIgrnh9wiMXy
	 ymyzdXwR1fqJD7YSZMxtwi3Zar6i6dp2eNP5LBNdT7ILL1XqxNW0xNNE3f/bzcAMBmPCR
	 CBEheN0kng8F/xD41Qcf3jZWNuqZvmRxWiDSgJdyJOMipfiTogrqWRRcnVaqRcuB0MvLl
	 rovH2QfUXu+KiifdfxK0Utx1VHjkA6zRxiLdU/J+ZWkNlOOu6ESKRmtvuvPGRsgDKPbbN
	 s8QBRuAWk5UA0fg/tKr3+upmBbKkI5nh+QSQ4kZJC15HVhiJOTgF9SzjU/ITxi5inuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156368;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jeebVRET0O0FLH6JGqbJbAzSqT6Wovyh3Lt2IUwZUro=;
	b=KpBEMXTLmEV3aTgmPCogNa6aL0ii1W8RNfFKQebkLT9SB2h4Gbn0kaoSXF0qPVv3LoAS
	 OUYap21hpVYmvp/91tK5N0yQopDq8Npj4N5/gapBvMyh224Qkf13jHtGUd7FC8IgmeenV
	 nBBQXvYM35k/dXzXvuvW6+GlmG6lCAAwiqgcQPxCq97Ig4ykwMDSXoCn48xeqh6o04p1F
	 0j5mwvLhzbUY3KqSkvC2VEgy9cG27gaPMiqRxLeyWGVFDilymj8Yxnq6kUoNw3DvUJwKf
	 TlqMWUMMDNKpcSvZcKNH7Fn9iR3LAYKDw2YaSzlc7yKMfsxOvxeWQ81tCKG+p8CLg0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clRiSJB6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC78A606A320
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 20:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clRiSJB6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156368;
	b=YraR+k/ESJ8YSrI7D4f2gz0m24rNd0Qjz1qoouLWzkMzKtc0NpJgEgye9LEhG/y9aORB
	 pnHrfSedqE2kqZeLntf8apQBZbv7I/QjV8uwuU2b9KrSa7D53b/FS4iDw2iYkKaBqZrtg
	 uyJRKiXGDfsIl4tjhUjy9ORY+94sF796HlcJwH1KnMRVwmmNDRkkInNz3oDT5Efj6ih7p
	 LuPCQFIdOOj9uWbufGlJM68ihn3A7YZwcNbux8UkTIzu6WBfiAax74AJ9NvIcL/DVvEfs
	 3DURBq4GmrIRwJCuBs0dpO5X0fraSjq67GmjNL3W/66Ii5WKEGfKkeNmH97LYIwMitA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156368;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jeebVRET0O0FLH6JGqbJbAzSqT6Wovyh3Lt2IUwZUro=;
	b=UIWvbWI+wtTRNGhh+0CsMZ6cYIro42lZxlZhRQzFg7vh7DeUGnxD0/U1Os0+uzMImIdq
	 YK44y66vjOY4YSszmIjPf1/LRXKNQblKvJouZTZTR7YaQx9L7D/8kC0vznY0Rx4JCLZqn
	 vseYFol1drKbQyeB1nzxzFGJzgGN1FNkTVLiyryflktQmT5KOhXo7m1eRF1PMNf1Fz0c9
	 1LwxG3zsw0Zjy+oXw4QY/vaNiqdDahpqKB0YSS5L4ITBDgQbGa43kS06kmFrEJlA8MtVk
	 lSf9ts/WNF6AQNV6FoxqLskladzMs/oXtjZonWnoUqmQ9ZeI8PvLt22mc7g48yeBuPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 31AEA1F0089C;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156368;
	bh=jeebVRET0O0FLH6JGqbJbAzSqT6Wovyh3Lt2IUwZUro=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=clRiSJB6hOwwNBI2PIJDxFQD8Ajwv+Fj3qUBb7pIQ+R3u2sXSAuZ08vDes8gC9inX
	 V+XB7JH20yjq1FMmOXxqfSTWFopoo2+4IK/IvO0D40PQOj2d/QJpWq1kAwRrHIWS3Z
	 Lqdlx+uMx87ObnWMugZUdaERLwuAyPcmt79gq2zOAadONxkspBeKa43AOW5L6Hd//H
	 qEYqgy6DQ2g8EB84kmmCXBpW0MiVUhO+SR4C4TUa8AS4yZ/NfTEwLWOjGQ1cPIyyzg
	 5SzzxYpBoBKhM93T3cvBdYaOlTX2Yk1I1lZTAqbmuL0L0YevrUdqR0nGsHaLCw5nk1
	 iNHuVb2Ckw6LA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B0E1A4F093;
	Tue,  1 Dec 2026 20:19:20 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:43 +0800
Subject: [PATCH v7 03/19] mm/memcontrol: avoid potential counter leak when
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
Message-Id: <20261202-mglru-fg-v7-3-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=3543;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=G0bK8ug7U/JGEa2xseQNj2yVt3scOWshKYz+9M7+eHI=;
 b=fkfV3yPB9DVZ2RQbDD6a7NFFIUorYaqrb0EM/ZBknDC8zFOSr8v7Ixqu+t0PfPOVGBD5x3bKu
 fTVwfjBBlvvBbfjNGtbVFfIFeo1PmKc2g596hN9YSYX9+LmpG5gpHZj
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
index df02308bb80a..b27759d4999c 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -562,11 +562,10 @@ unsigned long lruvec_page_state_monotonic(const struct lruvec *lruvec,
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
@@ -577,7 +576,14 @@ unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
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
@@ -595,7 +601,8 @@ void reparent_memcg_lruvec_state_local(struct mem_cgroup *memcg,
 
 	for_each_node(nid) {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-		unsigned long value = lruvec_page_state_local(lruvec, idx);
+		/* Reparent the raw value: the clamp drops the child's debit. */
+		long value = __lruvec_page_state_local(lruvec, idx);
 
 		__mod_memcg_lruvec_state(memcg, nid, idx, -value);
 		__mod_memcg_lruvec_state(parent, nid, idx, value);

-- 
2.56.1


