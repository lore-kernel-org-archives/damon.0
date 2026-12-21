Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842075;
	b=Np9ZZjNXksomh7bQbdfwR+kXiXexDqjvGwYIqKqQYjgxM6o2NmAWsJJJH/UAvxydqHg7
	 NKACWJWU7pro1qIyGHYofYTqsP3ehRUYpO169NFt++woNJQYJBmCeAfsLft8Hwb90odnp
	 SCA/BDqJwvGDYcGGbumoc8tTqOpuyRx4qLrBtf8ReOVIHQnak/AljLVr1toZ4yaPSX79M
	 jXWVIZEspsxZuNk0+TI8s4JJuN3tFwrvbJ+Cg9JiukDUgyLlZlPrJghUTUAopkRBFF+lr
	 +vNfVuSaLTe3sS7PYQISIxFAYpOp2c5GreAa5tH/IxEL+BNeLdlUeAmfqkgoclu3OIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842075;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cnz9oo9RAWx0AfPxcYGuiHtyv9mPR/LviMlQksEwVhU=;
	b=IFTHFBnL3x6QhPp6bof/0H3BXRT+bd9Gl5dmNmta+LGRerI+p5OGHvjsYtJE9C+lLSQv
	 6glS5bgMY/hyirYJswXHurVDXI+9+jdMj1Iyl4u+bSs9WUxwcVrOaaoG1g1OpLbka2KV2
	 KwQOYhWVvcwzVA45t06TN0PhKSXNT8ZYUk9ei89JSiMf7k8BhhwUNuyV6Gh0LVTmprjW2
	 wwCHe3x3D5vuarp8TS8TgJCvmrH9ZEjOVZ+8VvLRNLpBWcdIw0GeKxPI0PMUvHhz8mBCn
	 Clx5A7+Mlbr3ToY03vEJVqGDTyFQrq9dPH0ITH81B5tOu/kW7NGYEOo94HNI2qcXReg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912CA606A337
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 08:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 912CA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 541bb85afd1911f19a56ed5b684f684d-20261221
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO
	GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:3dcf516d-74bc-416d-bf0a-b3e161b99d7f,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:3dcf516d-74bc-416d-bf0a-b3e161b99d7f,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:aeca747718f4961b6c7f84af5c751687,BulkI
	D:261221163427RP3W5L0K,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk:ni
	l,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE
	:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 541bb85afd1911f19a56ed5b684f684d-20261221
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1790188552; Mon, 21 Dec 2026 16:34:25 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2] selftests/damon: skip drgn-dependent tests when drgn dump fails
Date: Mon, 21 Dec 2026 16:34:00 +0800
Message-Id: <20261221083400.629876-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

Both sysfs.py and sysfs_no_op_commit_break.py dump DAMON status via
drgn.  They exit with 1 when drgn is not installed or cannot be
executed, which the selftest suite reports as a failure.

An unready test environment does not mean DAMON is broken, so these
tests should skip rather than fail.  Change the dump failure exits to
ksft_skip in both tests.

Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
Tested on 32-bit and 64-bit x86 VMs, both with and without drgn.  Tests
passed with drgn and skipped as expected without it.

Changes in v2:
- Skip on any drgn execution failure instead of adding a drgn_available()
  helper to _damon_sysfs.py, as SJ suggested.

v1: https://lore.kernel.org/all/20261215090246.686895-1-lienze@kylinos.cn/

 tools/testing/selftests/damon/sysfs.py                    | 2 +-
 tools/testing/selftests/damon/sysfs_no_op_commit_break.py | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs.py b/tools/testing/selftests/damon/sysfs.py
index ce54fa21c09f..9c52c179f5c5 100755
--- a/tools/testing/selftests/damon/sysfs.py
+++ b/tools/testing/selftests/damon/sysfs.py
@@ -241,7 +241,7 @@ def assert_ctxs_committed(kdamonds):
     if err is not None:
         print(err)
         kdamonds.stop()
-        exit(1)
+        exit(_damon_sysfs.ksft_skip)
 
     # resume contexts paused for safe state dumping
     for ctx in ctxs_paused_for_dump:
diff --git a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
index 5664f75186ba..7bcce6f0007d 100755
--- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
+++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
@@ -51,7 +51,7 @@ def main():
             dump_damon_status_dict(kdamonds.kdamonds[0].pid)
         if err is not None:
             print('before-commit status dump failed: %s' % err)
-            exit(1)
+            exit(_damon_sysfs.ksft_skip)
 
         kdamonds.kdamonds[0].commit()
 
@@ -59,7 +59,7 @@ def main():
             dump_damon_status_dict(kdamonds.kdamonds[0].pid)
         if err is not None:
             print('after-commit status dump failed: %s' % err)
-            exit(1)
+            exit(_damon_sysfs.ksft_skip)
 
         if before_commit_status != after_commit_status:
             print(f'before: {json.dumps(before_commit_status, indent=2)}')

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.25.1

