Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996322;
	b=B/yxmJ0nqEdnvC4c2sSDAh0m0KstILa6sGNTFArYywm4SDkG/jyX4XtcmGufx2cSUnFP
	 d0b/NSifl1aWWGrXO72l54pXkkHAKFPX6fVmkzQcFBTwlkLDd5He/UhpX7IjZYwPru6b0
	 GMbIWvcwrVqsMfR1AlzaR9zzo/pnf0Bh+0gJ7LEG3ZLgwdOI1Bcsc3Htc8qTvYnXe2a4m
	 PtAoTOv9MKrM9RlbWP1GYeHA5t4chM7BnRtG9VN/nJT2ICi4rM9t7Is3Jau+TvJ2PZWi4
	 ZIN5DCiOlEWM4P7HGc87H32HqKUEmFk+Zz1FF4NzQ122NJ/9TYsRpaFLFTHehVj+AOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996322;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ePT5ZtYu8w9GOKwtnqhDOHiKqVBktJ6J7km8JkyzBCc=;
	b=GU6PC/kNlzFySQrmzqmU2YdP87EE9ukmp8JCquvNlJABOWVnpTl4tton1Mm9E/O9pnPU
	 tYy88mdrodjpOw9HS3gmzTr224QWWSf23rB4QDCMYuIn6V9Yj3cIn275OJWREQjt0kq6K
	 GlQBcs0+DWMmonIR7uwFwZK0K9spyd9NCmoq65BTgReDaRr0061VlYXale1+B9ioI8Fry
	 MnkXHJybTqMNyEXp4iAyfFmVc0VPG310rmfyU/PyVRb19U8b/3mVgL6pbuDPz6a4UTHNJ
	 WagQsEiHytduhvpaHzto642ylsOslkPRfsupHJ6asJAF26jlQ5VVua7TelpzWetg4Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4D7606A31D
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 13:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2814c9e4f56811f19a56ed5b684f684d-20261211
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD
	CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD
	ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5cac29cf-0785-418f-866c-44c636823045,IP:20,
	URL:0,TC:0,Content:0,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:0
X-CID-INFO: VERSION:1.3.19,REQID:5cac29cf-0785-418f-866c-44c636823045,IP:20,UR
	L:0,TC:0,Content:0,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:EDM_GE969F26,ACTIO
	N:release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:cb825b0e6b6be7244b751fa843a929f0,BulkI
	D:2612112138363QE87CL8,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|865|89
	8,TC:nil,Content:0|15|50|99,EDM:1|-100,IP:-2,URL:99|1,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_AEC,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,
	TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2814c9e4f56811f19a56ed5b684f684d-20261211
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1843662245; Fri, 11 Dec 2026 21:38:32 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	jm5905938@gmail.com
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2] mm/damon/core: add kernel-doc for damon_set_target_pid()
Date: Fri, 11 Dec 2026 21:37:50 +0800
Message-ID: <20261211133750.62094-1-lienze@kylinos.cn>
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

damon_set_target_pid() has only a one-line comment that does not
describe its parameters, its return value, or the ownership of the
struct pid reference it takes.

Convert the comment to kernel-doc and document those.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
Changes in v2:
 - Drop the code change; document the constraint instead.
 - Link to v1: https://lore.kernel.org/all/20261206061915.294783-1-lienze@kylinos.cn/

 mm/damon/core.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..38e80818570d 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -867,8 +867,17 @@ void damon_add_target(struct damon_ctx *ctx, struct damon_target *t)
 	list_add_tail(&t->list, &ctx->adaptive_targets);
 }
 
-/*
- * Assign the struct pid of the given pid number to the given target.
+/**
+ * damon_set_target_pid() - Assign a struct pid to a monitoring target.
+ * @t:		The monitoring target to set the pid.
+ * @pid:	The pid number of the monitoring target process.
+ *
+ * This function finds the struct pid for @pid and assigns it to @t.  @t
+ * must be a newly created target that has no struct pid assigned yet,
+ * and hence this function must be called only once for a target.  The
+ * t->pid reference will be released by cleanup_target().
+ *
+ * Return: 0 on success, negative error code otherwise.
  */
 int damon_set_target_pid(struct damon_target *t, int pid)
 {

base-commit: 4c0a6ba4032362f1949e83fdf882d2d288379080
-- 
2.56.1

