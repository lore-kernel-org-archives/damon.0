Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795914318;
	b=nMP/la0ezwLZfh5ZYrrHaivrxIJRE1TxbfVdcYS7IRc/4OHKCfc2qj+LgZO0pWk7/Cm6
	 +GCtHIU2MvRLLDYvjqbixkYI+/pFUPoB3lv7h9RZaqKRhNqUSngJyVXvJkSK3renQgbnK
	 ZZ87jtPpAJ3jZ9hSLvANrJ8iO5L0qEuoFMgjW2sjswvimiXpg1zp7lEfGfkyi7I9J4X5z
	 Njw9Gw2iocKRaWRVHwt7SnQzSZuyQFHvxwmUvCGA9fu6Cf712YKh33sKmXbMa4yjnYgVI
	 JM7Z46tzu1XtSFTucgEjcSpAUYixDJK4rxZLkjOPlOLugV5x9vwEo6F/u4JN9S1SDNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795914318;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dGwjMuz26r5V0yqqpFSc7jAMcGnZySPsSCVZtPFXuWI=;
	b=GV16aOetBVypxnRWsjM9qq8CL3jAHjJPicu5so2Mm9F6pSXkY3T9/yKu38h2bMvXPxjR
	 wT7e55dxVbH+rrDWF5PCDuopFeou8cZdDAWVqO3HDSXr5ChvF/Y6wDEpFOQzDGwpQ1z3G
	 CrZUP7K/MN+6uSMu+T8hzSgGsC5rl7diq8jR8X3UeIPNoSceInqengRskXCeCBiYmcJU7
	 v1B9iI76rxKNG4TTQRA7a+MRM6qaD59nll11LU/lozQkBzu0n9qVlvvw8tLLhh+fCMfJy
	 B8SzR9w0j4GGxUk0GYWx3w1Knb1KshkMbikyGCXLiZEQ+8mdSMe0T2B0BJ0wiKj74ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EYxcSUxJ;
	arc=none smtp.remote-ip=95.215.58.242
Received: from mta1.migadu.com (out-242.mta1.migadu.com [95.215.58.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB107606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 01:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB107606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EYxcSUxJ
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=6u6F4y6Sx0faI/WKgDUzt8dUtNt26aZ1VDg7a5jSHug=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795914315; v=1; x=1796519115;
 b=EYxcSUxJwvr+6s688UEsCyB5IOkEm/CXZIBvzYQfdFZMEBfXIFpDW/vfLXphLd1yTVf8qaPK
 HYMNXmRyGyiuzHT2aCW9ZJbIOSoKF+/b5wuDqxZubrg/U4vdunoO3V43FLZZsl9zI77aLnc1esM
 Ktk/bKmtI5YjAaYmCaY4vc3U=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a593a845cf2fe5cc;
	Sun, 29 Nov 2026 01:05:15 +0000
X-Mizu-Trace-ID: a593a845cf2fe5cc
X-Migadu-Flow: FLOW_OUT
Message-ID: <4df1f9a9-be82-4f7b-86a8-e75fcb82a27f@linux.dev>
Date: Sun, 29 Nov 2026 09:05:10 +0800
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
Subject: Re: [RFC PATCH v2 2/4] mm/damon/sysfs: use damon_sysfs_cmd_names in
 state_store()
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev,
 linux-mm@kvack.org, Lian Wang <lianux.mm@gmail.com>
References: <20261128222959.585723-1-sj@kernel.org>
 <20261128222959.585723-3-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128222959.585723-3-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

On 2026/11/29 06:29, SJ Park wrote:
> Update kdamond state file write handling function to use
> damon_sysfs_cmd_names instead of damon_sysfs_strs.
                                 ^^^^^^^^^^^^^^^^^^^^
One nit, the commit message here says "damon_sysfs_strs", but the
array being replaced is actually "damon_sysfs_cmd_strs".

> 
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
