Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979668;
	b=Kn6U1NTgsfjpoitBpVUGlciszuM/legQdMbUNoIwbLiAcSQ3u1Si2st2wOafghg5mipJ
	 b/bn0AS4Yb1eXl3exeDn4WYm9421xv8aU/+hHs+2huihiJmUYAPIvjHC9p5vAvJNESH60
	 mrOBhpxqswJlIv3vxIa3iskjtaTWnnNbB0J7CJV6qdrShg1YU+yrVd79BbA9rBr2nwASz
	 sUYGXGUBB5qy/MBlfXG/mcAsyK+NMAdvE5ck3nnpy2JhyttasxdWWQh0nCPybS6DbT9H/
	 AaO+wyqyAijCuWchJLMFq5Ys7KlRBBLYpw/7URaVIMlnpKdpAWIu13iuX4yxTDxePTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8lVKxz+joDnLLPhPNumm7n+A9qO/X3N0kzgx0OjgHtM=;
	b=B6cMiXe8gt8E7mol4cDNQwPaRTBOQvlWjfb4a2rMuibLLris/PbSI/uiVcOJ59HyacPi
	 MNetqbx+dGhMWlVfNoZP3b+bQ4czLwlEahthFZbqKVqekH8UUYtTme6JsCFuMvKg4n+Jv
	 ZhqWfgqMQMx/AIqrkfUjXUn1LoAvHArannusy/uHDS4YIZ3/GpMicFag37rIA6oIGHFuX
	 flRoazmhDfFoi/lsB0E02gH1c96MCSkuAAbevuhSqfnw8t60bF/+oTKkydIso4wfs7kis
	 QC4HSf3VTFwGO1RdjEptMfpuVHofiNhpolpjf3pTmJa2gWdtc1qYzMhBFJNVE9gAg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcdYPolu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEE4606A325
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcdYPolu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B19A11F0092B;
	Sun, 29 Nov 2026 19:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979667;
	bh=8lVKxz+joDnLLPhPNumm7n+A9qO/X3N0kzgx0OjgHtM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hcdYPoluOSoa1jtcP6INI6FlMAOMpYBI8GCpLuBmK4AYpu4TxnO1n5rHdqg1bKWpS
	 xBNYpcgDdS01Lhz9RJWlBQgsikRwXDLhksyCnWlsSTqR+4wGhxlRinGySpR/P4ZkKP
	 M2Az4IsTEaxAafePJ+HiIlXDg7Vcg4pqo525lcl0yANN2Ah0//aQ7nA1HQY71Jo6K0
	 HHdaAUQ1+5FAnwWrhvEH5nAH1J1iREUsa9pymKyEVBsEOTBaiXc9bYyAhe1COoEPP9
	 ngeNG34Dhcr/gRf7fUkP/sR2UTQ+FpFv1ykPphH24cb//ZZG5clug7rseNCXVkZ0qe
	 hjBSIcejMFa7Q==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 7/7] mm/damon: update file intro comments to call DAMON just DAMON
Date: Sun, 29 Nov 2026 11:14:15 -0800
Message-ID: <20261129191416.92575-8-sj@kernel.org>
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

DAMON source file intro comments call DAMON as Data Access Monitor.
Since the introduction of DAMOS, DAMON has been somewhat more than a
Data Access Monitor.  Update the comments to call it just DAMON.  Also
some of the comments are not appropriate.  Update those together.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c              | 2 +-
 mm/damon/ops-common.c        | 2 +-
 mm/damon/ops-common.h        | 2 +-
 mm/damon/tests/core-kunit.h  | 2 +-
 mm/damon/tests/paddr-kunit.h | 2 +-
 mm/damon/tests/sysfs-kunit.h | 2 +-
 mm/damon/tests/vaddr-kunit.h | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 5eac19ed99b1..cccd9910a963 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * Data Access Monitor
+ * DAMON Core
  */
 
 #define pr_fmt(fmt) "damon: " fmt
diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index 2216a0023154..38720794c9fc 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * Common Code for Data Access Monitoring
+ * Common Code for DAMON Operation Set
  */
 
 #include <linux/hugetlb.h>
diff --git a/mm/damon/ops-common.h b/mm/damon/ops-common.h
index ee2705825100..aabcf09ff501 100644
--- a/mm/damon/ops-common.h
+++ b/mm/damon/ops-common.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Common Code for Data Access Monitoring
+ * Common Code for DAMON Operation Set
  */
 
 #include <linux/damon.h>
diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index 4446574a3565..73c3bd6a9612 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON Core Unit Tests
  */
 
 #ifdef CONFIG_DAMON_KUNIT_TEST
diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
index 2b11f0e67a12..547e1b3c989f 100644
--- a/mm/damon/tests/paddr-kunit.h
+++ b/mm/damon/tests/paddr-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON Physical Address Space Operation Set Unit Tests
  */
 
 #ifdef CONFIG_DAMON_PADDR_KUNIT_TEST
diff --git a/mm/damon/tests/sysfs-kunit.h b/mm/damon/tests/sysfs-kunit.h
index 16373ba751db..c2bba2e01301 100644
--- a/mm/damon/tests/sysfs-kunit.h
+++ b/mm/damon/tests/sysfs-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON sysfs Interface Unit Tests
  */
 
 #ifdef CONFIG_DAMON_SYSFS_KUNIT_TEST
diff --git a/mm/damon/tests/vaddr-kunit.h b/mm/damon/tests/vaddr-kunit.h
index d61b503e319a..979e459327bf 100644
--- a/mm/damon/tests/vaddr-kunit.h
+++ b/mm/damon/tests/vaddr-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON Virtual Address Space Operation Set Unit Tests
  */
 
 #ifdef CONFIG_DAMON_VADDR_KUNIT_TEST
-- 
2.47.3
