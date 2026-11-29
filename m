Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979665;
	b=ff64tTAWFro/noI9EITQW/Xwe0g5+WwIv0icyIuYPCDBRYS0n7HR+7KHpkg81ZrRoDI1
	 YuDTlbifo/9QQbk84KZx5jCjhG9x6hjKSrtpIkF+9ycgfVB7/10gGa6GbNP94ctpKJS55
	 VAiOKCXqFuOG3L0Q2umOQfg+YSgm/wVXDHrrJyx0m49+OpOu7xxVpUht8nVYo5iObL2H6
	 Cnrh4j1G4Xv0iVlq0QsyJAHiqvsJKGy3i/ax7OBYIayoWLsnjOXmfROsMIbjYdhhytvM9
	 Sdn/kDxMiH3tuiYMisuug4VbKpXd1GY28kUbCuLn8r+QGjey0sZAjoQqL9IGPI+1P4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bdRKRFKagh7ahfwk2gV4n/6foyOOG7uiXbJX19kNPyY=;
	b=FzXNgTYiWWszeqct5x+dLtJMZ0QD7CSdgOKbOZlfMFpisE+cIWhuw0HMov1R7zoJmI/Y
	 0omQKMNti7B0AW1LxFVBjC9V9IszGBrcXVWuS1P+HMKJ5gZgl3DP9nk1uiOtbbhuClq70
	 lWhzhfXRkncqxPRqNH1eBmjHExZqpEboXRpKIkoS57crjqDMyu/XlsjL/X9tTIReOrP63
	 WDB+irDE9D30ppUz9IRA57wjMeOUl8JIKXyj/hz/3bjNCSUetDpRpWqozbx2gop65l6tw
	 3zBuQU3ZJAiotUU0tztkA82bXX5tTLMMV2koaaS2WxDswfLHDpO7QdhYauseYBHQWtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQxQf2sE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9A3606A32C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQxQf2sE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C711F00899;
	Sun, 29 Nov 2026 19:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979664;
	bh=bdRKRFKagh7ahfwk2gV4n/6foyOOG7uiXbJX19kNPyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oQxQf2sEWnxp/1iKVlesAZC9ELuRV7zk0sjzdbfYgST0fKdwErGvlPwoWs36b8lLv
	 xT10lgOXyl5lKWSYH11H3HTufbgTAbegtcTlmQhZTfl/gSZ0GaDhEcyUMHrMNWDons
	 rPBQZcQeznxE2+EOGR1XPBU0gIGYXfLvHNN/Jth5MZnH9zvWwf9gfV+aEyhbUj10DA
	 5lDIDm/zYgMupSk0KS14GYBptiRzdMNltQ6BFThL9fQ+iU2zjtF5z9GcEKD9dv86Xu
	 IBmCKQtf4/gxu2Ips49eny7xq1u8gM3WKsn1xMlXcNzQPCbLxpqZghnGrLs9LyReBS
	 6t5bKyr6bkMww==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 1/7] mm/damon/vaddr: advance migration attempt in folio level for filter out
Date: Sun, 29 Nov 2026 11:14:09 -0800
Message-ID: <20261129191416.92575-2-sj@kernel.org>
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

damos_va_migrate_pmd_entry() finds folios to migrate under the given
pmd, using a loop for the pmd address range.  The loop advances in page
size if a given folio is excluded by DAMOS ops filters.  DAMOS ops
filters work in folio granularity.  Hence it is more efficient and makes
sense to advance in the folio size.

Advance the loop in folio size for the ops filter out decision.  For
that, do the folio size based loop advancement offset update before
applying DAMOS ops filters.

Closes: https://sashiko.dev/#/bug/linux-67c34df7-6dfb-4e18-9ce0-0d26915e5785
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/vaddr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index 750e643e020f..ca7ce9bd96e7 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -883,12 +883,12 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		folio = vm_normal_folio(walk->vma, addr, ptent);
 		if (!folio)
 			continue;
+		page_idx = folio_page_idx(folio, pte_page(ptent));
+		nr = folio_nr_pages(folio) - page_idx;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
-		page_idx = folio_page_idx(folio, pte_page(ptent));
-		nr = folio_nr_pages(folio) - page_idx;
 	}
 	pte_unmap_unlock(start_pte, ptl);
 	return 0;
-- 
2.47.3
