Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371040;
	b=LgPWdx08t7gbx8HuYC342bXSXvTJ682il8N3luIa5QIIqcFHY+lN5SmT+9lt4ieM3uzC
	 AWI5ckPtVGJmoA3e5/NV9XELyoAhYEDc1gmEEKrfucKMSs0dJVfQCFogJvPjhvAikRedh
	 5CjdgMRVkWrSRsKUcbOIZWwzzYrcYH9PX893l522PCcbZowY9PjJbT6nLrSCHBqYGj4Bk
	 VuCTETjA2TvGlBCSksN/j7ITfUcQkVDBZyONukj9aHVlbW/LBM4twGTtxLAUnBLhPolhz
	 NH9Q1r443onlWBbAVRp54KvyisvDz4tEwL37jcHyEJ8j5Bsz4j7Q3D++q4jCIyOOdpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371040;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7gIOzjYnqU5u5+s01Q8YxCuQ0z42IywHpxwaaGLDI9I=;
	b=vPX9ZG86bIMPlOG+qNQuj3L8wIxQoZNBUNcxOk0//4XzhwyASXCYL9obP4BgGawJJQB2
	 BHah1Dv/zuwHlmR4kltSweSvb/dl2yXqJiJC/98SFjsCtZRlluN936/n4n1eXwzKxQOwp
	 CKHiR7gRRKivZ/xBBfqAxLUrSuFilyJnkM/4A1fojiVwTBEsvnxgWUyb5eZD/P9f42y43
	 elQdZpniwDi9VGw1BSTH5hEyyf0OrFr3sOpmmGTnnSVXz98iMGi4hUsVB0FbKMsBQIvAG
	 ShVXgqcOYeobxCmgQ8JZjrTCACIeijDQTmJfZ+3+mJ1a6ELXdLmrvcXYgN80FP/6PjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F47E606A32C
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 07:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F47E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 4e629820efb811f19a56ed5b684f684d-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c3dc110d-ecaf-46e0-911e-2122df558f4f,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:c3dc110d-ecaf-46e0-911e-2122df558f4f,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:899464cca8d85eb5654f6387084901fa,BulkI
	D:261204155714J3XTS5HR,BulkQuantity:0,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4e629820efb811f19a56ed5b684f684d-20261204
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1700587904; Fri, 04 Dec 2026 15:57:09 +0800
Message-ID: <e8367531-9f4d-4197-a3c8-30b05cea88f4@kylinos.cn>
Date: Fri, 4 Dec 2026 15:57:06 +0800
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
Subject: Re: [PATCH] mm/damon/core: preserve deadlines when tuned intervals
 are unchanged
To: Aveline Noir <jm5905938@gmail.com>, SJ Park <sj@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 damon@lists.linux.dev, linux-mm@kvack.org
References: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 01:47, Aveline Noir wrote:
> kdamond_tune_intervals() calls damon_set_attrs() even when clamping or
> rounding leaves the sampling and aggregation intervals unchanged. This
> restarts the ops update and DAMOS apply deadlines. Repeated same-value
> tuning can keep deferring longer update and apply intervals.
> 
> Return early when both intervals are unchanged.
> 
> Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Thanks for finding and fixing this, Aveline.

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
