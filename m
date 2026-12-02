Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205271;
	b=frcRtpfgdZAyIHmgtYA1RhI2m1QOVmGiFOLt5ABHozWzeSHeKLwKFQOJZkYUDr46OND7
	 k8BnQm6T3719gRcRxEiyM23EzG44M9J/0vgSA08YCjYRHhp6IhmgpoNdvQFuOsuSwjL7o
	 UKeKuTI/YVQhslnp9K4bd9GMW/8fJvJapq0FwN9TCFiE01yu59O7lj2YSIyB9ijRrsI7f
	 3E+5zFuRn5RXgCY1w4YuFoda+m/cXCctenSxGyP6+2DRH10EX9/oj/z48lKj4M9L5Qdts
	 fcuSBs2pzV7DJFM07aq2paa4IDw1eUrlVX3OKTImCBR4hN+p3BVRyiUuL3e/2XEe3xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205271;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=545Yn5AdNcq+q/ZRtltMGqVDyTQ3mwRjM7Hnkyg9J2U=;
	b=TlpW1zEyvF1h8fh/3SkLx4atnKQPh8UMFxMxAhSWmXt+AyRZkyjyIuSFluwQRChGHXH7
	 WT33pm11SdBqqXTbrDkYFURwGL2phnlmyNdnCDnYB/e+9BYYD2xv2T8Vc4PNt9hHSocRa
	 TjdCD4hPKag2wzKtePAxHjsZXeqm5RrM13HLtkk75Kv3QlqQMjPcX7FpvZfz1vrAil7oa
	 nZiLMv5tpMfG1tasF1IQjlY70QwloJUP9cDxhINw7TVpFocrBSwcInJ506UKB8KC/ewQ2
	 v1ZQmophzHvYA1noLZdR+7suLG29hyw1grncgFhWi5maVO4TLz2HJFyPfrL6COThwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1B4606A31A
	for <damon@lists.linux.dev>; Wed,  2 Dec 2026 09:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 58cec410ee3611f19a56ed5b684f684d-20261202
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:f14da8b1-64ec-48f4-a6a5-bbcb2c7bc4bc,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:3,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:13
X-CID-INFO: VERSION:1.3.19,REQID:f14da8b1-64ec-48f4-a6a5-bbcb2c7bc4bc,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:3,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:13
X-CID-META: VersionHash:7db8b62,CLOUDID:de5edece0448d27ad27b213566222d37,BulkI
	D:261202171206YPWWFIXA,BulkQuantity:2,SF:17|19|38|66|78|81|82|83|102|127|1
	53|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bu
	lk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0
	,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 58cec410ee3611f19a56ed5b684f684d-20261202
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 274328150; Wed, 02 Dec 2026 17:54:21 +0800
Message-ID: <86ff5b78-f165-40e7-b748-536ab49dd4b3@kylinos.cn>
Date: Wed, 2 Dec 2026 17:54:08 +0800
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/7] mm/damon/vaddr: implement sz_filter_passed for
 migrate_{hot,cold} action
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-4-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-4-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

I came up with an idea: now that vaddr migrate reports sz_filter_passed,
how about adding a selftest for it?  I don't know if this is worth
testing, but I'd be happy to write it if you think so.

Thanks,
Enze
