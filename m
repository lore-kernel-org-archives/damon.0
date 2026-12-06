Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538008;
	b=30Bh8l8t5cxJN1iAPevBlPiwkeaT4UVM9HMr3qDGjk5PVQI+0Gu7/fhLGqYNHlB4YHP7
	 OYBDW98UMIxSF/cZQUUv+/gyIvGFbwP5eriYYNvyB34vGnx5W+C4Ycwluyk0IAlffwzYV
	 6kNuIhzysZiCCa8BpUGT6ce0IRORv8SuPlSLQ1tx+NAVGdXZLqmV8VkcSJ+ENRFxTmsSw
	 jQB+VgPUwSx4Hj2yBPxIFi58xPksLEKQMVbbRpyyNUZDGaNekqFixFGMFEGYnT+XG/oCZ
	 JQ3Lmb1WC4Vjcks/5OCNFmNxmfRO4cGzaylQStMW+9+rZ/KwDA21TDIeORcJwaReEMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538008;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jd6ONANFYUF266xa0SmU8eEj1AwmQiyJpLlmog8bWzw=;
	b=Zhuxw+EdaRpdLyjSFvTVzqepcxvqsvTZkTnSVeRAP3TeXWbO9M2uo1slXZ6TPHe73gN3
	 OSFjqiKhFwO0y3U0fCWGLrcI5b9QZ6f381h8PWhweVe0oeaqJCoHzh7Ge7Ulch2JSicIn
	 nBbDqA94nSIxT6d+nwV+2YQk7eFi92+exCML1j2WhT6JWxpxRnEAEzOzcZqtQL8OxK9Ws
	 UM1wUDvRDMFNQIRVzyvVUrfRJEsQAiuE+PewDHY/K7nQ1IwYqXbDltVShxZsyqeOzl0fT
	 dRp3gy6kIjfkXRrsyEE1b8fH5/Jk4bzEKhA6Ohy01i+UsWG1OiusP4rEeD6gwwHCSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB24606A31F
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 06:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0bc1a89af13d11f19a56ed5b684f684d-20261206
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:28e5a830-d806-4bf0-936d-3b98199ad8c1,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:28e5a830-d806-4bf0-936d-3b98199ad8c1,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:9fcce8b9aaa9c6728709569ee8f75679,BulkI
	D:2612061419569KL6JSBK,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|865|89
	8,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0bc1a89af13d11f19a56ed5b684f684d-20261206
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1967303307; Sun, 06 Dec 2026 14:19:51 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH] mm/damon/core: fix pid reference leak in damon_set_target_pid()
Date: Sun,  6 Dec 2026 14:19:15 +0800
Message-ID: <20261206061915.294783-1-lienze@kylinos.cn>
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

damon_set_target_pid() overwrites t->pid with a fresh find_get_pid()
reference without putting the old one, so calling it twice on the
same target leaks a struct pid.  On failure it also clears t->pid
while the old reference leaks.

No in-tree caller hits this today, since everyone calls it once on a
freshly created target.  But as a general API it shouldn't rely on
that.  Fix it by putting the old pid back before installing the new
one, and leaving t->pid untouched when find_get_pid() fails.

Fixes: ee5a5b0a2813 ("mm/damon/core: introduce damon_set_target_pid()")
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 mm/damon/core.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 6dfa31cd2207..c04c9656193e 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -872,9 +872,15 @@ void damon_add_target(struct damon_ctx *ctx, struct damon_target *t)
  */
 int damon_set_target_pid(struct damon_target *t, int pid)
 {
-	t->pid = find_get_pid(pid);
-	if (!t->pid)
+	struct pid *npid = find_get_pid(pid);
+
+	if (!npid)
 		return -EINVAL;
+
+	if (t->pid)
+		put_pid(t->pid);
+	t->pid = npid;
+
 	return 0;
 }
 

base-commit: 43e4338eed2ded03cb7ef3f0652eb703ca32af44
-- 
2.53.0

