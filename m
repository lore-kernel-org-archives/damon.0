Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909719;
	b=4wHiyj42N8MDCl8iGlhwwhd5Kc8P08mi2KJu1xnK0ZSr6iJ+qYv06/PFaLscSJmXgcvR
	 uLFx10+XMwmQtAC0Tn0FmW5iDFpRusgdnW9xk2FbuuH4Glj94lUblF0zBGg+GEzgiZ5l0
	 nQ47+gD/rgb6k0SefTRuXxImHLdi+qHUsjR2SfkulsPyGgiZ3Z9a5ZrN9ClDwlUNP0c9f
	 Hu+YZUj84aNXq603tNgHuRr93nUeeYP6rQRprZhOH3AWungBj14iz2Mx6m/l76AIa24SE
	 u+KowavEskP5s8glP2HQQWIhUXgYh8KtRJFSXxzouVqE0DIQrzTShaMEjxlwoWQzpYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909719;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1OwvkB31rmXEiOonGzAemtunluKbXJCAqa0g+tqqeGw=;
	b=0uN9HQppvhmOtRn9AWPGxLLzq6vJa9yKcNrpV0G6/Ts39HypkMUmRIBU7X0eb+akM84/
	 1J8Mq3K6JCfkVIYCfwo0zJ6ZvYMweZf90585dqCWZ2JGsSKp+k6y8/N53hNZGB0deWNrb
	 ppEBdIrKu6VAAWHRruPlyKKRgKxfTPxQRIJaLJmpRRUldnJCGh18xGxh8P00PqjpPLgxz
	 K2M+NXyYVTAIYoP6RlbbzKJqzPPEPQKeuemC2LxhIB6QE/tk6ihquXfIET8OUWr47v+vo
	 k4jkx/Sh9hfzoTNx4kTUs9CG6ZBNZVqUocNeNwzg6Atq/QxAc7H7brJ2UAsFTNTLwZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MlaVxWA+;
	arc=none smtp.remote-ip=95.215.58.94
Received: from mta1.migadu.com (out-94.mta1.migadu.com [95.215.58.94])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B1D606A321
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 23:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B1D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MlaVxWA+
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=IsABO9cB7CDmakkbD603MbYEGYzPHHPVfoGJ0vnuc4c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795909716; v=1; x=1796514516;
 b=MlaVxWA+SAIbsCkLG6jKcAWcCTrsABNFGYfaFfNR9Y/bMtGJ21o2wSL2c94iwwId4lwXU2O7
 KD19TKPr0VTCxr5B9dtruS8ngazmlTR18SzGtP3Lz5LCPz32v/wjAoiEoRrNemk8CN5+fV1co0b
 vgyMzal4jhR9w0nkUlMI1KVc=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 13bd1fac657e62f4;
	Sat, 28 Nov 2026 23:48:36 +0000
X-Mizu-Trace-ID: 13bd1fac657e62f4
X-Migadu-Flow: FLOW_OUT
Message-ID: <294cde31-ffc6-4845-8746-5f5418d8b696@linux.dev>
Date: Sun, 29 Nov 2026 07:48:29 +0800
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
Subject: Re: [PATCH v2 26/27] Docs/admin-guide/mm/damon/usage: update for
 user_report report support
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>, damon@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-27-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-27-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/24 23:36, SJ Park wrote:
> Update DAMON usage document for the newly added user_report type data
> attribute report support.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
