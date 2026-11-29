Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795914792;
	b=WNIUkvQEdfIpepECVwGUO81s8m+IzRIi1R50LDqVhZgkJm+xmNkdEcztvn9O6vlqYW9O
	 NhQwU/rXXbYRuTnov86d8s9Sp6exogplUAP3HNHj7dBf6d0fBBvFLSeUNkNYXEEy6Ji9G
	 QYN+jQYvKqZ29itkpuOi1lD9Lb9xgVgyl8GUkDsCxvtJY4YOFpheEh87ho5c6fRnBz4Aq
	 dMTjSVHi6ynHCpHnD1liIpz1+z/dWsmiFSJsLgyoIgWjIhJgvI+qbF6fz4lmsr3PCPTax
	 tocbPgqqNZVFenb2wNvUqMiTCy/HU5mSJXYBDxUSnpmeVx/+UFPI5MQBb6wmvk7EX5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795914792;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FA08FudsSlBvMXS2C5u3gqcxR5w25G1xTlWLqc1T86Y=;
	b=QrViQ9S14pxvTzo1NVT4ij1/GjzcNEG3Ri/O0iZPYwEpWSSg/nrQWWMYpPTPX+WyVTKf
	 1xyfsgrSsURzpDb2qtgmMV86yjaeXp65czxA7kcTQOZbB4CIR847C2ZDajkNKJzewVMNL
	 xkEo1E96jV4vxTdRTPhnFmX8cKjTfq7EOO3yLL22WREJlvCWyPaiIvN0gsCTUxO26EQCh
	 HkeDk1sdB9VYkSEncrAB86SulJMIPh/r+/d4JOi5YQ71CJM7rVVW0ht103n/rXS+b4Cuc
	 ArQM+PzZSJ/yjIyg/urASgn20MD8Sr7g7TCxF3vD8YVgPLIBfPgT1SrpuZcJp2QaMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d8wTOdeM;
	arc=none smtp.remote-ip=91.218.175.46
Received: from mta0.migadu.com (out-46.mta0.migadu.com [91.218.175.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D5E606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 01:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D5E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d8wTOdeM
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=mhma8ZMVPPr+dNRKcO2MwkEVx2tao2QV8hwAmznu09M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795914789; v=1; x=1796519589;
 b=d8wTOdeMLT1dTreRaA8/3QGnX8JAjVgXS2dRo3Y6pYMt5meutnqlX/Or8yxfvTva23rBkWOg
 6XZWpUOgS7zjlBWfh5D4OHRWdXiYlMD9mucJ7yuVs1g/6meGo+LJmFVquUSXvzeILbmfK+34zji
 W3vcHSBb3FmhBNqs2eEO9JYE=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c131e3c24af56867;
	Sun, 29 Nov 2026 01:13:09 +0000
X-Mizu-Trace-ID: c131e3c24af56867
X-Migadu-Flow: FLOW_OUT
Message-ID: <2b430f0d-a330-4c90-aecb-170070071bb3@linux.dev>
Date: Sun, 29 Nov 2026 09:13:05 +0800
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
Subject: Re: [RFC PATCH v2 3/4] mm/damon/sysfs: use damon_sysfs_cmd_names in
 state_show()
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev,
 linux-mm@kvack.org, Lian Wang <lianux.mm@gmail.com>
References: <20261128222959.585723-1-sj@kernel.org>
 <20261128222959.585723-4-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128222959.585723-4-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/29 06:29, SJ Park wrote:
> Update kdamond state file read handling function to use
> damon_sysfs_cmd_names instead of damon_sysfs_cmd_strs.
> 
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

