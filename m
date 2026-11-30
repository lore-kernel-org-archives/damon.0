Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051259;
	b=y8/5ZairzkAna6CLYXoeiko+QYqdzGQY7EYydMNfv2ZdFErQJgZB4M3Dp7Xys3W6dL+o
	 iu8UeLtzX8gYPlqhoibCpeiM4qLKbWcHmAGIPDGVjdb+Rhyzc9fDJyqRuDXDBvXyN9/o3
	 CZrXd9IG0BAA5fs41wK5DwsaqrcfsNL7T9Q4NC7c6tulNhp7ISNhgFWFL+VQ67NsLWcN/
	 eoSOEUp775Ot0FdVH+mZQJxxWujIgMarbFrpbmhhb7/fIxAkrgehGD1zVZuYxcfadPZo7
	 gRaJ1lIXXRwRvyLb2qr3Oaxk8jdoNR490BIC4DHHB+xYsmvAbBufmq1k1vlnvAP8w8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bre2p4ypoeVbeQ86AnF9IuP2uYfjTGWyi7vfWqYwa8Y=;
	b=VuUOrCdpwEa/p6A/S5fCnhNwnkB6r5AYdg4RRV3R3AUt9LGbAXZRt8FMUzcwtwMwuXAD
	 dccNTd81zQn3BGPpO+sOaIrT0THiUKFmlKY5i7W9GZvPWGirKYadmrnQ/m9nTR73VZDjj
	 UOh5AGAjnC7dH2Xxa/Hx3nKXl62/wCkf2w5PsoncyAf8PmVfD+jodhH/7wlDJ2572+ZKA
	 8ke2Pqm6qFssi84jkErGMvFYs7W9EV/3KWWE1rKFKoAepc0a5jkkPE1Tk/Q/x8vlqkGtD
	 frXQQR6cbPE/SYsZHuCeFqyZl03Gu1E7fM5cuZKPH+fjq5ufoChTZSD/MLHsy6wWrkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouw9FCUK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897C5606A31C;
	Mon, 30 Nov 2026 15:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouw9FCUK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F71F1F0089F;
	Mon, 30 Nov 2026 15:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051258;
	bh=Bre2p4ypoeVbeQ86AnF9IuP2uYfjTGWyi7vfWqYwa8Y=;
	h=From:To:Cc:Subject:Date;
	b=ouw9FCUKaBakJxF6uBQ9f2FDI5vfPb5ja9EuMiEKlF6XPaOxFuoMEKsClzkfnVL9i
	 VfaCTDfiL5x6e02SdayUTg0m7wii2oB8PzdiXTOSp4Xjc5bAOSXt9g3L35Z5fyXVEe
	 St2zIvHkyMrWIxqRF7594JQ1oqFktx68jf86w109C+s5P9ETnAGmuEWIqgpK+IyyW2
	 okHdgj9/r/ICUlfZ4Jy3RT/6OXGEum5IxayfiSX970+vyxNNynjiAZZ8Eqydb29mH7
	 HNuZrisy2Im+U695euP/PgFbV7223rgJ0dbgBOWqyop6LWVVch4ug3T08gsBmJuhIs
	 bjZZYCT/3M8WQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Aveline Noir <jm5905938@gmail.com>,
	stable@vger.kernel.org,
	Dawei Li <set_pte_at@outlook.com>,
	Lian Wang <lianux.mm@gmail.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH mm-hotfixes-unstable v2] mm/damon/sysfs: skip registration if DAMON core init fails
Date: Mon, 30 Nov 2026 07:07:28 -0800
Message-ID: <20261130150729.88226-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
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

From: Aveline Noir <jm5905938@gmail.com>

DAMON sysfs registers its interface even if DAMON core initialization
fails.  If damon_init() fails to allocate damon_region_cache, starting a
kdamond with an initial region can pass a NULL cache to
kmem_cache_alloc() via damon_new_region().  As a result, NULL
dereference can happen.  The initialization failure is unlikely, but the
consequence is quite bad.

Check damon_initialized() before creating the DAMON sysfs directory and
return -ENOMEM if the core is unavailable.

Fixes: a18709442869 ("mm/damon: improve damon_new_region strategy")
Cc: <stable@vger.kernel.org> # 6.1.x
Cc: Lian Wang <lianux.mm@gmail.com>
Cc: Dawei Li <set_pte_at@outlook.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/20261123-damon-sysfs-init-guard-v1-1-a2a6ca65693a@gmail.com
- Update commit message.
- Collect R-b: from SJ.
- Collect T-b: and R-b: from Enze Li.
- Cc stable@.
- Rebase to the latest mm-new.

 mm/damon/sysfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 70a4b64fb8ea..973213e4313a 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3031,6 +3031,9 @@ static int __init damon_sysfs_init(void)
 	struct damon_sysfs_ui_dir *admin;
 	int err;
 
+	if (!damon_initialized())
+		return -ENOMEM;
+
 	damon_sysfs_root = kobject_create_and_add("damon", mm_kobj);
 	if (!damon_sysfs_root)
 		return -ENOMEM;

base-commit: d1d23727a7f0d50eef2075d78d7fa26200303217
-- 
2.47.3
