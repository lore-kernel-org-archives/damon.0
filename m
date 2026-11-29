Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979665;
	b=yDGJXQMZJ3F8drZwHmRuxgx2ODiMugt0KB6RagfpicVYGyzPH/ndMGQtMT2Wh1PiW5Z0
	 10walvcJoXJX74gZSl80fyQU2GlISMajFYtVf35Jd8RI2wpswNBcm3gxxWU4JviI8Aycc
	 Nn5pjazorv//6O1v0G2pDo0WMl7sVLgK1JTvGYJgJm6bUQar4YaibqVjHo5oft0qbFMrX
	 ZljtYrgkAcvqm3ZeVAArAyAscd3io21eYWF2hAVRES4BECPDKspXCW0SOp9aMfF3xEJis
	 Gsehmo5TCAVC8VFFXARsan9J9YzJ86kV6bwr1WjPR/q8BxpWFqah+LI5nH/iSwZ+FwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IxWeI1AnBPXcFCHBx5zggfRRWwnTXk9JMFJgB2yNHlM=;
	b=JIMn7yfVDNTQn4brJpljwupYcVdHFosZrro8sZFzgBcvGEMkBEeZO1kry1c5peCWXgsH
	 QbsHulBpafRJOZAtzVCeBIxb0AwYPTR3Lb9Vj6ayD4B/v0X6Rs+9ke4PO4Ys9gOTDrnUv
	 c6moBn+bh3TYKH3JSC9Vy0kAq73p3PR+Mqb9k3NPDyaPrpSleqpfyz4PHhQlMQXJhsiW0
	 2Z+gBQtze4YL/x94b7Zde76Ev+bB2zwd+AC+zbpS00qUkK1JxoO9TwFO7qeo/KUHg/p7q
	 WtK3JwlfyM9jEEZU9eAURbgKdpSgSYGYKzR5U6wFmpt4Wh26SCvO+9z/p9CFeVFS4jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDtNFgcO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD20F606A32E
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDtNFgcO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3C41F00896;
	Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979665;
	bh=IxWeI1AnBPXcFCHBx5zggfRRWwnTXk9JMFJgB2yNHlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UDtNFgcO5P46CpFhkDjkdZ7cs3iCXrTvmiFnH8dYhjuFSMlWL35N2iPpU/ohapnMV
	 QI55HrgeOJEk7FvvAhK1cI+B4iRLWOXmv68Lu6VEka3Vs8mm53AOkHMWs4heezBmaG
	 ItkvNdt6DtHykaHv4qhpgswPo0ocqnhyLEGKvVycYeYZB6mqZGliQYRsVLlX7fIICH
	 KcM5lbK/4kBxB7ERK9Smtfv9VIe9Nh2GtZt1g2tP3xykr4TAAh6ssNTIOgWhl7nzfa
	 +qJLaWolY3xqJkdKR/FYluW7U5DMBiI7nGqf6WbVWUXNZX0o9jqWqG2P5T/aWkKpgW
	 Nru6Ebd9tTGQg==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 3/7] mm/damon/vaddr: implement sz_filter_passed for migrate_{hot,cold} action
Date: Sun, 29 Nov 2026 11:14:11 -0800
Message-ID: <20261129191416.92575-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129191416.92575-1-sj@kernel.org>
References: <20261129191416.92575-1-sj@kernel.org>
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

Support of DAMOS ops filter and sz_filter_passed support is up to each
operation set.  DAMON_VADDR supports both for only damos_stat action.
It intentionally does not support those for madvise-based actions
because applying filters could make it unnecessarily complicated and
expensive.  The vaddr implementation of migrate_{hot,cold} action does
support DAMOS ops filters but sz_filter_passed.  There is no real reason
to not support sz_filter_passed.  Add the support.

Pass the sz_filter_passed pointer to the filter applying logic and
accumulate the number.

Closes: https://sashiko.dev/#/bug/linux-986e8b64-8e65-4e32-970f-4d3ebdf8206e
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/vaddr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index fd649cd335c9..170f77f74e84 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -776,6 +776,7 @@ static bool damos_va_filter_out(struct damos *scheme, struct folio *folio,
 struct damos_va_migrate_private {
 	struct list_head *migration_lists;
 	struct damos *scheme;
+	unsigned long *sz_filter_passed;
 };
 
 /*
@@ -849,6 +850,7 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 	struct damos_va_migrate_private *priv = walk->private;
 	struct list_head *migration_lists = priv->migration_lists;
 	struct damos *s = priv->scheme;
+	unsigned long *sz_filter_passed = priv->sz_filter_passed;
 	struct folio *folio;
 	spinlock_t *ptl;
 	pte_t *start_pte, *pte, ptent;
@@ -867,6 +869,7 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, NULL, pmd))
 			goto huge_out;
+		*sz_filter_passed += folio_size(folio);
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
 huge_out:
@@ -897,6 +900,7 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
+		*sz_filter_passed += folio_size(folio);
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
 	}
@@ -975,6 +979,7 @@ static unsigned long damos_va_migrate(struct damon_target *target,
 	priv.migration_lists = kmalloc_objs(*priv.migration_lists, nr_dests);
 	if (!priv.migration_lists)
 		return 0;
+	priv.sz_filter_passed = sz_filter_passed;
 
 	for (int i = 0; i < nr_dests; i++)
 		INIT_LIST_HEAD(&priv.migration_lists[i]);
-- 
2.47.3
