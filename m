Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236544;
	b=2DoMyzuFHaFNOwhk0ibIJNgfiJWF+AGGpSfzR0V/3/Tlo66JSnQUOXS5y279d01TBMxt
	 hS3JvVffnxbRBR729/7F6dWCzUbyvLpcBvx47a9EtPJedAb2sR2L2tk+EAq4W22TeXCB6
	 nDpDkFmMchZMGeZxGXVrpPaqv1QVUwsROroF2R3Uowqt94htxAcwIWnvW7t47X96qGmht
	 rNvIt9PiPNc8qEbiIdhyPN7jrYNxvoOoNfThtmJvSDZxWhtJ3SUKzI+d9+LWXd7ew7sE5
	 II7nBgewfcpdN5Cohgi5HvFfpTunZCdqQDuEcMjcxj1GICIR9WDgYyOFlFha8ZAbJnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236544;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uSytIuqXyjfE7J2AVL2FVN+GcQv4fuZdC+cDbRyzRw0=;
	b=tsqlooIFRof/Rrar6z3u71zMfBytG1Cd6T2fFL/WaynF2UX2bEzmg3WZ0Dhgpb4Kuw4G
	 9feKkUP+ty/o5fItkl0iWezPXHNn5/kd7ofi7Eo4Xf4jaQ8QLuLFus4Ovt2/zObtdc6Zg
	 HuDWNStJvBFK8iScYckD0AB9i+2/ZsjNHz0HrIhl1KmKn5EDaqOqt7plTVaDo5xeZvKFT
	 Qu+pcchxXOXJrH/Pg8f9TVpnXBD3qvGue94BY0lnOs2KqrcDKsGuf6SpeJ4ncaFNcfIgi
	 /FjrVpyG0mDadzLCP6sjZ5zAa2LJtfa9WN97DgsIoqbXiVhhSVPDlGnnLDYrJ+IdvLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E99606A32F
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11E99606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 77c6f102f79711f19a56ed5b684f684d-20261214
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:e53bf522-0af0-4f8d-92ba-631ce5417169,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:e53bf522-0af0-4f8d-92ba-631ce5417169,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:9248b8742eaf89a2f40a9312aa8ebf42,BulkI
	D:261213010636U1ZA5HPQ,BulkQuantity:2,SF:17|19|64|66|78|80|81|82|83|102|12
	7|136|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:99|1
	,File:nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:N
	O,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 77c6f102f79711f19a56ed5b684f684d-20261214
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 931029242; Mon, 14 Dec 2026 16:22:14 +0800
Message-ID: <4cf65a09-5e3b-4082-89e4-06549436ac27@kylinos.cn>
Date: Mon, 14 Dec 2026 16:21:52 +0800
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
Subject: Re: [PATCH 0/2] selftests/damon: add support for 32-bit systems
To: SJ Park <sj@kernel.org>
Cc: shuah@kernel.org, damon@lists.linux.dev, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
References: <20261212170620.159667-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261212170620.159667-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

On Sat, Dec 12 2026 at 9:06:20 AM -0800, SJ Park wrote:
> Hello Enze,
> 
> On Sat, 12 Dec 2026 16:31:24 +0800 Enze Li <lienze@kylinos.cn> wrote:
[...]
> 
> Looks good overall but I left a few comments for minor things.  Please address
> those.
> 
[...]

Thank you for the review.  All comments are addressed in v2 [1],
including the ulong_max conversion and the Fixes tags.

[1] https://lore.kernel.org/all/20261214081531.501398-1-lienze@kylinos.cn/

Thanks,
Enze
