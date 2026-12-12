Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094229;
	b=nfZB3n9yNoi3iipQJgJsgXv9bCDyK5Tr2Hhkc1zDoYbvxOVNA5yjSDF/XGNFIeRtAMGl
	 ngjijyQeYMzZJUGMFUxUSeqXH8UrwkHbJgIj5XItBqC9ZDLyUpcX2ybs6E8D1pgwWzATF
	 huHpuWIsac8G6mifM3/xRVG7qOGjnPiw5bnGtXB9jtZg1CtZhFMVm9Ybl+aNzaWPpWa/e
	 fqiQBtUlYF1XIClEcBN/b8dqu5mckzbLW09PiJSmS+Ns6XICxUZ7It7vXEGfKdPetfWBM
	 stnUV6q/4k3P9bmKgveTkYHCN9cfVgwfE+iOSczqqNkCNTvaMoWX/e8Wxx2qI4ZEmjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BsyEpBYI7QHoQ2aejUXdsjExdx+taGJ/9vtHAGtAiFA=;
	b=gbKOsQl3FkygxNOj2a7cZPo2WD1uIOeDdEvZyRc78i0YEp3VG16M62R1VCfmX0r+pRhC
	 m2U8MujPR4SLFDOf1ke+RKgylDXZLch28HlN9oKeV5dV6209fepe7nDdvYZWCHqT679UU
	 A9MfVBF3LerDZlYQO48vh3ooDHnUoJp2XvrlW40DcdEB70psYvgzpD6QaK9PW2Mbl9EVA
	 P3h46/KDUXl80G+gw45ci+98Q4YoC6D/fr2HaafdPFEd56lG/cVZI6PU07k4s9/elldGZ
	 wF/psCetGaTOqtUYf03uTAK1Rqi2i5B9Q+JfoXkjwVrNHozJlXDv5xGQyrZ5kj9anBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLqXMVIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B08B606A31A;
	Sat, 12 Dec 2026 16:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLqXMVIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFFB41F00936;
	Sat, 12 Dec 2026 16:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094229;
	bh=BsyEpBYI7QHoQ2aejUXdsjExdx+taGJ/9vtHAGtAiFA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OLqXMVIuXFZhYZGJH0/YYyELs9qYniaZGt+Yz9NuZahUrPGKSZi6ZZDADBj1NCNLS
	 dB91kDqD2E3xphdNqcGyc67e22OWdFdEfWhndGbpj+dH+hTdSuXasn7IzCBtiRsI1w
	 HlEZEmqIlAi/TQPZf4ld+8Eh4pJRyAJUjoko50cv0OUY7BedXW8WnpIKrugSMPCplQ
	 DbG/SZC66ZFOGwUuKWYa9hYlEtTguwwe9O8qscLJXmu1vgUu7SqNUWR8PBTZRxpGMu
	 K8Ikj2i/KnVWWAlTDBG7PJ90AFkLBazQx2t2QlANqmnQEzixQ+wQqtRA5e8sVfRIsH
	 4OgTkEcP2BtTg==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/2] selftests/damon/_damon_sysfs: support 32-bit systems for size range
Date: Sat, 12 Dec 2026 08:50:20 -0800
Message-ID: <20261212165020.158703-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212083126.596414-2-lienze@kylinos.cn>
References: 
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello Enze,

On Sat, 12 Dec 2026 16:31:25 +0800 Enze Li <lienze@kylinos.cn> wrote:

> The default maximum size of the DAMOS access pattern is 2**64 - 1.
> DAMON sysfs stores the value in an unsigned long, so kstrtoul() rejects
> it with -ERANGE on 32-bit systems and a default Damos() cannot start a
> kdamond.

Thank you for finding and sharing this issue!

> 
> Set the default to 2**native_bit_width - 1 instead.  This keeps the old
> behavior on 64-bit systems and lets the tests run on 32-bit systems.
> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
>  tools/testing/selftests/damon/_damon_sysfs.py | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/damon/_damon_sysfs.py b/tools/testing/selftests/damon/_damon_sysfs.py
> index e7095c336524..ed31438e515c 100644
> --- a/tools/testing/selftests/damon/_damon_sysfs.py
> +++ b/tools/testing/selftests/damon/_damon_sysfs.py
> @@ -1,8 +1,10 @@
>  # SPDX-License-Identifier: GPL-2.0
>  
>  import os
> +import struct
>  
>  ksft_skip=4
> +native_bit_width = struct.calcsize("P") * 8

Let's use signle quote for strings, to keep the code consistent.

Also, what we need to know here is just ULONG_MAX.  How about using
ctypes.c_ulong(-1).value insted?


Thanks,
SJ

[...]
