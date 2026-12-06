Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550796;
	b=xH8KI/q92xF9FLFs5RtLL3zwa1c4qd1ufaQfnNRKjt72Sw+a4MQSnCSnOKmr8ZM2XKXH
	 LK0iaatH40mQ4dozzsqX3feJAlH/R6srm71g+Tjf6TRJ0Wl36TJXO2SWxLdDV7wd6sUqc
	 M0EW7qmDYw47aNAqKt2mdfBQjF5SM6E4jNruc9AQHINEcR8HwYkCXAegDTGTspvC/PNHX
	 SI/PeSJod0EIQcd0ibf8tZfIyUv967NCjXKmybXpwo9zJ4r5etQI/MZaD3OcgAYemgH0C
	 70oL3Qzb9Hxe7scQWsEf7+d1PEl/2596fTKe8R7lg8id+fMSgl8wLjp2zLA9hdRUZJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550796;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ArnpeZzlLCPpRyVoH38V9ORHw2ZSAsmKjomyKnmz3mQ=;
	b=ch4LOXHOKgXvwJhA3SUmjs0hDRHo4Bgasu3J/GHBBumBpLfp+msVRetPpxYRhLYKVtrJ
	 yEF2cp0J3J/4usKGaTLgLc5TAnQYcvYlGDAWOxHpcgb4/PBt58cgvHQnWKg6dzp/Cw4pH
	 tA090i/9TmjMOdBckiFFmdwn1NUkv534CgwCj7wlzrFabgE0RpdaMYhK0gzRsgcODkRHG
	 fn4NczuKhJr0n4oiXTOuDkd0ZFCvsA3B9HHVff0ymYAimZgE/+oFvsJ1SvnmCsbNPoNI8
	 BmDyvjV4oTKrrbd+br1CoqRHwwY/AN5ZjO0THRxhcIAvrMMlsCqnayTUxOW2hG434fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A82606A332
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 09:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A82606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: cc2ef020f15a11f19a56ed5b684f684d-20261206
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1fb47978-8325-49bc-a4c7-677d5cf8c12c,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:1fb47978-8325-49bc-a4c7-677d5cf8c12c,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:f369f2885a904b196c262bf623b275c1,BulkI
	D:261206175253ZMHD7S0T,BulkQuantity:0,SF:17|19|66|78|102|127|153|865|898,T
	C:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cc2ef020f15a11f19a56ed5b684f684d-20261206
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2079958114; Sun, 06 Dec 2026 17:52:50 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 0/2] selftests/damon: handle early access_memory exit
Date: Sun,  6 Dec 2026 17:52:24 +0800
Message-ID: <20261206095226.310682-1-lienze@kylinos.cn>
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

Hi,

Both tests start access_memory and read DAMON data while it runs.  If
the child exits early, they end up reading data that was never filled
in and die with a Python exception.

Make them fail with the child's return code instead.  Two patches, one
per test, since the checks differ: wss_estimation runs access_memory
with 'repeat', so proc.poll() is enough there; damos_apply_interval
expects the child to finish, so it checks whether the scheme stats
were filled instead.

Thanks,
Enze

Enze Li (2):
  selftests/damon/wss_estimation: handle early access_memory exit
  selftests/damon/damos_apply_interval: handle early access_memory exit

 tools/testing/selftests/damon/damos_apply_interval.py     | 7 +++++++
 .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
 2 files changed, 15 insertions(+)


base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
-- 
2.53.0

