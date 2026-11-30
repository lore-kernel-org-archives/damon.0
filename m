Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031014;
	b=oZTANDPKajPzV+KfrwtraOJT3BBV4Hy59NgBlP5biAqAxxVrCnXbZv7UIBasbwPjKna0
	 YxpZzLJnBj2Fxhp3Qmys/kp5mBKh3SsLvH0p7YZGzwbpaD123vizn283q1dTClDv3wjxi
	 cU8KiD2S6zUbroZkCh2ks43pxjcyfxYaYCAdcGYWyQUbdL3hPxy0kQFb8QQJBbUX99W1H
	 lZQmWNTpXl1jnzXZ5eus8Yx2AFb2DvgKpeziudT++fijsMmCH80RhtyJ0LG7A6dNYm22X
	 fuqP/p8TCArQ5hpfD4uPPNTGkPZo4ORImKk9LnYksd4BIbxJEGEjMup6jeAjq2xRcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031014;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KxTYLmGoxUbMAcyN381wDTaKczhwD4giB38M2cCQFdU=;
	b=W9K9Q/fE1z64zBGpuRCxlFsamlryeIi4pHwCqmnAU1PoWAxujeT3lyeMrKDFzZl439Tk
	 r/f8yUlwEsofusRFdnRZR9L/s/35QK3rTHZuWNqdN+yy5ZzOwHpgGdF9bKaHHRSvZ/IUt
	 OsAqOLKr0oFLOAH1Of2FE36uT+PAMaTKd6QMTKb2OkbiRKTMshpSI5RU1QuJdgFIjSOzx
	 jzDhjNLXVKebVb9RKXnKTlMmeopcsaOsL24xS/Dv4Hdzeaj98GGWTO2WnvV+BnA70tPeS
	 M/nj0d/naLJlyJvtH8+V33CCVjrbr0PPqKrkq4DxTj07tIGh47wkB8lHeIyrWVKOBSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RfK868aP;
	arc=none smtp.remote-ip=91.218.175.253
Received: from mta0.migadu.com (out-253.mta0.migadu.com [91.218.175.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F9A606A6AD
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 09:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F9A606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RfK868aP
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=9nGISuxggWJfzkfYYKn29VeIdgT92g4R/TRdTDUw8Ak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796031003; v=1; x=1796635803;
 b=RfK868aPG4Wgm0xrg9+0q85NtgrRMyrbwoQqOL3KTezT8PHu2qfpHoUWgMGNNacUQcXNbcGu
 PjjFpGTWpaX62g+lagCtQ3yiR1LXL22x/fzrEANQVpmcuO0PRLf6I+WXIrKJDKuzvZxSHqVsdxq
 WpMXmrgFQKYLGUlwDUsbDbmg=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1be3f565dbbf466d;
	Mon, 30 Nov 2026 09:30:03 +0000
X-Mizu-Trace-ID: 1be3f565dbbf466d
X-Migadu-Flow: FLOW_OUT
Message-ID: <3f3a6cfd-f2c5-4f64-a475-01c2603c6793@linux.dev>
Date: Mon, 30 Nov 2026 17:30:00 +0800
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
Subject: Re: [PATCH 7/7] mm/damon: update file intro comments to call DAMON
 just DAMON
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-8-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261129191416.92575-8-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 03:14, SJ Park wrote:
> DAMON source file intro comments call DAMON as Data Access Monitor.
> Since the introduction of DAMOS, DAMON has been somewhat more than a
> Data Access Monitor.  Update the comments to call it just DAMON.  Also
> some of the comments are not appropriate.  Update those together.
> 
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
