Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325424;
	b=CZEJAFibgD/52rEzvi2SgfH7Mb6cNiDsCCCA3X90ZWVUMoe+agaWsSNGkTAAFwTcoEOx
	 H+VXaZ905uNdJsiAioqqMhVQOtc8BfhJXpUSf0o8+T4ER7Egk+20khOPUou2VLTsyHJzn
	 oq/FQ2tjiI4Vrpm5e6T31yZr45Bd02U+j6SNZBdgbfQBYKld2YgDe+//HAU/QGW/UCRo1
	 dWSlhCZPpRJ3M9hNUGcbiKxPrSViwQdCNl4QsnmM4KazA+mD2zse+tY1QD9AV1spkLRa8
	 /YczJyNUb6JWItQvWpOAdyKQSwVmj/Qx4jJ/9hQalvxePLRgzxse0nTMjhCc+WsUhMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325424;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0cO56l0L95fd+/54vuLO2NsiE0/RAc1J5J7tMEXcIxE=;
	b=r54g1X2JN/woqGy5aCPaH0XkwKT9ZOXFnXi6H5Hjfx+ljLxfJJ6M0XgCZ70J3bg8Fm7/
	 hDvXey/TFukSUOCxMffYjzykSc4OdvE4M41hDQr5Xi3qoOmXjpbvZClvdVEPCH60ttBTy
	 BvpNPJcckDuCqB25GUa8s3IcfcVBBJ1ZnwZ+D8Wxk35ijJFnb5hWg4DMKt95XEGRqgmYf
	 8iZHqIZijnTm3mUEMzaqthBmtQFDQ1yF+rzuNwDWJSUGHiBILGflozjqJY15N/GLciQH+
	 AiJbwwRd8/H70HajYeBQ9r1qwApPIdW7H5/pi5qsBIX3cRi2rOccs++j5L1Bh10+sCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E03606A31D
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 09:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 63ea97aef86611f19a56ed5b684f684d-20261215
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SN_TRUSTED
	SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD
	CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD
	ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:f92c22c7-c1b2-4b91-997d-680a6965baf6,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:f92c22c7-c1b2-4b91-997d-680a6965baf6,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:e7f1bfbf2efb8dd7a17e5411a49a772e,BulkI
	D:2612151703314MWYSRDB,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,Q
	S:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,
	ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 63ea97aef86611f19a56ed5b684f684d-20261215
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1426590511; Tue, 15 Dec 2026 17:03:27 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is missing
Date: Tue, 15 Dec 2026 17:02:46 +0800
Message-Id: <20261215090246.686895-1-lienze@kylinos.cn>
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

Both sysfs.py and sysfs_no_op_commit_break.py call drgn to dump DAMON
status.  When drgn is not installed, they exit with 1, making the
selftest suite report a failure for a missing dependency.

An unready test environment does not mean DAMON is broken, so these
tests should skip rather than fail.

Move the 'which drgn' check open-coded in both dump_damon_status_dict()
helpers into drgn_available() in _damon_sysfs.py, and call it from both
tests before the dump.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
Tested on 32-bit and 64-bit x86 VMs, both with and without drgn.  Tests
passed with drgn and skipped as expected without it.


 tools/testing/selftests/damon/_damon_sysfs.py            | 8 ++++++++
 tools/testing/selftests/damon/sysfs.py                   | 9 +++++----
 .../testing/selftests/damon/sysfs_no_op_commit_break.py  | 9 +++++----
 3 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/damon/_damon_sysfs.py b/tools/testing/selftests/damon/_damon_sysfs.py
index e7095c336524..432c8c8823f0 100644
--- a/tools/testing/selftests/damon/_damon_sysfs.py
+++ b/tools/testing/selftests/damon/_damon_sysfs.py
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 
 import os
+import subprocess
 
 ksft_skip=4
 
@@ -19,6 +20,13 @@ if not os.path.exists(sysfs_root):
     print('Seems DAMON disabled?')
     exit(ksft_skip)
 
+def drgn_available():
+    try:
+        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
+    except:
+        return False
+    return True
+
 def write_file(path, string):
     "Returns error string if failed, or None otherwise"
     string = '%s' % string
diff --git a/tools/testing/selftests/damon/sysfs.py b/tools/testing/selftests/damon/sysfs.py
index ce54fa21c09f..1e68f0e193f4 100755
--- a/tools/testing/selftests/damon/sysfs.py
+++ b/tools/testing/selftests/damon/sysfs.py
@@ -8,10 +8,6 @@ import subprocess
 import _damon_sysfs
 
 def dump_damon_status_dict(pid):
-    try:
-        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
-    except:
-        return None, 'drgn not found'
     file_dir = os.path.dirname(os.path.abspath(__file__))
     dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
     rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
@@ -237,6 +233,11 @@ def assert_ctxs_committed(kdamonds):
                 kdamonds.stop()
                 exit(1)
 
+    if _damon_sysfs.drgn_available() == False:
+        print('drgn not found')
+        kdamonds.stop()
+        exit(_damon_sysfs.ksft_skip)
+
     status, err = dump_damon_status_dict(kdamonds.kdamonds[0].pid)
     if err is not None:
         print(err)
diff --git a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
index 5664f75186ba..90c9dff89201 100755
--- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
+++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
@@ -8,10 +8,6 @@ import subprocess
 import _damon_sysfs
 
 def dump_damon_status_dict(pid):
-    try:
-        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
-    except:
-        return None, 'drgn not found'
     file_dir = os.path.dirname(os.path.abspath(__file__))
     dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
     rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
@@ -46,6 +42,11 @@ def main():
         print('kdamond start failed: %s' % err)
         exit(1)
 
+    if _damon_sysfs.drgn_available() == False:
+        print('drgn not found')
+        kdamonds.stop()
+        exit(_damon_sysfs.ksft_skip)
+
     try:
         before_commit_status, err = \
             dump_damon_status_dict(kdamonds.kdamonds[0].pid)

base-commit: 36e685bf4b491d62b70ec301f5c659edb38b128e
-- 
2.25.1

