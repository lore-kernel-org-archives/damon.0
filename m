Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064326;
	b=JR8+aNdBG89/PP0aH3P0QdsMdiPTKzw5bbcyTxNjAQR3sdVn7eX335CmQiFXqmMKknuO
	 vTSiOiAPVGZoq2KpGCym31Tqs74tD7xrxh4JuRQsMtAbsLgeUjf4ds7sEmlDBNQFHe8aO
	 aVloaGJsH8scjRc3o6RgE28V9cJ+By7PozAyPXucOB9LWt6xP+EPm2+fWx7wGQJ3nqNa/
	 RH3QVVkOmwnWqbKDfMFri5/LASPQwdf98KKh9XAY3hZgMQ3wZZSJYiIiS/dFf7iBTUh5I
	 Um/sf5cWV7q7QC9Gf6Zp/6GBJbx6IgtPMgAifdlXXeNNH+60ZjQY2yc8oDzZmoUZTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064326;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YGcxvcUMSDVQLcIbGymLf9claTmzn5DSWH/efRZSIMc=;
	b=djRMY1QrVjWmAQrNHxHcFQMnNeB60VsLEYAz2duTPsSHN8vfaJtkGl93744aX8jcWoD7
	 R887gZCdwvx2DjhDBYRUzuQMwbs++5gu+NKfmBeqmumeG73qrgy/QRPRHHnp9U19h0LRq
	 H2ZPqOCdzNGg2KJlRfkeGzDfNCt7Efpy0rxdc0CwYmnF+W1Nzk3y1Fu9aHPCHBTcmpnGU
	 oHLqH1fBT+nn58012mpbVsX/LEmVKq6V6A2Pdw/j/C2pnuNY6u+kjAy3i2SuMQsJlM1wA
	 nTJwGd6tSsHZ6AE+ULuyl9xQgKwnkn43MZZARGP0Bb9dtuurLVL+ZQvYNCh+bx3q+Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4855606A327
	for <damon@lists.linux.dev>; Sat, 12 Dec 2026 08:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4855606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 77cb4ca8f60611f19a56ed5b684f684d-20261212
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD
	CIE_GOOD_SPF, GTI_FG_BS, GTI_C_CI, GTI_FG_IT, GTI_RG_INFO
	GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:82f78920-db82-4ad5-a965-9ee9bf67ad49,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:82f78920-db82-4ad5-a965-9ee9bf67ad49,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:dad218ffc1515d02e8256ed6e4aef081,BulkI
	D:261212163150YNHZZJT4,BulkQuantity:0,SF:17|19|66|78|102|127|136|153|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:99|1,File:nil,RT:nil,Bu
	lk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:
	0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 77cb4ca8f60611f19a56ed5b684f684d-20261212
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 121985553; Sat, 12 Dec 2026 16:31:46 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 0/2] selftests/damon: add support for 32-bit systems
Date: Sat, 12 Dec 2026 16:31:24 +0800
Message-ID: <20261212083126.596414-1-lienze@kylinos.cn>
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

The 32-bit overflow fix series [1] needs to be validated on a 32-bit
system.  While reviewing that series and preparing the DAMON selftests
for that run, I found the tests fail to start at all on 32-bit systems:
the size and age maximums are written to sysfs as 2**64 - 1, which
kstrtoul() rejects with -ERANGE.  kdamonds fails to start and the tests
exit.

Make the selftests work on 32-bit systems.  Patch 1 derives the default
size maximum from the native pointer width in _damon_sysfs.py; patch 2
uses the same helper for the age maximum in three callers.

[1] https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/

Enze Li (2):
  selftests/damon/_damon_sysfs: support 32-bit systems for size range
  selftests/damon: support 32-bit systems for access pattern age

 tools/testing/selftests/damon/_damon_sysfs.py               | 4 +++-
 tools/testing/selftests/damon/damos_apply_interval.py       | 6 ++++--
 tools/testing/selftests/damon/damos_quota.py                | 3 ++-
 .../sysfs_update_schemes_tried_regions_wss_estimation.py    | 3 ++-
 4 files changed, 11 insertions(+), 5 deletions(-)


base-commit: 4c0a6ba4032362f1949e83fdf882d2d288379080
-- 
2.53.0

