Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236182;
	b=nziwQ792a/XU/ThGPJcdV3uPgYobr6o9XujEBNgnskbSGYDVrCUaDcyrBB0ZMKcUNrPm
	 OlyGUERCnIYv+Nxhp+y72XQg8e2kEC7dmNau0EfIIkN7gnpqxRSBmcGJc+FtbsEzSLBDU
	 k5a6cG+whFd28wqBSAx277HRspUwLMw0EfNDuFEDYyXGRVJY3mhf5QDkSPuLrm4c7LlU5
	 3mrSgvLxnEWEWv2P5zxycAxC80VBcjEUYnB4K8KGm7BS9RJ/aFMHc+Tafo7/tranPZPB6
	 ce8gPDPfSRLwjCfcq833/otBTP0IBzjAtPkNu9IFK9+dchiDVFGYmMIqlhpunDyGohQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236182;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=xCuKfIV9u+iyp3KZ8YezsngouBJAH1uvllje6DDing0=;
	b=ib/QG1uVNtt/lCT9uL+GVzxAJk60IXnKKShtKM1cNyORvSYqgnjRC6mz0qMjdbIWg9A0
	 MtVjeYzM60jr1ZNvh+0xXTM5e2moR1qqzF4g+ltn/YBX4rszoq6geziDKjBRpiiWnBo2w
	 ZgjFtB+PF0MGxhzvj8ECjXsRc5SQDFL4BlmfIiehAO/MZCVEbtx9Ys3cq0ZACBUg5w9TH
	 q0Uo/x9WFYfJLYpHdlXBJk10nU7RW8t2ViI+6Q5aHy7PgcsMlhF3Q6ehjqHj7uy4TplUn
	 w+UYvvADxr1oFT6KVQNy2c5OL5QVDNZWbSMrfSKSvvqcmqLbvHwReKyJ8bq0wR6mhmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCA7606A31D
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CCA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: a01d2712f79611f19a56ed5b684f684d-20261214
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
X-CID-O-INFO: VERSION:1.3.19,REQID:ba8a5b31-c071-4fd1-8d67-c2635293b06f,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:ba8a5b31-c071-4fd1-8d67-c2635293b06f,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:99a2d88e4466a17f95ce178936d2c781,BulkI
	D:261214161615633E4XO8,BulkQuantity:0,SF:17|19|38|66|78|81|82|102|127|136|
	153|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a01d2712f79611f19a56ed5b684f684d-20261214
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1255311809; Mon, 14 Dec 2026 16:16:12 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2 2/2] selftests/damon: support 32-bit systems for access pattern age
Date: Mon, 14 Dec 2026 16:15:31 +0800
Message-Id: <20261214081531.501398-3-lienze@kylinos.cn>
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

sysfs_update_schemes_tried_regions_wss_estimation.py, damos_quota.py
and damos_apply_interval.py set the age maximum to 2**64 - 1, which hits
the same -ERANGE from kstrtoul() on 32-bit systems.

Use _damon_sysfs.ulong_max for the age maximum, as done for the size
maximum.

Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_tried_regions sysfs command")
Fixes: 51f58c9da14b ("selftests/damon: add a test for DAMOS quota")
Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply intervals")
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/damos_apply_interval.py       | 6 ++++--
 tools/testing/selftests/damon/damos_quota.py                | 3 ++-
 .../sysfs_update_schemes_tried_regions_wss_estimation.py    | 3 ++-
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0ad110be0fb9..569f06dee4d1 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -23,14 +23,16 @@ def main():
                     _damon_sysfs.Damos(
                         access_pattern=_damon_sysfs.DamosAccessPattern(
                             # >= 25% access rate, >= 200ms age
-                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                            nr_accesses=[5, 20],
+                            age=[2, _damon_sysfs.ulong_max]),
                         # aggregation interval (100 ms) is used
                         apply_interval_us=0),
                     # use 10ms apply interval
                     _damon_sysfs.Damos(
                         access_pattern=_damon_sysfs.DamosAccessPattern(
                             # >= 25% access rate, >= 200ms age
-                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                            nr_accesses=[5, 20],
+                            age=[2, _damon_sysfs.ulong_max]),
                         # explicitly set 10 ms apply interval
                         apply_interval_us=10 * 1000)
                     ] # schemes
diff --git a/tools/testing/selftests/damon/damos_quota.py b/tools/testing/selftests/damon/damos_quota.py
index bdfd22f00079..482f1dba3e8d 100755
--- a/tools/testing/selftests/damon/damos_quota.py
+++ b/tools/testing/selftests/damon/damos_quota.py
@@ -24,7 +24,8 @@ def main():
                 schemes=[_damon_sysfs.Damos(
                     access_pattern=_damon_sysfs.DamosAccessPattern(
                         # >= 25% access rate, >= 200ms age
-                        nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                        nr_accesses=[5, 20],
+                        age=[2, _damon_sysfs.ulong_max]),
                     quota=_damon_sysfs.DamosQuota(
                         sz=sz_quota, reset_interval_ms=quota_reset_interval)
                     )] # schemes
diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
index 36e7ae5f826d..84b4870c62ec 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
@@ -20,7 +20,8 @@ def pass_wss_estimation(sz_region):
                 schemes=[_damon_sysfs.Damos(
                     access_pattern=_damon_sysfs.DamosAccessPattern(
                         # >= 25% access rate, >= 200ms age
-                        nr_accesses=[5, 20], age=[2, 2**64 - 1]))] # schemes
+                        nr_accesses=[5, 20],
+                        age=[2, _damon_sysfs.ulong_max]))] # schemes
                 )] # contexts
             )]) # kdamonds
 
-- 
2.25.1

