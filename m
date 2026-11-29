Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915016;
	b=ux2NN8MVCIYrbo/3hRMwhSpH2s1u2lNzjx8nx0/bC2WGYp0KwIqgUnJI5Fmn+mGResMr
	 E0yyIjHGQPh9qD8+s2L1zCsCL+sg+/cRp5AVfh4LKg3KezQDsmfBLKIF8tRlAwEtulM8K
	 QQba7nEK4lkdGo5OlBGtyGfp5vTIB3scrclF+zeDyM8i6zrOC2BmgarpwsORjDRwY4GHu
	 SHeK528jF9bNDT70fikyqjoxC8+mwxR1f81Y8qSrvpenUZIMeJb34dFpKWuQWpHRHOR77
	 MkFyw+MyRZf0x0yv7SAHByh2mu/4yfAIy4WoemIXbx25ECdSiT5ZeAE+vh60jucZIoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915016;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VG5GrFXUlrVZR6mc+6DNCUQNeY4E97sZBx1ggVMH00k=;
	b=EgQoJ4JrfSXmIGdCgpLt9Ewg2q1yxoZQ4UsX1NJ6ZN2mb2o60sqAKBDWqfJjGWrBFCPK
	 ARB/LOOBMiD+bzWz5AdE7fHr1xCRLxgBWNHmJ34pLE4MKCe7Doiz37VCX+VlFoXjZ2Szs
	 cju13dEdLl2xs/08rXP0j/6MfneVSfcO/dRLS4wpW/0mmWtC0rDxiZzubal81Az7M8i2V
	 FrB+0KwAibbvUwvpybZgJGiwLupGCyAYX1Lcnp2EyxAqT2FrJ+ouwLLQES1cXbc0NdVtu
	 elvVHSpeq7XNtsay05J/sn11Y1JaeMGMaTv5T2hIGzkV3PZPOhxdJwy9hUhEx5uPwtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lLyoYweI;
	arc=none smtp.remote-ip=91.218.175.59
Received: from mta0.migadu.com (out-59.mta0.migadu.com [91.218.175.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52755606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 01:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52755606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lLyoYweI
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=cfKYzT4pciPIRheJ0TMNsDauphdS1583A02zfV/AGcA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795915013; v=1; x=1796519813;
 b=lLyoYweIkmEovZW/hJ6DJUp0UQh9xMRT9la41d1y80uBvul7TEhXd6x4HpwZ46uA8K8qvZrd
 ihFrKZEgT9GU0o2FJdDQ+oelSCn4WQb53JGQsXAVMjv0ksYmFosGyNGxKaXtCADGNLJ0ZUJ/7Kb
 ILTGNZse+Eb1yJP/n+wWfGJQ=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 16d1140ea530c317;
	Sun, 29 Nov 2026 01:16:53 +0000
X-Mizu-Trace-ID: 16d1140ea530c317
X-Migadu-Flow: FLOW_OUT
Message-ID: <14084089-ace3-4c4c-85f1-60f02a721284@linux.dev>
Date: Sun, 29 Nov 2026 09:16:46 +0800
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
Subject: Re: [RFC PATCH v2 4/4] mm/damon/sysfs: remove damon_sysfs_cmd_strs
 and NR_DAMON_SYSFS_CMDS
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev,
 linux-mm@kvack.org, Lian Wang <lianux.mm@gmail.com>
References: <20261128222959.585723-1-sj@kernel.org>
 <20261128222959.585723-5-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128222959.585723-5-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/29 06:29, SJ Park wrote:
> Remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS, which are not being
> used.
> 
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

