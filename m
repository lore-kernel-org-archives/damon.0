Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905008;
	b=gSSrJGuNBANslx+9ahZAfZVnSyXT8qn2Ohe+ZzjvBDug/+uRteKlRT47QDGDxpBBjcNF
	 O2ssYBkfuQgCNQDN9UZWVOaj2GoOZ0iqpq+nChbE0Twm+SO7BQp6N0TEVhviMiy+lbIkf
	 jrjLQAyf5lUGW2fMiBMTUHSjGsOZ9iSnNqH5iBonKOCKR/0oqiBuK/wdWFXpmcbTvo8kc
	 b4esKQe/JDKQ5OjIcUmF1l5Td93nNNNOmgP/548hq5nm+5s7kxG4MJZMRSQJLBkYi70Bs
	 SloI/w1vWF+NBvrujBOBZ+DuSt9rc8pLfUgX+V3xePk7YyIkXG+YnSunU27qrY03QyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=icBNc1by1Fld0hpbBmwxSgK0WKGq/U4FcMO0wK86hI0=;
	b=OCYbHw5U34lejaqQM6QGatcjKrq+Re9g/nvkLd/Jn+SEIuctD62HRNDd7fBx3XNAqWZE
	 9h3dkB0cDZGNezdiuc3CwX2jdVNQtpp0j9K/x72t/QUAma9aDpw/xW98Wwe4vfllQOBJQ
	 Jz/ncnq9lUapgAgW0nzUHwYIYhxmxM0aGfQ1YZszp0Gi8oFLoSPYOwgkP9E80g+wiq+NH
	 FtArc1XpuborT7Szm/QMC81Tf7P0QoLUaHZ6i8wYKr9MUnVEtnGk5/jbbcT0HniOqQBmL
	 U2BwCxVoMblGykUigJOZNr6Bqq206Ts4EFMj28cG5GbDNX3PAaJ0oBs/DEb1miO0AVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMZOwFwX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A3D606A32D
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 22:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMZOwFwX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0991F00893;
	Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905007;
	bh=icBNc1by1Fld0hpbBmwxSgK0WKGq/U4FcMO0wK86hI0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMZOwFwX5vM6Fmw5NEDIUPpc2aBOYDMB//LeijCc0L2b64jaqbV0ARgvbm8mwiB6c
	 w1kV6fIOV8ASIOfx8uaBpcv3nhS2baf/Y5aiD3icAMk3X+nMq3VkQ8a1SKhDiX0ZZj
	 ooliNjKPIM40vfqPvN+4zfGFlAxWDHViMdHyGaXsZfmHowsaPwzkRLYKJp4V4GvRce
	 0N9rJVljdlqTzMTVbyKRKfhC6HCh39ZIndRvOGMI+GgzPSvST36lxyzfGY4YYvKKcz
	 uX3FKgdgheXtJuGdvhrtYPg9F1CABuh5mQzCNFpJa6iGINpNk6NZCyD/1ExctLNP1x
	 664Tz8hMlwW0Q==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: [RFC PATCH v2 4/4] mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS
Date: Sat, 28 Nov 2026 14:29:58 -0800
Message-ID: <20261128222959.585723-5-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128222959.585723-1-sj@kernel.org>
References: <20261128222959.585723-1-sj@kernel.org>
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
