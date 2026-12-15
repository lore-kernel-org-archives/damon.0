Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342120;
	b=XWMPiUu+dt64Mm6DXrOB7aTeDaUBEcXyOXp4ZY+Qd/205FFhW0raIONEcBBZCc6YLvq/
	 rpT/hrdjXnvzMo/9O4NUtaliHhZv/sHxcaCpXmxJFWiqK1Y/Z5BqAoVR4H2uWeRnoCFHM
	 3jMCF7i6/xLbJTSkOyb0KqRoQLLeqhVElnehNZWI/8iOPtWpJ4b4yToeX3N6br51gOBRf
	 CnKwDQ+8nRRmILxE9Nk0s1is0TowY1PtHr34QXp/s1djyIVYwLdwHOtamgwiisBeheoRT
	 qaXPT8kUO8cQt+JJ5u+feJk3G5/Y9qeeAg0YWDlJgCrKB+WbSO9jIK2+hQaJz8fCq9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342120;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TRGy/FqJYbmDbvMGRek8CZJr9xP7a+HNXWFLMX1jNEI=;
	b=Kbr+kp3mSGTAMJRqeYD8/DbqhucJu/XjfRl05rWbltShTiOWv+iO6RWdd9lCHfOo+f3C
	 x1N1QjoQxmJ05WIkxylNvLlkXnweGcYIZeA235+GyZtNDmG43SWMrOSS8URxbytYgMxl/
	 4mF1l5X0MFO184yM9zwXd8X5dqWBPWYTvbGUrQ9MQLxojPFqS8cNN9sw5Ow5rAarK66Eq
	 CJD+WJlHFNa+ld8X48T7CCB10hmzO1F06Z7RfpudjxeMCjv47KxPeBzMXpopBbrWEScek
	 XpflUGpWSlvAxUjbfNldb92kU/22bWqkxUmNelLutH+CJBbPBztryasdNNm/xujKXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABBB606A324;
	Tue, 15 Dec 2026 13:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABBB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 4569b0aef88d11f19a56ed5b684f684d-20261215
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NO_NAME, HR_CTE_7B, HR_CTT_TXT
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_LANG
	HR_MAILER_MTBG, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:611b0692-2d17-4a0a-ad96-fa6d7b0a1735,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:611b0692-2d17-4a0a-ad96-fa6d7b0a1735,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:48e91fbb603aecd79fad4c56586862c4,BulkI
	D:261215171216SDZEQX7Z,BulkQuantity:3,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898|1209,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,Fil
	e:nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DK
	R:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4569b0aef88d11f19a56ed5b684f684d-20261215
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 509101218; Tue, 15 Dec 2026 21:41:46 +0800
Message-ID: <51ae30b1-5b28-413c-8a8d-e55c2a9c5347@kylinos.cn>
Date: Tue, 15 Dec 2026 21:41:41 +0800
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
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is
 missing
To: sashiko-reviews@lists.linux.dev, Enze Li <lienze@kylinos.cn>,
 sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261215090246.686895-1-lienze@kylinos.cn>
 <sashiko-outbox-270278@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <sashiko-outbox-270278@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi sashiko,

On Tue, Dec 15 2026 at 9:12:02 AM +0000, sashiko-bot@kernel.org wrote:
[...]
> 
> [Severity: Low]
> This fixes a bug where both selftests fail instead of skipping when drgn
> is absent.  Should this include:
> 
>   Fixes: 4ece01897627 ("selftests/damon: add python and drgn-based DAMON sysfs test")
>   Fixes: 10725cd2b09a ("selftests/damon: test no-op commit broke DAMON status")
> 

Thanks for the catch!  I'll add these Fixes tags in v2.  I noticed
that you've pointed out similar omissions in a few of my recent
patches, so I'll double-check the trailers before sending patches in
the future.

[...]
> [Severity: Low]
> Can drgn_available() silently skip tests even when drgn is installed, if
> the which binary is missing (as in minimal containers or initramfs
> images)?

Hmm... Yes, indeed.

> 
> When which is absent, subprocess.check_output() raises FileNotFoundError,
> and the bare except turns that (or a KeyboardInterrupt) into False.
> Using shutil.which('drgn') is not None avoids the external which binary,
> the subprocess, and the bare except.

Truth be told, I'm not familair with shutil.which(), but I'll try it,
and if it works well, I'll switch to it in v2, so that we don't depend
on the external which binary at all.

[...]
> [Severity: Low]
> Should drgn_available() be checked before starting kdamond rather than
> inside assert_ctxs_committed() (and after kdamonds.start() in
> sysfs_no_op_commit_break.py:main())?
> 
> Right now both tests write sysfs and start kdamond before checking for
> drgn, so if kdamonds.start() or kd.commit() fails (for example without
> root privileges or when another kdamond is running), they exit with 1
> instead of skipping.
> 
> In sysfs.py, placing the check inside assert_ctxs_committed() also
> repeats it on all four calls and exits before reaching the non-drgn
> test_memcg_filter_memcg_path_staging() subtest.
> 
> Checking drgn_available() once upfront in
> sysfs_no_op_commit_break.py:main(), and in sysfs.py:main() after
> test_memcg_filter_memcg_path_staging(), avoids mutating sysfs just to
> skip and preserves non-drgn coverage.

Nice!  I hadn't thought about kdamond failing to start before we even
get to the drgn check.  I'll move both drgn_available() checks into
main() in v2.

Thanks,
Enze
