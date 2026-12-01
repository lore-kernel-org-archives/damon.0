Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093114;
	b=1jhwQvqzO/VMmABJ3tBClLJGtcJ2//tOT6/+lbVgmj7TsT7KDga/dY4igCEOP+2Pbnnx
	 t2o+4SmFw6jDXs+CJFdwvdvpxbepRTsXNRbiRDz4TqQI+EFPKCIMCgwvVcn2T4SpADmH9
	 rWDeqphZKm7CRX5FknXZWIuj+jl31pjuyeEVk2uZWa7S1/yXx6LEBGcF0qaQtxFTwfdoF
	 Fas6J81K4MHwD03sOjuoKeYX259e0JPFp/LO0kcUVSxWb4I23QnfFJG9UvZmDkvDrEVI/
	 s0bncEiHs7jHKWose0E37tVxd0btzcujHlbN/73Af9mld3BaUsoOIAVsYD5RJJqoWMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093114;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xUyVjichzDYZlH0uJe/6cENPCjnwtjvwoJ2O7+iksBY=;
	b=ka6jeBE9Ug4lRGs9BILTZVticqvfxbfLa3MMQsykbs6SRxCGB0a0OXmtz9yUKeFbseBr
	 w72BM3jcnO0Kpxr+m9OnaJ0KpYyCUgQttmEpbqz7UKX10k8ziDJhlOpPtRDwPvqzbLDdG
	 wv7OsTV6X+59NT9HsAAEwGZZOjjdBlYS13dsvt2AOVbfnCYNAopYhfhqAJlz2hnGTjo8c
	 R8JCD4mF0YU+OgXq6++y3Ne36wRIQUfW9wHfaHbyk2PTZplK15iqCjhhtr41v6h0CZDie
	 KYj6ChOSLRyZpc8eXfRaVS2WWoyF6bQXkghv6JBm44X6U/5PHn7hQh9ROTz+F6cbU5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035BE606A325
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 02:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 035BE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 36c5bd52ed3111f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:cc42b5a0-8ae0-4938-9c17-85b5cb112a4c,IP:10,
	URL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:cc42b5a0-8ae0-4938-9c17-85b5cb112a4c,IP:10,UR
	L:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:3ddafc9f7b7c66e3822ea58e0b731e9e,BulkI
	D:2611301735206A8U937O,BulkQuantity:1,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:11|82|1,Fi
	le:nil,RT:nil,Bulk:41,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,D
	KR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 36c5bd52ed3111f19a56ed5b684f684d-20261201
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1724735839; Tue, 01 Dec 2026 10:45:05 +0800
Message-ID: <3bed1780-7351-40f8-83c0-d95f4341715d@kylinos.cn>
Date: Tue, 1 Dec 2026 10:44:38 +0800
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
Subject: Re: [PATCH 1/7] mm/damon/vaddr: advance migration attempt in folio
 level for filter out
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-2-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-2-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 03:14, SJ Park wrote:
> damos_va_migrate_pmd_entry() finds folios to migrate under the given
> pmd, using a loop for the pmd address range.  The loop advances in page
> size if a given folio is excluded by DAMOS ops filters.  DAMOS ops
> filters work in folio granularity.  Hence it is more efficient and makes
> sense to advance in the folio size.
> 
> Advance the loop in folio size for the ops filter out decision.  For
> that, do the folio size based loop advancement offset update before
> applying DAMOS ops filters.
> 
> Closes: https://sashiko.dev/#/bug/linux-67c34df7-6dfb-4e18-9ce0-0d26915e5785
> Signed-off-by: SJ Park <sj@kernel.org>

Nice patch.  LGTM, thank you!

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
