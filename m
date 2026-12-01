Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106653;
	b=EnrH8jhGZ01Zsd8zTdc9HAg7lyqVPMUajPzPkTGlhdZczc1zIeww8Y4N9T8DCZuQ28V6
	 E+FX/ZXz4IEBPs27WP1LL4Gr6w0LULUqenmA9O2k21gwhZIdn5F4uRSWQy5AWAIsaiHQG
	 VqhUMp3ajddBivNg00h4X3TmvIrDA/niOIbVTSahrniHBolMf4FQ05XHFhYQfxUAaz78S
	 2P9EvrmeosNduhzOapNnsrsIS5cbICuNQH5s3YdUmfmMQuh+qK2tbxJMqioA3MIS1GD5u
	 cLXtEyHdwAj3hPAsrIk8jIJLVxMfrlDHkFbSbgeNkjkksJ1xELRg8hT3w68t1JOoH9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106653;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1NsCUpW20xyoXBfGAmWFOY58aFqmCD90lroK20z3D4M=;
	b=K/A7v1FEUqoW0wWw2k7Kqqx5ixFEzb+OPQcjmy+uZVdxeF786lg3bUALOveCyXagS7Ze
	 JSH4a0eAXUinlfnT3ztgQ4Omy9B/8sB0+sTkui7nZ6oFXnfGxRY8x36qLeudtpbZHdMHP
	 ODfS5Om+/0mpk7DAki15JQFaDm0hRXWZBb2YMnIJdW46j0R0zHHDnOkt2RJ7n4qVPwpLS
	 78SKerW7KTT+aeAvFNnnJvs+wufEaXI6gNZ/Ua13/Y7iWpwt3dSWQPzYUH9a4QozJ6yj+
	 djUg5CBLhcGLapeJJi0ebZqjEULbnqdHYiAiScU82Z/vgNNpPynAT6ce8m3WzbQ7F1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F6A606A31A
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 06:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: b9f504f2ed5011f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:fa2ca527-5907-44e7-8dac-6f06ede0805d,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:fa2ca527-5907-44e7-8dac-6f06ede0805d,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:f0883320ed94a3c9e18f1571f7a9c61a,BulkI
	D:2611301735206A8U937O,BulkQuantity:3,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:
	nil,RT:nil,Bulk:41,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:
	0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b9f504f2ed5011f19a56ed5b684f684d-20261201
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1388023552; Tue, 01 Dec 2026 14:30:39 +0800
Message-ID: <65107f9c-04ef-4332-902b-0645f0727ab4@kylinos.cn>
Date: Tue, 1 Dec 2026 14:30:37 +0800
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
Subject: Re: [PATCH 4/7] mm/damon/sysfs-schemes: drop redundant and racy zero
 target_value check
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-5-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-5-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 03:14, SJ Park wrote:
> DAMON sysfs interface disallowed zero target_value because it could
> result in divide-by-zero in damos_quota_store().  Because similar checks
> were duplicated to other DAMON API callers, a patch series that starts
> with commit 610c4438fb66 ("mm/damon/core: error
> damos_commit_quota_goal() for zero target_value") added a same check in
> the core layer central parameters, and dropped redundant checks in
> DAMON_LRU_SORT and DAMON_SAMPLIE_MTIER.  It forgot to drop that in the
> DAMON sysfs interface.
> 
> Now the zero target_value check in DAMON sysfs interface is only
> redundant.  Further, it has a time-of-check to time-of-use (toctou) race
> with target_value_store().  It can confuse readers to believe [1] the
> division-by-zero can still happen.  Drop the redundant and racy check.
> 
> [1] https://lore.kernel.org/20261021005234.94107-1-sj@kernel.org
> 
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
