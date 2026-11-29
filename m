Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979310;
	b=0dTg3EjqFw4PYm7W7kc13oEw2tLMw0QEO8lID1SE0qY1el2AQwx17eBT6sSKkz3RjXAE
	 BMBKJKqQY7eR+04PAe79x4p7v4iJMfG9oJiKRqQncMMDQIZskqZ4FSPvFGKcpQmoccIW4
	 4M9r7aigVSpanY320itPHdFWv5ktrYqcgBvj5m/i4WpLcPSPXU5xbTsTNoiIS8Do7hFvH
	 eKShx7nZ2gINedsE0b0P7oWhbJsxsRClO2qAsHHUUG49gccv59XYCfXCnT7NAijwAZcqt
	 DFhpE8VodNfuyRrngt0uU7vmprlRW5F9B7JS1+mmRnMHcPItgWQTZISMPfA2QGUFfbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FnDDxU1E3nklqqo2c9VW8sMkwEVtTu7MQBfepN+5xxQ=;
	b=1u/3Ux9Ork/oU8xf2TMa0NVfzrD3LC9LNf+gEM5SHcMBGO5sEejwccrSFY1UVm6ndMvq
	 ppdYxMJISARDjVwI78y6VaGQ+rG13PKjAXO9twKl8AfsRPy4euhWlmaU7IaEPrW1XQ/OA
	 D9OgWLDGqII4xwiQqYfojkOw3RtS3LUykkUB6npeUp3XHeghxHwC2mLrD1zEwYjFRuZ9w
	 V7lSyXU0cTIGrxNORHHZebczC4ycA8hAtAKL+ivpOq0gKGNRVLcJIGSivz7N7nvW1MyJJ
	 kXFvVm0B+zdrefIh8j4ZCfsDEmPa5i13m4Z9mbclZFkCTd+L/dGeY8gDaz00SkUPNqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Stsj3xmL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23691606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Stsj3xmL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F41A1F00898;
	Sun, 29 Nov 2026 19:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979309;
	bh=FnDDxU1E3nklqqo2c9VW8sMkwEVtTu7MQBfepN+5xxQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Stsj3xmLTgvGhUvmQY+CRhasaQgG1dlA8Uqcbjk1yeUhIJBEgGnHSqkt/pGr4/DMR
	 hCdIVJJdK7ti0FB6JkFkt8w7JLvcyo4PVeh5UERI3s+iVvF0TmTRGUgzDSds27PboB
	 AN/uUOj1AlANg2/jBGPQA5bYIBXXFRj7uMpUDveOaE0THAXYrcokrErDg7J7DGa5ss
	 6mlmWorzFreudEftoEZOOgTrGu+7PjyfQXq8kI6gWEfJWkT1Yfiv9xfyjXxY9qBe7N
	 oBY3gsE+xDLn2CWFVBnOP0NirfOr8/WXzo8zccP5jH4Bpt65FCNlz4AicxVC1PWose
	 fj2dT7nh6xUlw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 1/2] mm/damon/Kconfig: update for features other than access monitoring
Date: Sun, 29 Nov 2026 11:08:15 -0800
Message-ID: <20261129190821.91390-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129190821.91390-1-sj@kernel.org>
References: <20261129190821.91390-1-sj@kernel.org>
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

DAMON was initially introduced as a data access monitoring tool.  It has
been extended for access-aware system operations with DAMOS.  Recently
it has further extended for general data attributes monitoring and
attributes aware operations.  The Kconfig documentation is still
introducing DAMON as a data access monitoring framework.  Update the
documentation.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/Kconfig | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
index a33f21c56347..651b4fd1a844 100644
--- a/mm/damon/Kconfig
+++ b/mm/damon/Kconfig
@@ -1,13 +1,12 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-menu "Data Access Monitoring"
+menu "Data access/attribute monitoring and operation"
 
 config DAMON
-	bool "DAMON: Data Access Monitoring Framework"
+	bool "Build DAMON core"
 	help
-	  This builds a framework that allows kernel subsystems to monitor
-	  access frequency of each memory region. The information can be useful
-	  for performance-centric DRAM level memory management.
+	  This builds the core of DAMON, which allows efficient data
+	  access/attribute monitoring and operations.
 
 	  See https://www.kernel.org/doc/html/latest/mm/damon/index.html for
 	  more information.
@@ -36,22 +35,22 @@ config DAMON_KUNIT_TEST
 	  If unsure, say N.
 
 config DAMON_VADDR
-	bool "Data access monitoring operations for virtual address spaces"
+	bool "DAMON operation set for virtual address spaces"
 	depends on DAMON && MMU
 	select PAGE_IDLE_FLAG
 	default DAMON
 	help
-	  This builds the default data access monitoring operations for DAMON
-	  that work for virtual address spaces.
+	  This builds the default DAMON operation set that works for virtual
+	  address spaces.
 
 config DAMON_PADDR
-	bool "Data access monitoring operations for the physical address space"
+	bool "DAMON operation set for the physical address space"
 	depends on DAMON && MMU
 	select PAGE_IDLE_FLAG
 	default DAMON
 	help
-	  This builds the default data access monitoring operations for DAMON
-	  that works for the physical address space.
+	  This builds the default DAMON operation set that works for the
+	  physical address space.
 
 config DAMON_VADDR_KUNIT_TEST
 	bool "Test for DAMON operations" if !KUNIT_ALL_TESTS
@@ -83,7 +82,7 @@ config DAMON_SYSFS
 	default DAMON
 	help
 	  This builds the sysfs interface for DAMON.  The user space can use
-	  the interface for arbitrary data access monitoring.
+	  the interface for data access/attribute monitoring and operations.
 
 config DAMON_SYSFS_KUNIT_TEST
 	bool "Test for damon sysfs interface" if !KUNIT_ALL_TESTS
-- 
2.47.3
