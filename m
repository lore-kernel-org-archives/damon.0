Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482793;
	b=FoM+Ct/SLpcirxFLSAd4zXhhvTxZmZuM+Slp7kKn+QmRx+xyWsoqIPhr9vuIUV8CfHKO
	 /JsNJ9xwjBOUo/fwV1OMZYwPGOVnM5HKxRMhFs0b9fwVqgsSwmLY+Qtt7Kc+7W91vnDhR
	 30U6+AbP4BQkXRjwTYV6msxK9+u/xLQw3aBdb54i09LYk5+mvorq+fPv9Bp0rM3Vczj9C
	 WZlNO5kjnJIc31d+BFpEZKXcnlOVeInrMk69R1UVrQtq5/QM0CwebKpoDz7MKUsmsa82Q
	 wmjvh2+IqO0BywAxwehJidg7TxXc7AuTMe23s9p4X7Lp5NiVgbU3UeACNiEK/aVYT+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482793;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OTZGTT6Xw0+d5OduF9j7qPKsD0zJY3VOXfda416kF5Q=;
	b=QLB9ay1+cKusi2B3rJ6Jm/lje17DTNXpYhAHVySbDufUG1nF4KkNYertSf4SsQuJSQcv
	 e5bPaT6LH/jR8YzaIZTNrrELyUBAQGc+yTmOXFepg7omprLSeb4z5xbsQW3WpkKu250Vq
	 AuJtdie4jabIdEAVHuEfhhfL41vG2GYR/teWU72oY1D4oBrQ/3NqsxfTFyMX4Ze7PS0cu
	 Zt2uNhACdpd2GG8OyXS1ATzxKLlePMxtzzm7uAQML8NWOhT/6fYuZts0IKnLrBdzCZsmU
	 ETxG4mOn+uD0BpO8jyEDGhKWn3UxGzPKqd94wBIINXjcscb7y80Hjw2TeH5tc5UD/IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0ED606A32F
	for <damon@lists.linux.dev>; Sat,  5 Dec 2026 14:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0ED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 809211fef0bc11f19a56ed5b684f684d-20261205
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:10e43cd4-0697-4a24-a0ea-1464486bdd0a,IP:20,
	URL:0,TC:0,Content:0,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:0
X-CID-INFO: VERSION:1.3.19,REQID:10e43cd4-0697-4a24-a0ea-1464486bdd0a,IP:20,UR
	L:0,TC:0,Content:0,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:EDM_GE969F26,ACTIO
	N:release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:bd364b5170c254314cfe3404c7e9ad3a,BulkI
	D:261205225945TW9UZHQF,BulkQuantity:0,SF:17|19|66|78|102|127|153|865|898,T
	C:nil,Content:0|15|50|99,EDM:1|-100,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,Q
	S:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,
	ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_AEC,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 809211fef0bc11f19a56ed5b684f684d-20261205
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1326470681; Sat, 05 Dec 2026 22:59:42 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH] selftests/damon/access_memory: disable THP for deterministic access pattern
Date: Sat,  5 Dec 2026 22:59:17 +0800
Message-ID: <20261205145917.875356-1-lienze@kylinos.cn>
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

The WSS estimation selftest always reports zero with a 100% error when
the system runs with THP='always'.  The reason is that DAMON clears the
page table Accessed bits but does not flush the TLB.  If the TLB still
covers the whole workload, the CPU never walks the page table again, so
DAMON sees no accesses at all.

Commit 891d206e27dc ("selftests/damon/wss_estimation: test for up to 160
MiB working set size") tried to fix this by making the workload bigger.
That only works with base pages, though.  With THP='always', khugepage
turns the workload into 2MB pages, so even a big working set fits in
just a few TLB entries.  TLB sizes also differ a lot between CPUs, so
there is no single working set size that works everywhere.

On a 4 vCPU / 8 GB x86_64 VM, the test fails with THP='always':

    50-th percentile error 1.000000 (expect 10485760, result 0)

Setting THP to 'never' makes it pass at 20MB:

    50-th percentile error 0.001758 (expect 20971520, result 20934656)
    75-th percentile error 0.002734 (expect 20971520, result 21028864)

So make the workload itself predictable: turn off THP for access_memory
with prctl(PR_SET_THP_DISABLE).  Then it only uses base pages and DAMON
can see the accesses no matter how the system is configured.  It is a
process-wide setting, so one call before the allocations is enough.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/access_memory.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/damon/access_memory.c b/tools/testing/selftests/damon/access_memory.c
index 567793b11107..9bdd6244b3ba 100644
--- a/tools/testing/selftests/damon/access_memory.c
+++ b/tools/testing/selftests/damon/access_memory.c
@@ -7,6 +7,7 @@
 #include <stdlib.h>
 #include <string.h>
 #include <time.h>
+#include <sys/prctl.h>
 
 enum access_mode {
 	ACCESS_MODE_ONCE,
@@ -37,6 +38,11 @@ int main(int argc, char *argv[])
 	if (argc > 4 && !strcmp(argv[4], "repeat"))
 		mode = ACCESS_MODE_REPEAT;
 
+	if (prctl(PR_SET_THP_DISABLE, 1, 0, 0, 0)) {
+		printf("prctl(PR_SET_THP_DISABLE) failed.\n");
+		return -1;
+	}
+
 	regions = malloc(sizeof(*regions) * nr_regions);
 	for (i = 0; i < nr_regions; i++)
 		regions[i] = malloc(sz_region);

base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
-- 
2.53.0

