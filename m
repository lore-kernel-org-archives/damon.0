Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099238;
	b=ih2Hw9vrwU4iHO2BWeVOGHD9P7JSsA1bYFx/XCMPK/VNQhzcSYIgz9t/+eEDLgUVP5vE
	 nY3M43/8HxPWNv0oPTLDdIsP39GwQ4EcV07DNZgAjU3IP2Q8ZyjeoHiCMw0AYUBXGXkLr
	 VoKM8vOrUNwKoxXdF/P4qCVvoFgouvBzRRQ7+6zP7kyxkggTybLxmTFFF7E+h4CEPIpnJ
	 guaVwznE8uCuSEHKxHq9YFhkL9zrkWPrEiWBxp8Cuoq4H6tgIe7D+PLXVpceHrQDnlVXx
	 Bj605T+TVGr6tCIo8FmIulnxArGiw8PHhtGy2O8zdAdUND3PMbpMpE/9LVoAiMx7+DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099238;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GkDWlNPmYVMwmlEWO2u75lhXZ6aHol2027QpLnpyjcU=;
	b=b1t46q3PKIwPsC2GTrsJ68gDP1dmNJCvD2ZnWqdiLfMpvj4zlKLG7Zope90m/32WSJgq
	 7Sdcpw+PoLc8DU9M5Yrqa5Wm0zY85prAye+u9X7MxfGGaV3t9h953jBPY6n7w1JQ81UQ8
	 8Oct3PdXFoxPF0SJjrhfrynWRpiq5Sy61h9UxlJc1qe80RQPM216fuXova8gfZzedXBk7
	 h+I/ejZ5S5iooQDvCIN9nGUoofTHYEvmDkQPKBk5/mm/octOKljsTSbgA0LAB4Swuktoh
	 8N6shWgCEQ1b9buuNpyBGuGZeYmzYSuZZR8KEgVyYcAEc8C9uVHWg6jte5fnSwarf8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE57606A31A
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 04:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 773ddb4aed3f11f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:19644f38-19cd-4ff9-8b58-b241d8b1dab9,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:19644f38-19cd-4ff9-8b58-b241d8b1dab9,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:25355c08226c82c86b2111488da4e6b3,BulkI
	D:261201122708W5NTO68U,BulkQuantity:0,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 773ddb4aed3f11f19a56ed5b684f684d-20261201
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 242450673; Tue, 01 Dec 2026 12:27:06 +0800
Message-ID: <4d5c39b5-0927-4e43-88d0-674de10b0356@kylinos.cn>
Date: Tue, 1 Dec 2026 12:27:03 +0800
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
Subject: Re: [PATCH 5/7] selftests/damon/damos_apply_interval: remove unused
 variables
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, damon@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-6-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-6-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

I reproduced the flake8 warnings.  Without this patch, running flake8 on
damos_apply_interval.py gives:

8<------------------------------------------------------
damos_apply_interval.py:45:5: F841 local variable 'wss_collected' is assigned to but never used
damos_apply_interval.py:46:5: F841 local variable 'nr_quota_exceeds' is assigned to but never used
----------------------------------------------------->8

On 11/30/26 03:14, SJ Park wrote:
> wss_collected and nr_quota_exceeds in damos_apply_interval.py are
> assigned to but never used.  Remove.
> 
> The issue is found using flake8.
> 
> Signed-off-by: SJ Park <sj@kernel.org>

I also ran the script with this patch applied and it works as expected.

8<------------------------------------------------------
ok 6 selftests: damon: damos_apply_interval.py
# timeout set to 45
# selftests: damon: damos_tried_regions.py
# 50-th percentile nr_regions: 33
----------------------------------------------------->8

LGTM, thank you for cleaning this up.

Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
