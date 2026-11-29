Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979666;
	b=wKbNpowcP1LZ8+2Evu38en7M0wMVicc4HomjamLs/GyTxeDEi8CefHUnFgVW11/tfYCd
	 US92zqNKX9/D153U2j69buCMl6vU5S7XsfE4KEArQBXE/DRdc0DZ5AjS0VQwrtHVnO1tK
	 9BS/8Q002FRZGd7lZuN7hSa3H8sIws5hQ2guC4OBfXdeBhYIK1B+rpxBWHKXNAiP2YJKT
	 SjxYElnlEA+G468dQJVIjIrcdE2uiI/eym1PimK0h/X21JdIoqxnpgjvUB+d3bXha1I0t
	 eXV6X8igq15xMziRlFXlkdGgikGbySxFk6vIIw4G8eC9na9MwqlduQ1rsMZGixfPLlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ACRfM9U2ztel2rfr1ksCVqjT/nvZz93T+KydwhCu9s8=;
	b=sminJvQncCzb8u8dvW27vDWxnwsIdvuO4xIXKw26P5de7OGHBs2elZLiIHnmG3zBKCS0
	 mZA5f+N99czzT90WNdkLeZBCnHGcCqzFis5EBkr9lbDfZ6+TU2maGIVU2hjbUPCWAiKc2
	 GMjXB+Ttc4NR8wuRTAHZRlAKG6QUTypVo3tvEwjsYlSO266YAcrZh9K1I2/GllKlKAs/w
	 jvsCMCOl69QheXERzZubSrUY0BX2/F2Np5JsJeIvKBq3VSLVg4XInG2354D4hZW9AeDvr
	 65WnvUZPcsDzSfMMnci9emCOfizezrq3Az0Am9mx+tmJfUTQIFpO3+3LdF9XDOE5mKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nikrta2l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FCC606A32E
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nikrta2l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFCF21F00897;
	Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979665;
	bh=ACRfM9U2ztel2rfr1ksCVqjT/nvZz93T+KydwhCu9s8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nikrta2lv/OiS78AA/Neia2cRMp4iYxcKQbH1uYIYHf1t9EFheEehFqKn27OCm1mr
	 SzstaDcj7+GABbMtWjNvfDJEzSGIgBhegPqp5MH4U0QMqBoOKi9jnGjuPpz9L1Iqoa
	 m0bpcWZ73UJ91vQKdl78WdjAPUw99bB++0B9iYhUdS1FtqC9N0nIhOZVePctbvb+xK
	 lGlqDmN0aSBD7rGuWdQWUsTvoMRBpoMorLEUn4VOTUtnQPBO8hp7r0W0Z0KlHuKnpI
	 9PWDR05cGQXCd8IwsLwt3SaZXjXqUvtmn9f2o15xa+dtL66e4ClrdQyMyLA+cXm3IS
	 ysGQogqIH4SJw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 4/7] mm/damon/sysfs-schemes: drop redundant and racy zero target_value check
Date: Sun, 29 Nov 2026 11:14:12 -0800
Message-ID: <20261129191416.92575-5-sj@kernel.org>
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

DAMON sysfs interface disallowed zero target_value because it could
result in divide-by-zero in damos_quota_store().  Because similar checks
were duplicated to other DAMON API callers, a patch series that starts
with commit 610c4438fb66 ("mm/damon/core: error
damos_commit_quota_goal() for zero target_value") added a same check in
the core layer central parameters, and dropped redundant checks in
DAMON_LRU_SORT and DAMON_SAMPLIE_MTIER.  It forgot to drop that in the
DAMON sysfs interface.

Now the zero target_value check in DAMON sysfs interface is only
redundant.  Further, it has a time-of-check to time-of-use (toctou) race
with target_value_store().  It can confuse readers to believe [1] the
division-by-zero can still happen.  Drop the redundant and racy check.

[1] https://lore.kernel.org/20261021005234.94107-1-sj@kernel.org

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs-schemes.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/mm/damon/sysfs-schemes.c b/mm/damon/sysfs-schemes.c
index 750f70f0c31b..b0d07994f6c0 100644
--- a/mm/damon/sysfs-schemes.c
+++ b/mm/damon/sysfs-schemes.c
@@ -2917,9 +2917,6 @@ static int damos_sysfs_add_quota_score(
 		struct damos_sysfs_quota_goal *sysfs_goal =
 			sysfs_goals->goals_arr[i];
 
-		if (!sysfs_goal->target_value)
-			continue;
-
 		goal = damos_new_quota_goal(sysfs_goal->metric,
 				sysfs_goal->complement,
 				sysfs_goal->target_value);
-- 
2.47.3
