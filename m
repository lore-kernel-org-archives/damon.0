Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728054;
	b=is6UaSlSWCUYZXmle+WlxfMpBSz0ZR7RXwcP7mHA7dEFgQwusTrhtxW/Ah0jRLPakCrN
	 O6nPJpWwKcK9bJGJE0qVkfdXE+xbjJAG2KZJXb6kkTwVzfxtKG1QJFu/hKQvYifZxQK8p
	 Af3xuIL8Htf0vZKcsXLYPnySSgMKvqImOvLw2WJ1k5dhEB2pXINeib7hXuXkjEjLNWDDQ
	 jUyBrOJuUq/P5njniwpOMBGTAUUWDrYt3Mw0FUCYbkXCBbDpRrDIruaqqb3pC9QKhbdK8
	 5EicJGtp7mRfbA/1z1FyxWeYw9HXhJ2OZJyuioDc6CCwoetRfMkQ5yJ+nJJ83SwdvvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728054;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XN8eCYhKf0sfHxkM8icvXJGwP4L+oVmy2roR8sDmR/M=;
	b=El9WcHfn6A62cP8o/iXjuXl2zQbEkXd0PR9041gwETjV/2lWNafLKTJ6oXFfl9J7WGfu
	 y0rbqvX+9l2Oj89khGt28fruAhQbdDfpvwmKaEIbivkGOZKzLvEdrTapCUJ7+sNt682lY
	 ZnXMgKRZcnUdeASa/XxqOTwfTvcHHor9CUyUncB3R8H9j0DjrDtVMhYaPRyvEwPSo2MqZ
	 w+sA4Q+VhbMHu+ru0EKG957fQgSQh0wVDH2a+jN3iA0p+Rjfq6xKaFqKAjKvzPlTow3AC
	 ZHQQwKXxgVlZGb6eLFzV0q2O952fiHGA4bNyYsxPHrlbqVIaZyreYvwwVDTqt1Rsg0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2269C606A338;
	Tue,  8 Dec 2026 11:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2269C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 873270caf2f711f19a56ed5b684f684d-20261208
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:38803a21-3e49-473b-85e9-d3aeacd16801,IP:20,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:15
X-CID-INFO: VERSION:1.3.19,REQID:38803a21-3e49-473b-85e9-d3aeacd16801,IP:20,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:15
X-CID-META: VersionHash:7db8b62,CLOUDID:c015e75c9de087ec1f0e6097c450eb41,BulkI
	D:261208103947H76UOEBI,BulkQuantity:2,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:
	nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:
	0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 873270caf2f711f19a56ed5b684f684d-20261208
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 946095038; Tue, 08 Dec 2026 19:07:16 +0800
Message-ID: <2f96f0ea-07db-4019-9107-cb278e2a4c5f@kylinos.cn>
Date: Tue, 8 Dec 2026 19:06:52 +0800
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
Subject: Re: [PATCH v2 2/2] selftests/damon/damos_apply_interval: handle early
 access_memory exit
To: sashiko-reviews@lists.linux.dev, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261208022729.135613-1-lienze@kylinos.cn>
 <20261208022729.135613-3-lienze@kylinos.cn>
 <sashiko-outbox-255649@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <sashiko-outbox-255649@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi sashiko,

On Tue, Dec 8 2026 at 2:39:33 AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] selftests/damon: missing kdamonds.stop() on skip exit path in
>   main()
> - [Low] selftests/damon: early exit during sleep bypasses stats None
>   skip in main()
[...]
> 
> [Severity: Low]
> Should this skip path call kdamonds.stop() before exiting?
> 
> Until proc.poll() reaps access_memory, damon_va_target_valid() still sees
> the zombie via get_pid_task(), so kdamond can still be sleeping in
> kdamond_usleep() when main() exits.  If the next test writes nr_kdamonds
> before teardown finishes, damon_sysfs_kdamonds_add_dirs() returns -EBUSY.
> 
> Calling kdamonds.stop() synchronously waits for kdamond via
> __damon_stop() -> kthread_stop_put() and is a safe no-op if kdamond has
> already exited.
> 
>>      nr_tried_stats = [s.stats.nr_tried for s in schemes]
>>      if nr_tried_stats[0] == 0 or nr_tried_stats[1] == 0:
>>          print('scheme(s) are not tried')

It seems to me that it is not needed.  The loop only exits once
proc.poll() has reaped access_memory, so kdamond stops on its own -- SJ
said as much on v1 [1], since this is vaddr mode.  This test never calls
kdamonds.stop() on any of its exit paths, so the skip path isn't doing
anything new here.

> 
> [Severity: Low]
> Can an early access_memory exit during time.sleep(0.1) still bypass the
> s.stats is None check and fail with exit(1)?
> 
> If access_memory is alive at the first proc.poll() and exits during the
> 100 ms sleep, it stays an unreaped zombie until the next iteration.
> kdamond remains running and update_schemes_stats() populates s.stats with
> nr_tried set to 0, since age=[2, 2**64 - 1] needs at least 200 ms.
> 
> On the next iteration proc.poll() exits the loop, s.stats is not None, and
> the nr_tried == 0 check fails the test instead of skipping.  Polling proc
> after time.sleep(0.1) before update_schemes_stats(), or checking
> proc.returncode != 0, would catch early exits during the sleep as well.
> 

You're right, that window exists.  If access_memory dies during the
first sleep, the zombie keeps the target valid, so
update_schemes_stats() still succeeds and fills s.stats with nr_tried ==
0 -- and the test fails instead of skipping.  That said, this patch is
only meant to fix the crash, and the nr_tried == 0 check was already
there and is a real failure signal. Checking proc.returncode would cover
this window, but that would tie the skip to access_memory again, which
SJ asked to avoid on v1.  SJ, WDYT?

[1] https://lore.kernel.org/all/20261206190025.87138-1-sj@kernel.org/

Thanks,
Enze
