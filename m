Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675257;
	b=EIl0hRYiRIfpTx5LGofRPch4RGYWNalNQfQvT/nttuvXSw6ZqgtfFMTzLkTbVRf0qHyv
	 LwmYvleVnGXOZRbIs9rIWbDDi5NDIdnTfWL/MA4aCoe/E3Rcn851OP3wqZXD+ofeF991F
	 OdVLBU8CZPCule/wKn/mtRgrCoGqgDDbxl3DQ8MuxSRDk5AZtQSZgycTlS7gwiZdj5kBq
	 +Ly/2aY3CcKPqxWiysUdk/bFkrEbLdEnmZQijwHi0QkkBxX0tsgQHQeLwECd55gnPmdTs
	 J0J1WfPUttHOdibCnAoJPiXrl2nmekfLwomHbCiX5FcDS06BxWPJgq5qXmtN9LZxVCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
	b=mDFweqSmssJXoNAPlqQ6Gr3Yjap/eU0NjUGyxpXYMy7mg2Ij/FjVdIF54dam/HNiu4rM
	 KZ6SOGGV9hkbH0vDZWuOWcBp0Qj2nZCUHhA5mJK5wgEtPjyUutkUSfdFfYAQUucd0ql6T
	 1yQAcDr096FCn2EuXV40Y+zCiMzZgmRsqSmY/mmRcjtYwSjdjqILBj9uRxhShi7PKX+Lp
	 GKIkpjRZWJ8YA18emkVlphNhT6dFXgu88QEwpTSmj4YWw+ZCjfXLrZALv4Gv6/YSt9pRy
	 lehn3lFvYHMmk/7OP+9CRNNvDU3jn8+H7+9Bwz84ufLKSeuGIo09qO7AcST7NTTjbUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0eykHPJV;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639FB606A332
	for <damon@lists.linux.dev>; Sat, 19 Dec 2026 10:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 639FB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0eykHPJV
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f45440bab6so7988895ad.0
        for <damon@lists.linux.dev>; Sat, 19 Dec 2026 02:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675257; x=1798280057; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
        b=0eykHPJVvSM3agsGpAVCgvmGu1D0hgMwOx/ougb0b2OsfvEzZSPeAIsk4uKJV8Xo1P
         XM5/2NRJ2lvrAn4r7ygHBOr2QefX7Fai+ARVtqPJRtnHdXf3dvK7j52uV0dZpASadm0I
         KEJCZukcKThqVoaxcSWQywpLbHWgzQpK9zd3urZ1rk7+OdlAA6MdAMToGZpn24BGc13v
         +aVZNCiko36vQ5kaPuXnlbOYDHfWugnmSwLZA6OvcF3WHLLhDJ64qsslx1XvgLUtBNQB
         7/pmFHiGIPidPXJLaKvjbrMeKkijDGc+G3p7yB7c2lve4MmXWjb0UAyXOjaX4HZdWaJ7
         adSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675257; x=1798280057;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
        b=u1I+7XKJvUtwECcdkRpgxw6os7SGpf9tY+gZ5ewJK0JqFpXx43F5X7Lvvg2ujGs6bR
         BJdZiXDYyYEagjyT6cgoVYZlsZbZfMdI3Nd5bAwUOheAeJ/VaZS/ndXAiyq5s1BU6wuQ
         h1BreZyEG18D0666eVwsMj+BmwQRE6FMia6SG8GI2oPjSR68X/wdOtRriuv+fnNplXiu
         5URoAGzHuMCIVwRdZZ5PFaacxj3AJUu/mj6CQZrDnWbtwkT5q8NgnxRRyLbFmlpn9K5g
         R2D+hkncnTrPK1jNp7m3umASiucF0Vg9iD1nI3HUhFgouZ5LdymFzP9tV2+PRSUYPh8v
         Fpeg==
X-Forwarded-Encrypted: i=1; AL+hErEOIMEPKKnqAElw44QvtvbfLLro5ukDRPrz+p6xbVIJx5VJdnnMJKsPj2gO8c12tGYc/DSvPA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGGAgkBnDd9yAGoJn1LMBjUYqxCOCoAEwSAVqnmj7fH2ul9A+Wb
	XuBf4cFWGXEWndopqKFhx4KXQLcSVub6WWC4Xh0kBcKgSkb3m1HOqvNK
X-Gm-Gg: AZFdTZf7P4dsz3XCtYVOp28zOZdofCNbGDsFkeoHWUm7absGY/oK5osuVCG5U48Fiii
	EmRrEFnRDG0dgcy4JS7BjvPR9cGJZgja/P240XJ0P6lgO9wiVlNoJuIMSb2jU5aD3Lqypj/mvQn
	ySjkkzAj4CaeE06DlsOxk1ybe+f4kewsAF0UAtggt+GdQfF2VVDzQjv+q6EjU77YXJCB1hov9HV
	Fnabz15VBEgmrP1WtwMP7GrOn8eiuwMPPyng4+RNUnZjc8W/h4pXnTv9XNij0fV3W4rPSNNcQiZ
	PhLx44BHy1v1VLTJko4B9tduG1cwajC+S0HxeKkcc398kDZ4rpLEyVPeCrPTa+5GLs43iGjBcBP
	g/hXLlrwE/TkXT1eHnpu3Lkl6jfdMSZ/c5QQVvZ5GI3lsYpOhVSSIvW5HCW+QJOCSu9nrm9UfLs
	id5e6YK3i8Ec3yMX4PfdGA5Rg2tCxxS4lsuqACVk0bqbP/Ymj4vRzgGSXd/jBTvGdWgA7PDYWXa
	cuqXH0LblqKbYPfkVkcF+EhdJw5VsBIJyicSeWwNuwimkD9X5lOXnpNrSaZzMzxXuG2UAKInQ0J
	oX8oFDBPGOa0Pa2JnYUf1nNW+z2UIcUTI4O68iC9Bw9tZsDU+g9voDm6s2xCSJQ8zZi1nW/asTm
	RDepuKI6M35un1ZV1+/9YvLIKQH4kbapB7V+erOUpVSh8VviF5gSF+mB7YqOpO7vaWqPEjrHh8P
	VZFZ0gWnjqQvQGs4twuIMXW0GEcboKEQ==
X-Received: by 2002:a17:902:e5c2:b0:2f5:3332:7bcb with SMTP id d9443c01a7336-2f58cfdadb9mr10819045ad.25.1797675256487;
        Sat, 19 Dec 2026 02:14:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628adf7sm973849b3a.42.2026.12.19.02.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:14:16 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 19 Dec 2026 21:10:02 +1100
Subject: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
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
Message-Id: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Oyw6CMBBFf4V07ShT5OXK/zAs2jJADQXTAtEQ/
 t0W40qXd+bck7syR1aTY5doZZYW7fQ4+MAPEVOdGFoCXfvMeMwz5BiDMWDa3s6gehLWf3sCjud
 GFijKNK+Zbz4sNfq5W2/VJ7tZ3klNQRUIKRyBtGJQXTgZc/qRBiSgnXbTaF/7wgWD8jsG/45ZE
 BDKJC14WieizPJra4Tuj2o0rNq27Q0JIE5/8wAAAA==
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
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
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
Suggested-by: Kairui Song <ryncsn@gmail.com>
Suggested-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Based on mm-stable, which has MGLRU-FG now.

Tests passed in x86_64 and i386 QEMU.

Changes in v2:
- Use folio_inc_lru_refs*() instead to also cover the page table
  walker and look-around, as suggested by Kairui and Lian.
- Update the subject and description to match.

v1:
https://lore.kernel.org/linux-mm/20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com/
---
 mm/folio.c  |  2 ++
 mm/vmscan.c | 13 +++++++++++++
 2 files changed, 15 insertions(+)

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
index 6dd70ee19225..b7542c7591aa 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -856,6 +856,17 @@ enum folio_references {
  * LRU_REFS_WORKINGSET independently to make full use of tiering.
  */
 
+static inline void lru_clear_idle_flags(struct folio *folio, unsigned long *flags)
+{
+#if defined(CONFIG_PAGE_IDLE_FLAG) && defined(CONFIG_64BIT)
+	*flags &= ~BIT(PG_idle);
+#else
+	/* On 32-bit, the idle bit is stored in page_ext. */
+	if (folio_test_idle(folio))
+		folio_clear_idle(folio);
+#endif
+}
+
 /**
  * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
  * @folio: The folio being accessed.
@@ -929,6 +940,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 		lru_set_refs_flags(&new_flags, refs);
 		if (gen != old_gen)
 			lru_set_gen_flags(&new_flags, gen);
+		lru_clear_idle_flags(folio, &new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
@@ -1071,6 +1083,7 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
 			*new_refs = min(refs, LRU_REFS_MAX);
 			lru_set_refs_flags(&new_flags, *new_refs);
 		}
+		lru_clear_idle_flags(folio, &new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));

---
base-commit: 68d9de88d78d51fdc175aef5cb7b8be61336bc86
change-id: 20261210-mm-mglru-clear-idle-214fb81a957d

-- 
Aveline Noir <jm5905938@gmail.com>

