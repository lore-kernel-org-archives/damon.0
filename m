Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142691;
	b=CwvNc5olXBy7EBf2LttXxwW7SIhp3yL47YkIJkNfoWj8RQvETsKkMt7dRy5K2N2F7lPj
	 H6O82NZKntJEtCs+NsVzP8MFKchAIYaEEDLDEeP3otzxxWBnpmViqV6o/8TCzL72UVJOj
	 1FmOcalS0DXh1i/s+5AT3eItRVM/R0SXPh49xwtbysZIpHPwj/ZCwvQOfe+FIn1VvYDar
	 84OQvSHx07dt1geY6jNyyotwngVlizEjezC5H8WrJ7F01fyrR12f0PuZ2KtnYXgYMWAJ/
	 CK5PezU0Si2JFPxI3XDKbw3OkG7OhnApFptjhKvMhTHr+EUrnmNlE7VqbNcjhaim2Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142691;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uBoJ59uhyAMjxbUeZK6xjZZPKBiMISIAiHRT3NZBJQw=;
	b=Nqepb8cFKTK9MeixFSwEjufzYOn8Aki1Jax5afvvOmuHAhMoCITHmZAj2xtn8PQR+k9A
	 aENPBEHFJDANtedYo/dkP/0QMst3rvEgJ6Yc+waYnz4MJA1utNn/lsS5Aiw1jPZO+6p95
	 LTy7h79jBiI2JWYu896DG/rVgtqCS3o9SzzKebt7gf5kz8J9yW0et7D9PCKelB7vaJ+Mi
	 Rq6igr+uJ3x9W6P4dXlLtn0dQbvgGZArJ4uiGywK55j9Q+tx9IyvFnrBxjDgDCltsPWOo
	 fHKTdADa2dqtxbf9NVBbc8nvbevfctOhvjggf6mECI+JuO1cyVu98PMPOWfBIl97UDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEE5606A31A
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 16:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: a3b1e0c6eda411f19a56ed5b684f684d-20261202
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ce0e6439-acdf-4be9-96f7-597afa42433a,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:ce0e6439-acdf-4be9-96f7-597afa42433a,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:7ebd913cb6c8061dba0fe4158ff3034f,BulkI
	D:261130223011N9TEAN4N,BulkQuantity:2,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:41,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,D
	KP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a3b1e0c6eda411f19a56ed5b684f684d-20261202
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 124471328; Wed, 02 Dec 2026 00:31:20 +0800
Message-ID: <f59acfee-cbc2-4d1a-86ee-d87715a2f608@kylinos.cn>
Date: Wed, 2 Dec 2026 00:31:16 +0800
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
Subject: Re: [PATCH 2/7] mm/damon/vaddr: use damos->last_applied for migrate
 action
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-3-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-3-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/30 03:14, SJ Park wrote:
> To avoid applying the same DAMOS action multiple times to folios that
> are located across adjacent regions, damos->last_applied was introduced.
> DAMOS_MIGRATE_{HOT,COLD} action support in vaddr is not utilizing it.
> Use it to avoid unnecessarily applying the same action to the same folio
> multiple times.
> 
> Signed-off-by: SJ Park <sj@kernel.org>

Nice work!  LGTM, thank you :)

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
