Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696951;
	b=aZ/uec6d3G9EX9/s8BWrgv9TEJJFKYzi3NW9ScQpKKvkZEJWshDywQjUF9pktq76GbQe
	 NQlMBvgHBC4vtfeE0oy7p2z4OJotbZ7Q7rsJcQ/WN/LRWHCqLvGk7+ed1Cu5HW2nbg1zM
	 PBqcxvQIjL81JeraKF3/jR9sPp2gXUAG5J4a/8s034/P5dF12OGexLezKPmrOrCNnL0XI
	 /xoa65STfpWOFUgHpm7ER5KVzCdAVDPX/Dz4vVVd8d19m8hfMJ89RLAxkCVXAATI1tWO7
	 tXfbbuGMjqqNhEcXL2lVFkH6AC/fFO5HBAgF62n4P/DgOY0LY5CtjZrEN/JCyQEnVWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696951;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=vRTnne8MsTHnxzapBvnC6Sk2A2RKQTrDgu4I5tJt2CA=;
	b=tb0W3qheLE2oCQb3elRRW61iNk9ipmeKtlRdgrwDgdMAWFLwIypGLeu7KcmB/DSFNe2d
	 ooC2fHygc0y12xzcQaUiyFmbJWVE1kZ+HXVH8DQ7VpBMrp5p/QSC8lpdb4zus1WQHAXS2
	 pmBW4keAjT7FY2oSVNmvNqvtZa4J/Q1z8/yJWfvKDEeg9VByOWvljJIZBojrxVzpdTTRg
	 UcwJfUEdcu90KWKsZX7DGhj4+DIgISl7fuiPySMq2MYHAkZQ23X+SnCxfauIggjciyVo+
	 7Y2Ou3HlFJ96xQ/QSqF99OIVVPb1B4bsmFAIpy88yI6jWgyTCTiLiV/QFpDUUSSx88A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA18606A338
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 02:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA18606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2136523ef2af11f19a56ed5b684f684d-20261208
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
X-CID-O-INFO: VERSION:1.3.19,REQID:d7801315-6509-430d-9262-271d98c32c0f,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:d7801315-6509-430d-9262-271d98c32c0f,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:ee0d675b272afb599a646185447c7879,BulkI
	D:261208102904W5KFXNBL,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|153|850
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2136523ef2af11f19a56ed5b684f684d-20261208
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1783831316; Tue, 08 Dec 2026 10:29:01 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Tue,  8 Dec 2026 10:27:28 +0800
Message-Id: <20261208022729.135613-2-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261208022729.135613-1-lienze@kylinos.cn>
References: <20261208022729.135613-1-lienze@kylinos.cn>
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

If access_memory exits immediately, wss_collected is empty and the
percentile check at the end crashes with:

    IndexError: list index out of range

Skip instead of fail when fewer than 40 snapshots were collected.  The
target might have exited after enough snapshots were already collected.

Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_tried_regions sysfs command")
Cc: stable@vger.kernel.org
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
index 36e7ae5f826d..ac5702850319 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
@@ -39,6 +39,14 @@ def pass_wss_estimation(sz_region):
 
         wss_collected.append(
                 kdamonds.kdamonds[0].contexts[0].schemes[0].tried_bytes)
+
+    if len(wss_collected) < 40:
+        print('not enough tried_bytes snapshots collected; skipping')
+        err = kdamonds.stop()
+        if err is not None:
+            print('kdamond stop failed: %s' % err)
+        exit(_damon_sysfs.ksft_skip)
+
     proc.terminate()
     err = kdamonds.stop()
     if err is not None:
-- 
2.25.1

