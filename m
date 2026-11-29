Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979665;
	b=UJJnO65lhTnYTOCIAaTJiXc+t6d6vrnXwQD63On0XbB1XqgEFxKks+hw3Gezj21D5PxO
	 zHmUbP2min0uEzem+fTMvcuNK3RSOCUEEI0aUuvMoNTVNbl7kLnkeJpi3+6qG9ZcgZonu
	 qBqB39TPGNpCFDxnjpIioGcTDYomIJBAKBI58oqkklClb4TN8CU39P1xFrHnwsLmFCXlT
	 Dx4B+LoE3Mph5y/Hyj6OEDldPfo7rODj/9mfoEfiNnXW37sasEFUuBgH/vEw07G/nPBBK
	 VzxaWyH+stI5G4UCNu1/Ib/BWyjO0Iz/Rl29hwD5mGpF3o9RisXTeeq21+irxTYPy8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Xt6jbwvMmnzd4PDkuhQOhh9HypkUzxH1QoDbZvnxx80=;
	b=XtX5SM512j7Ovk8dtsjBF4eeltPqqv0EZKMmRV+wI9/68bdBZiBGfJZqbrNvWbkacP26
	 Mj7v4upS3h09tg0GVfa/oVEvxMvK+oGx91rdGcebU6LZDE2ibVQYo8DpoIWhVos6Bu1tE
	 0aZ7fcIdLFL7qFV6e1eWj/+WJ1/ifcVw4oDuUuyQoxFFu0xNpVFN2RnmRhAdK/1e/jfot
	 pQM8PewAZqtC+4NKoEpJ1WsKs+4pOhsM+BZzWSuILYXWFe2gTgmFNnHGEbc7GhIEDCBZO
	 BfHI0teZx3zh9MkMa9xfTRCqTKYkBjD/+pjZc6EZ2fZGPeEYcnlSJycwb4Z3etlHKfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dW7P9fIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B25606A32C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dW7P9fIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2559A1F0089B;
	Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979665;
	bh=Xt6jbwvMmnzd4PDkuhQOhh9HypkUzxH1QoDbZvnxx80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dW7P9fIGOPjxmXaqw6/nt3wRfcwO9A/P85ShFqbsKEJhSLC1z95wwWZtkE5O+Akxd
	 ys0VW9/27+Fv9QoHOFORw0EI1xb7gM+3isrM5eRHBZb0ae39sqV0RvLtl/gXIg/pMC
	 CiOE7n2+dONSbryMunwB7+qsKQFr1hqv6x1jzMRHVIwFHaWOoe2JS+j8an8gnyk5k1
	 UIQDaY9abb9D2LNCmx7Ss80GVjqbhwP9PpEL+425gse8jYJbM+g3WCc9AsUfixjR1z
	 EsjN5xQJxJZZ84IiFrNaX1/K7jQhkOfs5hJ7oCAHZngrE6cnVSN2zLm5e9a5NE+oe5
	 mz0+m2f2R/1gA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 2/7] mm/damon/vaddr: use damos->last_applied for migrate action
Date: Sun, 29 Nov 2026 11:14:10 -0800
Message-ID: <20261129191416.92575-3-sj@kernel.org>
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

To avoid applying the same DAMOS action multiple times to folios that
are located across adjacent regions, damos->last_applied was introduced.
DAMOS_MIGRATE_{HOT,COLD} action support in vaddr is not utilizing it.
Use it to avoid unnecessarily applying the same action to the same folio
multiple times.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/vaddr.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index ca7ce9bd96e7..fd649cd335c9 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -837,6 +837,12 @@ static void damos_va_migrate_dests_add(struct folio *folio,
 	list_add(&folio->lru, &migration_lists[i]);
 }
 
+static inline bool damos_va_invalid_folio(struct folio *folio,
+		struct damos *s)
+{
+	return !folio || folio == s->last_applied;
+}
+
 static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long next, struct mm_walk *walk)
 {
@@ -856,8 +862,9 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		if (!pmd_present(pmde))
 			goto huge_out;
 		folio = vm_normal_folio_pmd(walk->vma, addr, pmde);
-		if (!folio)
+		if (damos_va_invalid_folio(folio, s))
 			goto huge_out;
+		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, NULL, pmd))
 			goto huge_out;
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
@@ -885,6 +892,9 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 			continue;
 		page_idx = folio_page_idx(folio, pte_page(ptent));
 		nr = folio_nr_pages(folio) - page_idx;
+		if (damos_va_invalid_folio(folio, s))
+			continue;
+		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
@@ -993,12 +1003,6 @@ struct damos_va_stat_private {
 	unsigned long *sz_filter_passed;
 };
 
-static inline bool damos_va_invalid_folio(struct folio *folio,
-		struct damos *s)
-{
-	return !folio || folio == s->last_applied;
-}
-
 static int damos_va_stat_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long next, struct mm_walk *walk)
 {
-- 
2.47.3
