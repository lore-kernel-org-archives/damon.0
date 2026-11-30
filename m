Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049020;
	b=wwiujkFPqQky+CuEm1QBs8AM9ueigPeM8xnYiNRdfA/cQjDTcP+ezoK+nD4X9FoXC2S9
	 4fLBHjSKkWMrhJoI6hqCNkdhc0VgylMKLmr5Pd/Xbv88PSZ9HW6lJzB5yf6g80sAPmPpW
	 lEAlro+iOfnL0ZqXxRWsIrA7CCK4nB1P4YcINd0FqrMLXXvQB4Qnt9fyADGRyflZkMDzF
	 h14ztoe7ngDi3pHk51ncVGTToJnn0W8HQz/6wrJMqwxQhdjZT3ZJehaz++5xuVmVWjq90
	 TnR9Bw0PTGR8JmKXgt6zUlBvVWqhn3K17wYvRw65NfhTuCG82VAmsIthW9Otsh2d9sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049020;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AjGhjr88kxZNxWDsMwS2HSjaT/mvZQO4L2pjpEnMEiU=;
	b=I4wwfWmoJ7sofC+c/0LTACVoLQXAjP6gaZfVTZ+OtW3zrRXBUVcF/dejKMiwCwZWUj1F
	 bOT/WqydxTdOYgBhgoAMDidrFwkLN7B8oDtwsPVFDFFyb1uQ4oIil2MoxpIxt/epD6R1M
	 irldZlW69h7roK3p8umx2XRZJAwxd/D+YOx/v/LnmN8qie0vXoLRVjv0KcmtjLitwA9a0
	 D3UV7r40WtiFCENViXzzzFvw7Xiz9ZYQLW8+RCddKiRQOtssEmiDISy5F1zVqVD7bR2vg
	 X09LMGOe5/f/+UU2tTGevWOwbUih2sDoo4L2zFtpp+6reiw/LDZBbfSPRSj2/vsuGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9751E606A320
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 14:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9751E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 8a7d4ddcecca11f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:bedbb694-38cc-4ca5-991c-ca2c07ec251e,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:bedbb694-38cc-4ca5-991c-ca2c07ec251e,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:6aa1df78b5b07139e077b8a04c65f432,BulkI
	D:261130223011N9TEAN4N,BulkQuantity:0,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8a7d4ddcecca11f19a56ed5b684f684d-20261130
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 933363749; Mon, 30 Nov 2026 22:30:07 +0800
Message-ID: <05605ddc-1740-48af-b1df-6adf3a6d0b4f@kylinos.cn>
Date: Mon, 30 Nov 2026 22:30:04 +0800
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
Subject: Re: [PATCH 6/7] selftests/damon: remove unused imports of sys and
 time modules
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, damon@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-7-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-7-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/30 03:14, SJ Park wrote:
> sysfs_no_op_commit_break.py imports 'sys' module but never uses it.
> sysfs_update_schemes_tried_regions_hang imports 'time' module but never
> uses it.  Remove the unnecessary imports.
> 
> The issue is found using flake8.
> 
> Signed-off-by: SJ Park <sj@kernel.org>

Tested on an x86_64 VM, no regression found.

Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
