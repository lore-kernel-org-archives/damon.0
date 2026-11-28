Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795906921;
	b=oxReRcUELq3XwzES8SwIxwRxFEK3ULa0BtDQtyD0GRyV38ttmbI7Wf9YGBtHImx8k++K
	 6Cj0sQ7OhnycVDtLGNyB/Ku2snDSniEj0KKyepgOwV3yB0NUj0b3nobEMSaNcuIUkcECu
	 k1rij5dlIhmPkCKYahyYFNI2JJ5LjTqev5yrRwoU5moyv3OfKJqo5+EHva+G5Ichv9O4g
	 8p33BiI1vILjpV8ErmmBZQHhJuRERlWY2n+oNPjhxbG4HvrkbF3DzRNv0bAt9dxpApJFB
	 Ex9D2LzcYruILILsPm+dVznCBYomoGBM7dShgY/7G7ic4RcFiCNsJwhJ+Q9Vaknlp0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795906921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=reAiNa8j2DlSNO0P3PxBUkgyd7/F7pvKjNQN8jQWdhM=;
	b=3K9TjiSPrdzybL7e9umvAsI4zHFkFyyi1RAWpDYS6A3qfS1vGFHyUPD59XFYYwbfnikH
	 O9sHHhEjR/HfQSu/8HDK4g2m+J4PdKkvFoQErhtwdRWEpLeOLnyEMHM9JZQQAS8xmZsdz
	 mz/OJ8KxrFKESJDzXH0x2UmFTk1ZY1jfxjyIxmglN4TBLviu6klOY+2v+7mDHN8ENkqzQ
	 /5ZNh4VxRnm13FwHBJ41SCCn+CAqYs5QjxubecuEfntyi/Mdxo5V8dL3DPKJulOz+Op2u
	 76vbmZbacgza3lAfk+N6RIYgvx/4wp06k/hijhpE1lXIhxL9hEeNrtrRVKk+qLWCwZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9EnPSyo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E83A606A324
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 23:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9EnPSyo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E631F00893;
	Sat, 28 Nov 2026 23:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795906920;
	bh=reAiNa8j2DlSNO0P3PxBUkgyd7/F7pvKjNQN8jQWdhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U9EnPSyoyJuMfz8kkNIdYbb79Fl0ZqwLUaeVM704RK4O3MQ19x09Pyv5+r+83t2QO
	 ma3vIYfMKTJSDmskxkqmpaBaghyJi5ieA+fshufg4yb8fHBKeF2AO0T2Rdigv+WKnP
	 wZ9M4k8IhO84s7KYuRIvTd9cMpcE9OnAs9LSLSqJ5JGshY3/ehc3tk4gQfAIhWdPf9
	 RvFFm3Szh8HFBeBv+2dpPwYFSfwugS/BJs+hzxd1tocxfB02FzNFKsRoAeZVEbs35p
	 ZVpwCso4lL+4068rILi9LeBFj6rL802t1dsDajvYpQ9vrDATJWx/0FOK67idM+r+w+
	 6AI97TaD4qXvw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH 1/2] mm/damon/Kconfig: update for features other than access monitoring
Date: Sat, 28 Nov 2026 15:01:51 -0800
Message-ID: <20261128230153.590355-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128230153.590355-1-sj@kernel.org>
References: <20261128230153.590355-1-sj@kernel.org>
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
