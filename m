Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978923;
	b=pa9apUJShWLDjNVdo+WBYjY90hVBsRPC0ureQDLFrvvGFt1/wHQQqDSl/AdWaC/EYbq2
	 5Y583TcmLsaBfxP4SPDRlRFs5jSpPPoXiJXb0+XH/Coc6mT9J2nRHgxsz5y42xWXH5EUP
	 91xwV2mi7V7ZThSJrtIOjHjLZLIkfZxs886m2Otd0voQI0Y/7FGtlysC4+qfcqawes5cJ
	 SX6OiyQp+NaDwIl3IPs4F5MPB8e8G3nN0wrHnJo1lOAB2PdE9eJYbSRFl3VYexLfbEU9V
	 8KSzwt/vybqYl6vp10mNYP/E6cnU9AMNsvnx7td3CXavvCnQPRRA3iIXE/OOonOuUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eNnoulXFSNo9RrdByho+CB58413wbEr5p3UDSSApc+Q=;
	b=Lk1PgdLP12CHQ8G6Il7bDTQZqDrrNCE65OP5+9QQSq6XxwoPNqQiQTid0w+QN6JdtItn
	 3MHuR5eLWHZY1gew3Z8PnG9cHWfGXPzDxhhLCgZt1fQfZzUb4wiCkmw1nQzzmJHWYVUua
	 vhsyFeVo/cTc9yc7cDHJzGP23QXm5+xy3s0sb80mekrULuRfHldLOELkUBlKDwCTm4Ga7
	 9umSfJEP+pO2N4fwWcwlS68UbOtV9ntxmrWTJhL4S/SPe5Eugz6k3HXemkQEtIUeshA0u
	 +JnB3t2IPoI+/MQPEwV7esIWwNFCg2inK7v/78Puw7iA+Vq1qAifpluNG7+98HDn3zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="og7kQPR/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83481606A327
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=og7kQPR/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0D81F00897;
	Sun, 29 Nov 2026 19:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978923;
	bh=eNnoulXFSNo9RrdByho+CB58413wbEr5p3UDSSApc+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=og7kQPR/c0EIhlPovki0nHB43U2PbxSW0kBVSu0nbgsb+AE4fb6/wgoJeGL2klNfO
	 flxnzIzKlfU0TENWDGqHDNRz2M3PYsD+QzUL0OqwDl5E4tnst+2kE0D3EQblJxdQ8Y
	 WwQAfs4kkWREkVUu44anRCBNOp6CcKxJ712fJPZYVEQZb84Yhj2/mf0aH+BpYroFfK
	 u64X+jmim08BzNg0skjebqXR08wXNIFQBavhaVm2zp4xPlHIJ/K0CsBsHJgaljdspL
	 Ae7psdW6s0zgRON91CM4HQ189SHWb4Bvt3m0YAuccGu1othDNgjYO2ODAMJy2lv9u4
	 k+kRIvV0TRA7A==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>
Subject: [PATCH 4/4] mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS
Date: Sun, 29 Nov 2026 11:01:51 -0800
Message-ID: <20261129190152.89889-5-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129190152.89889-1-sj@kernel.org>
References: <20261129190152.89889-1-sj@kernel.org>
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

Remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS, which are not being
used.

Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs.c | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 5a91a1c3e438..1ae072675ba3 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -2234,24 +2234,6 @@ enum damon_sysfs_cmd {
 	 * intervals.
 	 */
 	DAMON_SYSFS_CMD_UPDATE_TUNED_INTERVALS,
-	/*
-	 * @NR_DAMON_SYSFS_CMDS: Total number of DAMON sysfs commands.
-	 */
-	NR_DAMON_SYSFS_CMDS,
-};
-
-/* Should match with enum damon_sysfs_cmd */
-static const char * const damon_sysfs_cmd_strs[] = {
-	"on",
-	"off",
-	"commit",
-	"commit_schemes_quota_goals",
-	"update_schemes_stats",
-	"update_schemes_tried_bytes",
-	"update_schemes_tried_regions",
-	"clear_schemes_tried_regions",
-	"update_schemes_effective_quotas",
-	"update_tuned_intervals",
 };
 
 struct damon_sysfs_cmd_name {
-- 
2.47.3
