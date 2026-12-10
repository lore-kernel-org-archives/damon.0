Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868791;
	b=oH9RFfmfIet+T2hlJUV2IyeiDrrzN8U1wFdWMQ1P7Z5Xy+LHxuj1RhV+D6hCcKnoRBZ3
	 ipU13wGv0pwrDqBwOs8t6LAHPDGF2SUyxLOIKw2YEwAvbLZ07r/wR4bM76zP5xkwjTd1h
	 RbhUQlTZaefRae69cBCcjgitl5EoWyPR2lVoA+sISqnk4SrC4pbE2aQqHPvdKXb/6VgPp
	 /+nHZIyWGZ+3COGQEbz51Fuyx9BnQ4JWvgv/eesAHsKlySBKGCYrqZm3vy4xVp0hdDKWP
	 K6xKi1Pur0HaVkyDenx20muqsRpTtVbCDx9uDCXgAvNufJHdPsmmr7LojUIAl6aBIfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868791;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bCqnSvLfp0I/XcPAESDmv5blV+tG1dcs9ujtG2Jnyfs=;
	b=WF/a82ytlzKclSk4oGENe2jd6JvHzeICRcgVOt8doOOku7H3lvX20NL9F84Uhr2/ntsW
	 9Y8dAjEY89V2jCsshMcmSogZ60mKs5iVC9vKqvDuIso6PuqeYrvf10RtMZ9D2xg4O1oaI
	 xi53yO/TStdYRXy4yjCK41CtwI5Tw13Va9HdqyVvukSvlryrqaagxxFmlG7oZLCDkzDi0
	 QJ420CuCVeR8cEypNjeX4eDkqyeTKUwSp1atfsCosCvDtX3Jb9rwiMIVh5YkBO3Lm/PGs
	 wOlrPWTAs6WMzuc4a647gidAZ1YkQmOFV9s6jPuo5T/l4prdIDLGK1Sj5I92pbW5P3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B171606A325
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 02:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B171606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 3b2685c4f43f11f19a56ed5b684f684d-20261210
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_FG_IT
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:d4cceb7b-9eb2-4561-9ee0-9ba1fcefd10f,IP:10,
	URL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-15
X-CID-INFO: VERSION:1.3.19,REQID:d4cceb7b-9eb2-4561-9ee0-9ba1fcefd10f,IP:10,UR
	L:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-15
X-CID-META: VersionHash:7db8b62,CLOUDID:09ec986e376244e36b08b0db2e342033,BulkI
	D:261210101306D5PNP1DL,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk:ni
	l,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE
	:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b2685c4f43f11f19a56ed5b684f684d-20261210
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1126355805; Thu, 10 Dec 2026 10:13:03 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v3 0/2] selftests/damon: handle early access_memory exit
Date: Thu, 10 Dec 2026 10:12:04 +0800
Message-Id: <20261210021206.112209-1-lienze@kylinos.cn>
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

Changes in v3 [1]:
- wss_estimation: move the len(wss_collected) < 40 check below
  proc.terminate() and the existing kdamonds.stop() check, so that a
  stop failure is still reported as a failure and the cleanup is not
  duplicated.
- wss_estimation: keep Fixes: b5906f5f7359 as-is, since the out of index
  access crash can happen before 57525e596bdb.
- damos_apply_interval: replace any() with a plain for loop, as SJ
  suggested.

Changes in v2 [2]:
- wss_estimation: count the collected snapshots rather than checking
  proc.poll(), so that a target which exited after enough snapshots
  were collected is not skipped.
- damos_apply_interval: check the stats fields of both schemes, and
  reword the message.
- Use kdamonds.stop() and the kselftest skip exit code.
- Cc: stable@vger.kernel.org

[1] https://lore.kernel.org/all/20261208022729.135613-1-lienze@kylinos.cn/
[2] https://lore.kernel.org/all/20261206095226.310682-1-lienze@kylinos.cn/

Enze Li (2):
  selftests/damon/wss_estimation: handle early access_memory exit
  selftests/damon/damos_apply_interval: handle early access_memory exit

 tools/testing/selftests/damon/damos_apply_interval.py         | 4 ++++
 .../sysfs_update_schemes_tried_regions_wss_estimation.py      | 3 +++
 2 files changed, 7 insertions(+)


base-commit: 74c1390e0574681adae307a67dbdb867a5ebda47
-- 
2.25.1

