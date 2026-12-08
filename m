Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696950;
	b=acy4s0uagjugOevB7XIpol9vbBZHphPphWbIXm0bXMuTwzYg/bMiY3wv2q346oAvcjQE
	 TbpftBEJVd74eeP9j8SUirbS0xUECms2qJamQXidnFMC+dZaLTVMG/Ij/FIJHOkSor5Le
	 z942OQz7PDon97z2BdWcCBivXXdJgzfWOSziEDfZdr2+FLRN/UNfokeTxCfM93k/Vjd6O
	 sr1xVGB8wQ15p/wEI00UvQRK4kiR9R6H0WmEo21cZiw+r6EmnmnCONLzkt4fFyXXcB8Wo
	 9tlwxdR5e62dI2sdGnxzc9He7Hv2ePmd95u24L+lPxadV6kUxb48w9pSh0Y/SiGq0oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696950;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JJX90IiB1FGYjSTP9bJvfBCQSCIhCEzqoC9DCKvqGnc=;
	b=jsViDlnv/cb6ycjYr+CcbhK2bHgadwlYGVXNa0R0LiN7je8RVGtXBKbde6UgPgnyGXWO
	 xmFC0FCWnKyz9NGDJry6u+Upkz+XlxOo9VRUorl6sWMOg5w800FArxCptxO7YdG4hFEIh
	 wrmRdwHEuunWBipm/4GjQ+9XPPQtdH1C0KwJE1Awg85qNE2DJWjI2V7N43ty4Z4BC4v1/
	 kT3OoEsxf4G8ik+izgG9yux+wmBoYqUbNdIkRFh3cV5C2+Rz2VNTQeoaamg48KwFy1Eav
	 f/0j9zIFFgoQFC7MqVytVvKSW5n/v0AinZwKQlbTzzQkja6B7rWeo62m4GsyZlOBAEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1682606A330
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 02:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1682606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 21101362f2af11f19a56ed5b684f684d-20261208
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
X-CID-O-INFO: VERSION:1.3.19,REQID:58b49d23-30d7-4f62-9e58-9f95bdf30bf8,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:58b49d23-30d7-4f62-9e58-9f95bdf30bf8,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:d96a892eac95899219e59a05850d4e54,BulkI
	D:261208102904MTD9LRFB,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk:ni
	l,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE
	:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 21101362f2af11f19a56ed5b684f684d-20261208
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 211708474; Tue, 08 Dec 2026 10:29:01 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2 0/2] selftests/damon: handle early access_memory exit
Date: Tue,  8 Dec 2026 10:27:27 +0800
Message-Id: <20261208022729.135613-1-lienze@kylinos.cn>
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

Hi,

Both tests start access_memory and read DAMON data while it runs.  If
the child exits early, they end up reading data that was never filled
in and die with a Python exception.

The v1 made them fail with the child's return code.  However, SJ
pointed out that an early exit of the target does not mean DAMON is
broken, so skip instead.

Two patches, one per test, since the checks differ: wss_estimation runs
access_memory with 'repeat', so counting the collected snapshots is enough
there; damos_apply_interval expects the child to finish, so it checks
whether the scheme stats were filled instead.

Thanks,
Enze

Changes in v2 [1]:
- wss_estimation: count the collected snapshots rather than checking
  proc.poll(), so that a target which exited after enough snapshots
  were collected is not skipped.
- damos_apply_interval: check the stats fields of both schemes, and
  reword the message.
- Use kdamonds.stop() and the kselftest skip exit code.
- Cc: stable@vger.kernel.org

[1] https://lore.kernel.org/all/20261206095226.310682-1-lienze@kylinos.cn/

Enze Li (2):
  selftests/damon/wss_estimation: handle early access_memory exit
  selftests/damon/damos_apply_interval: handle early access_memory exit

 tools/testing/selftests/damon/damos_apply_interval.py     | 3 +++
 .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
 2 files changed, 11 insertions(+)


base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
-- 
2.25.1

