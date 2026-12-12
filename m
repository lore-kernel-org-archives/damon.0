Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064326;
	b=vxhmnwHxfP9D5alcrerv6xEFDRkiV9KMe/JhdOQxQSKnGst8RL63dUWNmhrmdpQxvwpf
	 n0bQysBEqHKoSP2G9RHDV6mzBsPvrf17OpLIU25McVMYPQFG9O0XV16oxxpEiaBYgIUb5
	 n2YYPcG8CyrsKjOueiHU+ZELB5+C/7vvDklkj73/pTlSbHvgygPG+5hjN8js6Z2B56SFi
	 Y0RUl06SbdPVejKdAWzx3yNz/7jxRwqyN6qYR1EikBIoKlrSPNUpRN4s2Njfy9jtpmwm7
	 RRX+Mf3fSt+23aklSLzFojuR07n/hQ4cNIF6o4SzbRI2r0MkCU8L2q7jjMG/bRRb+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064326;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=oWLx7kKFsL+1jDxQgzjZGF6EZSe5GYE8A4v/CTVemWY=;
	b=yr4z5MKQsyPJx5nIEZhjQjFWL/5t5wotHubfdTsvkz50W53q8owsdsAianeV1yTm5mN7
	 LvNk1VCHo2xoMAJTg0TSOh/y6J3RGSEBWMwpM19kc3ZdFZyHM4pCL1pKrJ97dlAZaTfjd
	 SS/KVAVU4qJwUXG8AGdjUZr9S5etsaAjuBQCxAQ3KDbfv9FJ1zJRWBfK6LS4d+mdGZr3n
	 fOhaveyUBFfUH6quaW3Bj2OBircdWGMlgrhpESyol5MAcgILb3JulkIZ4DgFXy7PXq8Yf
	 nDmxEmAHNcKnqUAnC5FJGqHw1mIm84MNmbFQ2TKt+T8V5dJnZdPlpmf73MZV9qQ+fUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD0A606A31A
	for <damon@lists.linux.dev>; Sat, 12 Dec 2026 08:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCD0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 7833f60ef60611f19a56ed5b684f684d-20261212
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1fac8b46-9cb6-485f-9d36-a3b39396d9c5,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:1fac8b46-9cb6-485f-9d36-a3b39396d9c5,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:cebefaea9609bab7208e46720d3e1495,BulkI
	D:261212163150BJX9S8TI,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|136|153
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil,RT:nil
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7833f60ef60611f19a56ed5b684f684d-20261212
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 346370681; Sat, 12 Dec 2026 16:31:47 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 2/2] selftests/damon: support 32-bit systems for access pattern age
Date: Sat, 12 Dec 2026 16:31:26 +0800
Message-ID: <20261212083126.596414-3-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212083126.596414-1-lienze@kylinos.cn>
References: <20261212083126.596414-1-lienze@kylinos.cn>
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

Use _damon_sysfs.native_bit_width for the age maximum, as done for the
size maximum.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/damos_apply_interval.py       | 6 ++++--
 tools/testing/selftests/damon/damos_quota.py                | 3 ++-
 .../sysfs_update_schemes_tried_regions_wss_estimation.py    | 3 ++-
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0ad110be0fb9..b8f0c065abb2 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -23,14 +23,16 @@ def main():
                     _damon_sysfs.Damos(
                         access_pattern=_damon_sysfs.DamosAccessPattern(
                             # >= 25% access rate, >= 200ms age
-                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                            nr_accesses=[5, 20],
+                            age=[2, 2**_damon_sysfs.native_bit_width - 1]),
                         # aggregation interval (100 ms) is used
                         apply_interval_us=0),
                     # use 10ms apply interval
                     _damon_sysfs.Damos(
                         access_pattern=_damon_sysfs.DamosAccessPattern(
                             # >= 25% access rate, >= 200ms age
-                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                            nr_accesses=[5, 20],
+                            age=[2, 2**_damon_sysfs.native_bit_width - 1]),
                         # explicitly set 10 ms apply interval
                         apply_interval_us=10 * 1000)
                     ] # schemes
diff --git a/tools/testing/selftests/damon/damos_quota.py b/tools/testing/selftests/damon/damos_quota.py
index bdfd22f00079..4e8746a5d382 100755
--- a/tools/testing/selftests/damon/damos_quota.py
+++ b/tools/testing/selftests/damon/damos_quota.py
@@ -24,7 +24,8 @@ def main():
                 schemes=[_damon_sysfs.Damos(
                     access_pattern=_damon_sysfs.DamosAccessPattern(
                         # >= 25% access rate, >= 200ms age
-                        nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                        nr_accesses=[5, 20],
+                        age=[2, 2**_damon_sysfs.native_bit_width - 1]),
                     quota=_damon_sysfs.DamosQuota(
                         sz=sz_quota, reset_interval_ms=quota_reset_interval)
                     )] # schemes
diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
index 36e7ae5f826d..f5a770f8212b 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
@@ -20,7 +20,8 @@ def pass_wss_estimation(sz_region):
                 schemes=[_damon_sysfs.Damos(
                     access_pattern=_damon_sysfs.DamosAccessPattern(
                         # >= 25% access rate, >= 200ms age
-                        nr_accesses=[5, 20], age=[2, 2**64 - 1]))] # schemes
+                        nr_accesses=[5, 20],
+                        age=[2, 2**_damon_sysfs.native_bit_width - 1]))] # schemes
                 )] # contexts
             )]) # kdamonds
 
-- 
2.53.0

