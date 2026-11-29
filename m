Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917630;
	b=jrYp3/q7F0s9+WSWKqaseBFCixQXpjQ8yOWcLnA+RIZLBMPkcb/VTk8xL6qSkohTih1q
	 GoC8aGj7CURsfnhYJYgE0EvNzH5XYGumiPYKf3xbBBUDnmSPZFagZ1C7h6yulauHF+Qi0
	 Q4hqBUYFzGi0BpUxkD/T9/GmgWbuUXE1TyiXp50YhdIl9OLlRPh6M1qYsXABwTFBNWctV
	 WJiSgfhRbLE/+6thXIbf0XWfkO7mA3XlAv2axKEbTZF5ELJpXBt+vGJq0f61tEaiOLjW3
	 13inAgHKbX7tgc2GQZh7m8A9jJlV8hbmWdpFY4A671W3fVzIfEvT4Xjh3pkPQdnSnrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917630;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DRvYc0T1zZts3cfq2IhCZmKtTnGF7ARiV/bz06CzB9s=;
	b=ORjsj4iLPqEZsdE0pusBt7JJGT5ezz1zIHXrxWUcZ0NK3iF6ZCUogx1VAfHAFdGIYXr8
	 PoBflnDtdX2xR5Q9zrVtJYsoPegXNhzW20rx0W9At8EBt0I7ClIEy2feEc4oCR225x/SY
	 vVHzFok1ZJdQQFOeeaudg3jWxcRAEYMZ7l8t89dw0Hzto/0TOGCGAqp6iaszSAFsZRlXb
	 Yo9JCOW6RB/g3G74sCY8QHosdvAueRLXLxM9hm4hlkBMEfoi3FuMHxxQUAiE+l6LTf+jU
	 jXKtNyRhUL4t34baT4+t7PgXMs4J9e7qCsdu1mEsuQgc+v9RtiC1ifqD4Geyq/7/LIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lu0+dpm8;
	arc=none smtp.remote-ip=91.218.175.51
Received: from mta0.migadu.com (out-51.mta0.migadu.com [91.218.175.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E07606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 02:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E07606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lu0+dpm8
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Z6+UGli538mfhIPhIp4SXrn7ab639Kiq6kQwhS5tx8E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795917627; v=1; x=1796522427;
 b=lu0+dpm8yc2nECvM3KbZFEDlLYba6Zf+u4LUiyKp9rxLWi37slT6G1u13TeWdw7wt8o8ECLL
 e0xKcr1LENCnrvo6fO8TX7BFbKE63S4DyQQUDnxe0kn4r6gvqJkPjr8FMLL4/5zrH7xFpo06SJf
 xSGpUBXXkrDQN0RwtPxrlBoM=
X-Envelope-To: damon@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id 2bc8921b53da02d8;
	Sun, 29 Nov 2026 02:00:27 +0000
X-Mizu-Trace-ID: 2bc8921b53da02d8
X-Migadu-Flow: FLOW_OUT
From: Enze Li <enze.li@linux.dev>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH] selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()
Date: Sun, 29 Nov 2026 10:00:03 +0800
Message-ID: <20261129020003.45921-1-enze.li@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: Enze Li <lienze@kylinos.cn>

The sysfs_memcg_path_leak test is the only DAMON selftest shell script
that does not source _common.sh.  Instead it open-codes the root
permission check that check_dependencies() already provides.

Source _common.sh and call check_dependencies() to drop the duplicate.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/sysfs_memcg_path_leak.sh | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh b/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
index d407dddb879e..23e4940d7843 100755
--- a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
+++ b/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
@@ -1,14 +1,12 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+source _common.sh
+
 # Kselftest framework requirement - SKIP code is 4.
 ksft_skip=4
 
-if [ $EUID -ne 0 ]
-then
-	echo "Run as root"
-	exit $ksft_skip
-fi
+check_dependencies
 
 damon_sysfs="/sys/kernel/mm/damon/admin"
 if [ ! -d "$damon_sysfs" ]

base-commit: 23cd682622886800b912219e307cf46a99f69c10
-- 
2.53.0

