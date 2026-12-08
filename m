Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713802;
	b=gObXMuTDjjtuzWY/dNe2+92ZCLlV+vsAq7bJz1mX7xWFA6Pe0Ge7Di8etDAE0JI+YrTO
	 q3iDrywEoh1GKPm5Cc0myvVAX/QgUK6qelkL96aZ8xQ83Q5rD0MRuh/jbIhW+EILiQ2n1
	 BVxQsmitJloL9pdimwCCJNTuCKnvW34pALPHh4ng8nUGwP8R1CyLgOvgX+UMeoxqYJtFd
	 OJhzwErjTF2/rlOIr4VuKF8A30Y58GJZqNuBIf7s9ujSZkSfYXN0hVYxBXKlGYdM5OG6T
	 HJyGjqYvU3JKl3TxpYdTMAQwu4c90hr8mGgXw4iZk6Lx7ERb5tfq5qJB4SQ64S8QZXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713802;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tDOC5ZNrYNFGppqz8edSl3o+ef8oWvFe4E+cL3tSrQA=;
	b=HRQsgXEZwYmgRdLVlIUEkydhl+omax56vdwlz9mS0HVbJL18gjf0mCo7y0ae8ilKV9HC
	 HUhCKIKDXHf9iOICtcjhLR666mL5UnBQ+7kO76dZabILHce+BxHF7YFhFJGEJB/cVzgVJ
	 t9CSjGGC8Mnqxc9AfQLCN9QxRptiITVuR7ETlqinqjs7XOCnyxnU97fHbUK8viBR3jww9
	 MZfsG8F0spW4y8G8y8Ov53mgT6Zhhbp0Vb/MK2O7X10C0M4wnvRhTqRc59iDr+yCVS7xI
	 xzTkZGshXHyd0lfjZdipWbTXNiAvzm8gfUJEJTqdh5BVr75jo0tpQ+aE3vX/fDlJkxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927ED606A31D;
	Tue,  8 Dec 2026 07:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 5b0758e2f2d611f19a56ed5b684f684d-20261208
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:99d361a0-02ec-4ded-9fdf-3995de26517c,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:99d361a0-02ec-4ded-9fdf-3995de26517c,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:3a16600e709133fb50dfdeb52a903495,BulkI
	D:261208104147CH2NR8KD,BulkQuantity:2,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:
	nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:
	0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5b0758e2f2d611f19a56ed5b684f684d-20261208
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1811480652; Tue, 08 Dec 2026 15:09:48 +0800
Message-ID: <2428efea-59d9-4801-abee-a1d3cda6a354@kylinos.cn>
Date: Tue, 8 Dec 2026 15:09:46 +0800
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
From: Enze Li <lienze@kylinos.cn>
Subject: Re: [PATCH v2 1/2] selftests/damon/wss_estimation: handle early
 access_memory exit
To: sashiko-reviews@lists.linux.dev, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261208022729.135613-1-lienze@kylinos.cn>
 <20261208022729.135613-2-lienze@kylinos.cn>
 <sashiko-outbox-255652@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-255652@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi sashiko,

Thanks for the review.  My thoughts on the three points below.

On Tue, Dec 8 2026 at 2:41:38 AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] selftests/damon: pass_wss_estimation() masks crashes and
>   prior fails as skip
> - [Low] selftests/damon: pass_wss_estimation() swallows kdamonds.stop()
>   failure
> - [Low] selftests/damon: 40-snapshot skip check breaks stable backport
>   to b5906f5f7359
[...]
> 
> [Severity: Low]
> Will backporting this to stable trees without 57525e596bdb
> ("selftests/damon/wss_estimation: ensure number of collected wss") cause
> passing test runs to skip unconditionally?

Thanks for pointing it out.  The 40-snapshot invariant and the repeat
mode came with 57525e596bdb, so I'll retarget Fixes: to it in v3.

[...]

> [Severity: Medium]
> Should an early exit from repeat-mode access_memory fail the test rather
> than skip it?

I would like to keep the skip here, unless SJ prefers otherwise.  As he
pointed out on v1 [1], an early exit of the target does not mean DAMON
is broken, and he suggested skipping when fewer than 40 snapshots were
collected.  It is true that access_memory in repeat mode never exits on
its own, so an early exit is most likely an environment issue such as an
OOM kill rather than a DAMON failure, and reporting it as a test failure
would be misleading.

> In repeat mode, access_memory loops forever and never exits normally, so
> collecting fewer than 40 snapshots only happens on abnormal termination
> (such as an out-of-memory kill or a crash) rather than a missing
> prerequisite.  Exiting with ksft_skip here also masks earlier failures
> in main(): if estimation fails for 10 through 80 MiB and access_memory
> dies at 160 MiB, the whole test is reported as skipped instead of
> failed.

The masking of earlier failures in main() is a fair point.  I see it as
a design question rather than a bug, though: main() only fails when
every working set size fails, so a skip after earlier sizes have failed
does hide that.  I kept the skip as SJ suggested on v1, but I would
rather leave this to him.  I can make pass_wss_estimation() return a
third state so that main() can still fail in that case, if he thinks it
is worth it.

> [Severity: Low]
> Does the early-exit path swallow a kdamonds.stop() failure by still
> exiting with ksft_skip?
> 
> Stopping an already-stopped kdamond succeeds in
> damon_sysfs_turn_damon_off(), so a non-None error from kdamonds.stop()
> indicates a real failure.  Moving the len(wss_collected) < 40 check
> below proc.terminate() and the existing kdamonds.stop() check avoids
> both hiding stop errors and duplicating the cleanup code.

Agreed.  I'll move the len(wss_collected) < 40 check below
proc.terminate() and the existing kdamonds.stop() check, so a stop error
is still reported as a failure and the cleanup is not duplicated.

[1] https://lore.kernel.org/all/20261206185248.86941-1-sj@kernel.org/

Thanks,
Enze
