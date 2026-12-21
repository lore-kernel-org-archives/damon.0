Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844028;
	b=EgvmguDfxAzUhgqAlMulYthiNEdQxfThiMJPvjNZe4zDuJQ62+btOAQZQgOGAwvmiRIi
	 QINLeWP1Uz9ZseSXVUZQDYEQm7bg4L7X5igc5O/bR+7dU9JDQ0FbF4wxLQa9ctjNaPSs6
	 MWjVnXEMoe6LndDof/yS1grzvJ6q2u7SRZAdY5QVmQ0b8KkKJk+DFsCXbHBspcsJhl4y/
	 dDU3fa4LDpSXT2/K+buACR4HFEYJnh56wsQDt2fNLsLymY3LBNO4MFeyqDe1s8EQT1j7z
	 5QbuDlAjHfWyV0gYniL1vxxHkXIU+mrmJVGZKkzT8KOaiL29aI0kGarkR2+AFRwtOxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844028;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CVV0+la3HsgQ7AjeONSE90WQOg+p2XbWG5EWXj4s/18=;
	b=K7upj1j6MlNqoOj+TGs3NBhbtEsBqVd/nMQKsr68cwB5FvTO14Wh0L57c/79aZrBgmiY
	 zHQnTwnmA5PTMRtRUpxLSmL9Qxtl/cPeFd9qN7sFNjVXWy0Zut/aLIfNhQARUAHYfimLD
	 e4EFl8PtKZYJFmM7W8PMpunzf3vr9zJOocOEpmugdZk2qcaWal4r+GGiz9m9yQLqMVgUS
	 cEk+MtLidGWqrzPxguTIfsj4wEV4V9+t+h6ue6Dn3BFefGFRiqtgJgH6Z/w1ozfbwdjC9
	 ea7FUtoFKoHx9Tf3Tf+6PIvVHy8tQxNpX76+obZPPQUO1GhpRU1T3NlKg/h+zkJRYOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC6E606A31A;
	Mon, 21 Dec 2026 09:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: e10eba10fd1d11f19a56ed5b684f684d-20261221
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:52ddf222-a02b-42c0-99dd-a8b633affec3,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:52ddf222-a02b-42c0-99dd-a8b633affec3,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:9e3a61327fa7f3c7f80f37e8ea609efe,BulkI
	D:261221164458SIHU3DS2,BulkQuantity:2,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,D
	KP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e10eba10fd1d11f19a56ed5b684f684d-20261221
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 672364542; Mon, 21 Dec 2026 17:06:59 +0800
Message-ID: <e4f0099d-24d7-4162-8e1a-20f465d7c301@kylinos.cn>
Date: Mon, 21 Dec 2026 17:06:57 +0800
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
Subject: Re: [PATCH v2] selftests/damon: skip drgn-dependent tests when drgn
 dump fails
To: sashiko-reviews@lists.linux.dev, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261221083400.629876-1-lienze@kylinos.cn>
 <sashiko-outbox-281258@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <sashiko-outbox-281258@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi sashiko,

On Mon, Dec 21 2026 at 8:44:45 AM +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This fixes a selftest bug where missing drgn caused test failures instead
> of skips.  Should this include:
> 
>   Fixes: 4ece01897627 ("selftests/damon: add python and drgn-based DAMON sysfs test")
>   Fixes: 10725cd2b09a ("selftests/damon: test no-op commit broke DAMON status")

Oops... They were left out of v2 by mistake.  I'll add them in v3.

[...]
> [Severity: Medium]
> Does unconditionally exiting with _damon_sysfs.ksft_skip mask post-commit
> regressions and json.load() errors as skips?
> 
> In sysfs_no_op_commit_break.py, reaching the after-commit
> dump_damon_status_dict() call means the first dump succeeded, so drgn is
> working.  If commit() causes kdamond to exit or corrupts DAMON state,
> returning ksft_skip hides the regression as a skip.
> 
> The same applies in sysfs.py, where main() calls assert_ctxs_committed()
> multiple times after the first dump succeeds.  In both tests,
> dump_damon_status_dict() also conflates json.load() failures after drgn
> exits 0 with drgn unavailability.
> 
> Only the initial drgn execution failure should skip; subsequent
> post-commit dumps and json.load() failures should still exit with 1.

The unconditional skip is intentional, matching what SJ suggested in v1:
skip on any drgn execution failure.

Thanks,
Enze
