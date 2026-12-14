Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236182;
	b=NrfykT8lDj1B7RQ/1foKThC2VfsfRx7GYwdto81lQ/NgcYD+Et/h3gi3ATsrymPz377e
	 Tdets/PfMCjqV+nCQlAU/j0RiSdWwHZJRy35DFmYSWNIdxZVUefCw2ZlG0K2CZVfIDMKB
	 g81Lja1n+rTNXt9uBMeOXMebSUEiNzxvk26165rsEb12VzGTV4iiSZn36gNr08HaZTye4
	 r3U61nb28nmtZBIE0n1vOtO1qHJIoo9FruZefqPa+myDdWtgRI/y9opqAVuTzaUp6GzYv
	 2fRxCUaCI9nbYFZU952rS1t2QuE4IbTw8G9VfLy4o/Ibb4JdXfyybBXQKMfGsIolSAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236182;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=M0fgnhDmzWFADITqc1MeZHHoBemNiQuhme9tQ4YRD38=;
	b=SCYRIj2WdeY9hvGtkpy22jCwTl6ZjariY9GhqWHsFu1eyrL+xdRV7rEpLd9Nfp699EK0
	 OedfaIpaY4Ktb/qER2MdruMoW3wYmCGeMxHYQYVemvPLdigKqKIHbwKw463oE85tYenKv
	 ywXcQtojENdM/roUC3Cq44ozReMzNo+q8znxiqqMExscXGx/UmllwSRj8PkAWsJRAPAGe
	 pnh8VlN2lPe6mJgOGYtWCALD2Q6lKk2Jn8dboGEXiThgM30r3nWnWYifEDnKHqBF1vs8X
	 Byk1uzJrL69xixx6uCU95lqMJycWfQvgO8achKSq+P4ZY0etDsn6iGOKLeZ2BOcPclQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBD0606A329
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBD0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: a0073b32f79611f19a56ed5b684f684d-20261214
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:19daeb7a-f3e1-46dc-bdb1-1f1a354207eb,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:19daeb7a-f3e1-46dc-bdb1-1f1a354207eb,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:b56f9185f6188b28aa87a7260e4d995d,BulkI
	D:261214161615UX29UL2M,BulkQuantity:0,SF:17|19|38|66|78|81|82|102|127|136|
	153|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a0073b32f79611f19a56ed5b684f684d-20261214
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1815171829; Mon, 14 Dec 2026 16:16:12 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2 1/2] selftests/damon/_damon_sysfs: support 32-bit systems for size range
Date: Mon, 14 Dec 2026 16:15:30 +0800
Message-Id: <20261214081531.501398-2-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214081531.501398-1-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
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

The default maximum size of the DAMOS access pattern is 2**64 - 1.
DAMON sysfs stores the value in an unsigned long, so kstrtoul() rejects
it with -ERANGE on 32-bit systems and a default Damos() cannot start a
kdamond.

Set the default to ULONG_MAX instead.  This keeps the old behavior on
64-bit systems and lets the tests run on 32-bit systems.

Fixes: 306abb63a8ca ("selftests/damon: implement a python module for test-purpose DAMON sysfs controls")
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/_damon_sysfs.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/damon/_damon_sysfs.py b/tools/testing/selftests/damon/_damon_sysfs.py
index e7095c336524..4b98b1742a64 100644
--- a/tools/testing/selftests/damon/_damon_sysfs.py
+++ b/tools/testing/selftests/damon/_damon_sysfs.py
@@ -1,8 +1,10 @@
 # SPDX-License-Identifier: GPL-2.0
 
+import ctypes
 import os
 
 ksft_skip=4
+ulong_max = ctypes.c_ulong(-1).value
 
 sysfs_root = None
 with open('/proc/mounts', 'r') as f:
@@ -50,7 +52,7 @@ class DamosAccessPattern:
         self.age = age
 
         if self.size is None:
-            self.size = [0, 2**64 - 1]
+            self.size = [0, ulong_max]
         if self.nr_accesses is None:
             self.nr_accesses = [0, 2**32 - 1]
         if self.age is None:
-- 
2.25.1

