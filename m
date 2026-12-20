Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814036;
	b=LXhNlxtC5lQFViQFhgtw0wmh5PSKwU8cTbG8ctM6p6K9mHkipnNM2s1x9bevbTlOtQX2
	 885gFeXi++xmqVB/nfyzrJ3Cob6BK4yxWucocQPM++KGx/NISBhtHomdQzgi84hhfTCmz
	 flcZZGIerX5s4tEkQue1HaeNLCNrA0v5S6B8/hE87xTwhkRIcDRGXkyiznwyTjmvwF925
	 9JXfYuugGLowWhHXQtlBc62BFTjNtx6YK/zHABPy3dwP8a3DxL5PjDJiP2sYZGknqjBmn
	 29F8VNiBD1XrlQHPkyruDA1W/7n8D1uJpR6dSLtkBA+A+p9BoYk2Lx5B+XGnvCAg6Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=PbYoCkUr5vlXJ4vC/4WABHw7ZWlA78WJqBfz8fltjgE=;
	b=lGsFbfbB/6Kmc2avB+tjXIAi0qwnOr5/bPr1P7vEa1zMO4uHbbqEbgVe4u1SjJkmn+/A
	 jdU+2R9xxdACERBaDJjOtHvmLhPdEYOi8eM/Sk7VXaO19MPZbdeL0TWipSi9ByzEMpr+0
	 3AZuqVGWsF4ljsVV2hnmWd95N6CVwqWZ86Zc5/rg7p+g3OW2yJudLWo1GIzGSFRFa5IGb
	 jt+eIlycF2mu5zxvSqeQ47eJg9XnMux2KSg9zSqHMHY3zx860wk0pcPkcGRntwTfHEvAr
	 BBWKVZ2s0QAtDTjWILcMpZzAdn4m8uT5wLtPYY7oHss2VLXOCP4KIeUydvvBzCtPuTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FQ/eReTG";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB6A606A32F
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 00:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQ/eReTG
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so1140295a91.0
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 16:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797814035; x=1798418835; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PbYoCkUr5vlXJ4vC/4WABHw7ZWlA78WJqBfz8fltjgE=;
        b=FQ/eReTGbYEqr5hRmAJGez55Ngd7zQf/l7ZkIaEM4K1aFmgP/3dmje9npLJN5/1cIL
         V8oiTZiCJ+ZMbYcvIUBV8aZ1KXQmJOUCliPBsUbtFxdgPfaW+XjOwGWaRk0w2zK+p/mq
         27gzUwrsViZKAFrkFb/DGTQjtH05NTQa1AuxdTacES5BUbxiWOcAbc6o4ICKtyzpXECS
         MuF6XDXuuxDSimBVszTwtK/e92Y0aQSIIsrSY6kJoS7pYMxXrJjLB+RZ9baPBTTGQRYq
         Mwcsg8S8OIq4MVYT4mNzaATZfM/j2S4dfrWLv1AhlCdejq8TF7cZsEXY5lIuWWcwL5fa
         7+Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797814035; x=1798418835;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PbYoCkUr5vlXJ4vC/4WABHw7ZWlA78WJqBfz8fltjgE=;
        b=IMlIIMPb9EuSJ/c4FfaEZqPIS/xhCnaln3Jjsv+5I8TiXcv9nillgRjyXHceukrH+s
         smaR67zW5JjAb84a/Tkqg/PXiODSL8XGB+b0Qi1qhIbAc33hK3OV697AAiJJ+i4IKjFs
         NKJHQBY8GgAVeGzGRHGQM3ZHagtAeq8ZFraxOlr66BxsEeFzoghIKTzKKDGMftIamV2T
         CoO9HQk8oC3ROx5oYZht5XPN2jC/JyAr8ygcno5hAPOIr47sGT1UxdtAIHuGJStW9ygg
         ehRYWQ6n8L4SdQtK099ossK9q3kwVVxeDTXR4CcB65bH2QHDj9BE/YYLX3DsyokA7sjJ
         znug==
X-Forwarded-Encrypted: i=1; AL+hErH1dYItBbUpqV6iJMAPwHIosoM8ehw8yZI6ahVy6wwq334EdmhUcsQqtraZZ42GB/9nbFqzTw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHiVTx5YC54I3QbkAWSiH0rZ2BDHaTgwN6CiyZIitOh0K3bPz4A
	fGNYmhcbkrXlnbbaK+pizr0EWnFhjEGXZRy0RXlLsNcVg7kh41iWR0At
X-Gm-Gg: AZFdTZeycAqsJoncsuCzIecvN/KMpu1k/QPgfsAn3K3Sn+MVldRPco+lg1BgFm1srGU
	n3ULjtP5VrIwrpY0ckL08KoyD6TwEH26i5m47UBMnuu/7LtMmIpniLtEiAnEROSCA6foGp328ka
	o6i6lhO34SOtHzXu5HHquFipawuIT8I/pTlIKLSXQo4djlfqVk81+vKm0z8xE0YcmKxn8VEUfBS
	8SmbhmW4YSwHrH1kIUi6Tu/dHOoQtH9WLFvDsOOhB0SCwuX9TGjENbW/gxx14fXPxBkZMhlHrJI
	7oTMtad0WPig+B2QM2DIP6yMs7mKPSalnVz9wdZ3p07BBRcyaBEJjYgD739J0hNemkxtNVsopvX
	6aVl41Oxo699J4GUB1H3QoP/LExG3deaYgJudAFU7uVpc3Xba1JZR0tBju3uy+AKpGYGBG8Yjnn
	ipegt6RsEUt3TF9VA5PEGribVVT+tqcmHTAAjlwCzu4GqZQRkSCTOQk53tBZDqi7dkga7okTrWK
	DRLIl8ikvBeBJRO5pVflItn+jqLSnDj4LtTQPIO4QrOUy+mmLJJf5bvEDw5GXLAuxpCKIcamvNK
	tilgEZy9+BUc5AiDRrYvzdbV0ChlSlWleAAig5+bG2JMvgUSL02rVlrSyLNByM88DjxLKv2QF4i
	f4Rl4RPHY4fWao+HgnLiQnKQpTb+LcoLh+Zm5H63bYPTXaZKAJrkC4hrcZ0OL5Iykw1FX1y6ort
	oFASD9wN3D
X-Received: by 2002:a17:90b:4c4d:b0:3bb:6693:8b6d with SMTP id 98e67ed59e1d1-3bb66938bfdmr2502772a91.61.1797814034753;
        Sun, 20 Dec 2026 16:47:14 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm3897343b3a.0.2026.12.20.16.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:47:14 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 10:58:05 +1100
Subject: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Oyw6CMBBFf4V07ShT5OXK/zAs2jJADQXTAtEQ/
 t0W40qXd+bck7syR1aTY5doZZYW7fQ4+JAcIqY6MbQEuvaZ8ZhnyDEGY8C0vZ1B9SSs//YEHM+
 NLFCUaV4z33xYavRzt96qT3azvJOagioQUjgCacWgunAy5vQjDUhAO+2m0b72hQsG5XcM/h2zI
 CCUSVrwtE5EmeXX1gjdH9VoWLVt2xupbruT8wAAAA==
X-Change-ID: 20261210-mm-mglru-clear-idle-214fb81a957d
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>, 
 Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Ridong Chen <ridong.chen@linux.dev>, 
 Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
X-Mailer: b4 0.16.0

With MGLRU, folio_mark_accessed() returns right after updating the LRU
refs and never clears the idle flag. A buffered read of an unmapped
file folio leaves no young PTE either, so page idle tracking and DAMON
paddr monitoring miss the access.

The page table walker and look-around also clear the young bit in PTEs
without clearing the idle flag. Clear it in folio_inc_lru_refs() and
folio_inc_lru_refs_walk() to cover them all, and in
folio_mark_accessed() for unevictable folios, which skip the refs update.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Fixes: 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap")
Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
Suggested-by: Kairui Song <ryncsn@gmail.com>
Suggested-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Based on mm-stable, which has MGLRU-FG now.

Tests passed in x86_64 and i386 QEMU.

Changes in v3:
- Clear the 32-bit page_ext idle flag outside the cmpxchg loops, as
  pointed out by Sashiko.
- Add Fixes tags for the look-around and the page table walker, as
  suggested by Ridong.

Changes in v2:
- Use folio_inc_lru_refs*() instead to also cover the page table
  walker and look-around, as suggested by Kairui and Lian.
- Update the subject and description to match.

v2:
https://lore.kernel.org/linux-mm/20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com/

v1:
https://lore.kernel.org/linux-mm/20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com/
---
 mm/folio.c  |  2 ++
 mm/vmscan.c | 23 ++++++++++++++++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/mm/folio.c b/mm/folio.c
index 367627e85b31..38f66f67b2ed 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -396,6 +396,8 @@ void folio_mark_accessed(struct folio *folio)
 	if (lru_gen_enabled()) {
 		if (!folio_test_unevictable(folio))
 			folio_inc_lru_refs(folio, 0);
+		else if (folio_test_idle(folio))
+			folio_clear_idle(folio);
 		return;
 	}
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6dd70ee19225..62e7f9cdc070 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -856,6 +856,22 @@ enum folio_references {
  * LRU_REFS_WORKINGSET independently to make full use of tiering.
  */
 
+static inline void lru_clear_idle_flags(unsigned long *flags)
+{
+#if defined(CONFIG_PAGE_IDLE_FLAG) && defined(CONFIG_64BIT)
+	*flags &= ~BIT(PG_idle);
+#endif
+}
+
+/* On 32-bit, the idle bit is stored in page_ext, so clear it separately. */
+static inline void lru_clear_idle_page_ext(struct folio *folio)
+{
+#if defined(CONFIG_PAGE_IDLE_FLAG) && !defined(CONFIG_64BIT)
+	if (folio_test_idle(folio))
+		folio_clear_idle(folio);
+#endif
+}
+
 /**
  * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
  * @folio: The folio being accessed.
@@ -882,6 +898,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 	BUILD_BUG_ON(LRU_REFS_ACTIVATED < LRU_REFS_WORKINGSET);
 	BUILD_BUG_ON(LRU_REFS_WORKINGSET <= LRU_REFS_REFERENCED);
 
+	lru_clear_idle_page_ext(folio);
 retry:
 	old_flags = READ_ONCE(*folio_flags(folio, 0));
 	do {
@@ -929,6 +946,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 		lru_set_refs_flags(&new_flags, refs);
 		if (gen != old_gen)
 			lru_set_gen_flags(&new_flags, gen);
+		lru_clear_idle_flags(&new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
@@ -1041,11 +1059,13 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
 				   const vma_flags_t *vma_flags, int *new_gen,
 				   int *old_refs, int *new_refs, int *type)
 {
-	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
+	unsigned long new_flags, old_flags;
 	unsigned int refs;
 	int old_gen, max_gen;
 	unsigned long max_seq;
 
+	lru_clear_idle_page_ext(folio);
+	old_flags = READ_ONCE(*folio_flags(folio, 0));
 	do {
 		max_seq = READ_ONCE(lruvec->lrugen.max_seq);
 		max_gen = lru_gen_from_seq(max_seq);
@@ -1071,6 +1091,7 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
 			*new_refs = min(refs, LRU_REFS_MAX);
 			lru_set_refs_flags(&new_flags, *new_refs);
 		}
+		lru_clear_idle_flags(&new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));

---
base-commit: 68d9de88d78d51fdc175aef5cb7b8be61336bc86
change-id: 20261210-mm-mglru-clear-idle-214fb81a957d

-- 
Aveline Noir <jm5905938@gmail.com>

