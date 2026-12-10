Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893712;
	b=G33HWT6c6wc7IWGszVKjFhuBK235T9vpPrFzJpu7flMFoUZdxJP2HOvchG9Y9ahqwwI+
	 Fbu23A2YhTA2exWc6439qgPe4AgEnJziq3EhUdXAmiqf34qGD6jPXHoEe7vNVZT+3p8KE
	 M+Bc5l6Af7HAJr8Kqg0ih0793kw51AIEjqo6ffheTnt6jcsVZlU47svQJE1MQpsvqn98y
	 mlOX0StW2H6/yWtc/jkfI9WtRkRR3J/6J1QgCkqZCEDx+e+Cor6TkzLyfdFjNU+4xcgDo
	 6VFQruilXEJNDQmnJIk09pEeGGzT2FDgUg1/EQPBMW7t9mlicA9bR0R/Zg+5w2aQt1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893712;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=W36gehr4N4cLiEvnbqByKOBytpvwzjYIt57cNA9Vjxg=;
	b=w35Y6bNcy6mV1AwbA4mOOlU4lkXIlUMqtNJ+/c0CA75VBq5+e/hSbsLYphGgMRA0hUGC
	 lzB9OU2TRx+i1N/Cs/BGQfAs1vVovK6KlKduMhfyGyvsSgNv5naoXojeUZ8M4oRKjdbCf
	 +vmZLATSdorOCWgA1HyikqRaUTuB5pvscsdM5WwCZ6pGnzfTi4N21lZRk+iOE+6B7rqud
	 5jcQRTp15vY+FJeXvvxyS8Dizw9f1DWJSI2OX1wAP9K8Mibf4EqD5EnAd7JKG3EBvDoAM
	 EV1GVzVguYLMxl1fcz9/qCJ0y6o3hpT1JP55kYDIh3UZzckhnKXQvSJfEqN87kyjWbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AlOIzLwB;
	arc=none smtp.remote-ip=95.215.58.245
Received: from mta1.migadu.com (out-245.mta1.migadu.com [95.215.58.245])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F79606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 09:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AlOIzLwB
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=nYGPmpG3VaG8DrP2MjG2KmV36ze7a4qlHD7+t1OGSDg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796893709; v=1; x=1797498509;
 b=AlOIzLwBL4P+K3MS3fd6pj3VVZK8dqet/c8Jp23QYZs3LUlyhxWCSaS0IECiDw2fhYRGAHbR
 87jDXk0lFCdfBAEjcjIKFYJXnemxWe46FI5H7iRSn3abVmvLTiRMqnHNyH4CEj9pVA4IZpzmLID
 Q0+575f9X6qSuH8uoosd9aCU=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 6d5248126c70c192;
	Thu, 10 Dec 2026 09:08:29 +0000
X-Mizu-Trace-ID: 6d5248126c70c192
X-Migadu-Flow: FLOW_OUT
Message-ID: <f8256750-6cfe-4033-86f0-cddef695f99e@linux.dev>
Date: Thu, 10 Dec 2026 17:08:27 +0800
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
Subject: Re: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring
 calculations
To: liujinlong176@163.com, sj@kernel.org
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org,
 liujinlong <liujinlong@kylinos.cn>
References: <20261210024934.1501204-1-liujinlong176@163.com>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261210024934.1501204-1-liujinlong176@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello liujinlong,

On Thu, Dec 10 2026 at 10:49:32 AM +0800, liujinlong176@163.com wrote:
> From: liujinlong <liujinlong@kylinos.cn>
> 
> Several monitoring calculations in mm/damon/core.c multiply values
> in unsigned long, which is 32 bits on 32-bit architectures.  The
> products overflow under normal operating conditions with default
> parameters, producing incorrect results for region age tracking,
> interval auto-tuning, and region merge weighted averages.
> 
> Patch 1 fixes damon_age_for_new_attrs() and damon_get_intervals_score().
> Patch 2 fixes damon_merge_two_regions().
> 
> These are independent fixes but address the same class of 32-bit
> overflow.  The fixes follow the same div64_u64 pattern used in earlier
> DAMON 32-bit overflow fixes.
> 
[...]

This series seems to be based on an old version of mm/damon/core.c.  In
particular, patch 2/2 no longer applies.  Could you pls rebase this on
the latest mm-new and repost?  It would also help sashiko to review the
series on the current tree.

Thanks,
Enze
