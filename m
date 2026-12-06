Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796538856;
	b=yeQwxMjkTjfUYOl+wfp365fdwZd3AwctcI1tdCk9GpTsJ03L2QW8D9N2yA5PL9kQJbWa
	 laHKtXUXabPEiY3ZzXL6LJpMj/pVPO07oSC1jnEVwBEi+v/T6dehqdFMK9awGdGXwP7l6
	 w0zUHXKlVM3l3m1xZMK35uFMvuPul76Rp6wlCos4Ati1ghD1ASgsonuIukDp9FhjfOnIz
	 ibmk2Dx2Lgi/xm4MFyZBi77UYgqpI8s1W/pqaeErtLPJSrWtp3sQNcejMid0Bn0PZ25km
	 sns3cTUTwE0eb1Ulq437t6yfq4k+oPf84jDdBZxQMkSmga14Sp8pXaeqGKURwNb+/uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HyMb7n8L1MjJuzJPSThVhuV7SiY3muMLN1oNWUIQMNg=;
	b=JDN0DlQhs88oZ8v1rEn6kpLHT4suDn6hdk6fY87qn+avHIQK+Um2skwwwtbx7rMUNA76
	 Gmo3YPRHvJfWYUIOt1NuLzDrR1CrSzkaJ+ITGV3OaiBuigrjnjgOE8PBnt77wczSdAhGy
	 oq0taa7y57uYqggJAiZBMVpeYtnbwP6rggbWL5/oyRpWl4GmAAValVxoP6ObhZhJEBG+R
	 Ocl/mSUs73qN29PaF2lz1j/1dWG9Miyeze8jvMu/6h0vmptOuvPcJhUqbXWxM776cVhR4
	 0EpYk6iu+ZyRRRw+wy2tHnon2ggbvpc0hhPrhk8fYYh3SItRaSJ+0X5a2DWI9EVp7bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJXet6Z7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0012606A31F
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 06:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0012606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJXet6Z7
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-4b94bb43008so291624b6e.0
        for <damon@lists.linux.dev>; Sat, 05 Dec 2026 22:34:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796538855; cv=none;
        d=google.com; s=arc-20260327;
        b=a+VdSWb8WMMa/NhV6BQ63x73X8rd/kfyVQtdvzfygL+1hAGFO/lXsqMq+vlylPZEdb
         JM6AKGlrCwBdCNAdLJrs5dGM7wLgvjcJFnejZgVuVnxLmMwV9WSiJxGDfqKWgjln9N8J
         +zw1DXjy/K/tBUx3XmY5gY/HY7ky0ssX3keY3drpQFmClQV9fh+NYNf+YUU+ukxXwCLG
         tBc/Zz/SbFGBzZRLsxHFt1h2MVqUcEUz5W1sYrGDwMJSVUYDeoBcKNIgBbglzFZMdap6
         K0mKoOrqW5j/8HOlxeYELaRwEZY4s8b/NjUsBmHa0/EiLlOYSeCocwFvtNGHD42Y4Bby
         mW/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=HyMb7n8L1MjJuzJPSThVhuV7SiY3muMLN1oNWUIQMNg=;
        fh=LG/9dGDAd8zRCxNNF75UPZkvamYVUKLuPJqXqbsltO8=;
        b=quOpylyezpIpZVOJ1cpl/b1jFVz6Z0UdkAjUkcepH5wl4TCRbopCtPJKCgWm4+EuCo
         WurAzD4PMgwaCcI5myp/LGIsS48+WEvZzFYE/GT/S2SVtJMcHkB82Vo8PW4iiO+hC0Rb
         qO4UO2wd06KkZj/j55WGkup7priPbKRr8a6EiBlFSSPwm6r6MUsXdBy61OCFdtohGEVk
         13t68QcXwbzvS/qTvRPSaTQVlkEsu8JVGhzexkNv+sZx35acYbj3mPE2WyENFczOD/WM
         HcBVTak51MRT8dUKum61Gk5ahCOOiOQY1kTsSLqXjjwrTv78nIat+kmq7171l4kdY1YP
         UbhQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796538855; x=1797143655; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyMb7n8L1MjJuzJPSThVhuV7SiY3muMLN1oNWUIQMNg=;
        b=GJXet6Z76f9osQQn/iEOqplJg+VWZHFMj00lzSIZJN4EqE24/PIjL7isAkwDhOkMGV
         Fx9j7q3N33tOey+44+PmUZK9cemYe7DqJkbEeNkJekomaDUzNKY+ykzXN7EmDw4bqY79
         0un96kBXIlv2NzT7VHWP8hKeWe8jH7rYA0qHs6/7gqBoo27GT4/XxDwAgQCHdF6ucG3k
         f9qDfC6nj+ylQncOKVMyn+SWTFOfIlftaYGi3muuzejufKU+6/Qi7Giqd5f5BXnYCCen
         eNDfznn98z0XMn8mbpDxtUvckBdy4jLgakIPa+Vu9BM++HM/zTdKU+aomOcQ8wF5LGpH
         T8dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538855; x=1797143655;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyMb7n8L1MjJuzJPSThVhuV7SiY3muMLN1oNWUIQMNg=;
        b=Okr4OTK9+5TPM2Buh4bE9pUXFNy6T8ABJYM9tuT+JJM38ltY3XoRH22xDch0aDMYyp
         XPS8wh4XVqvl4YjsNmiQ4ld5H8xqc86myVaFyoktuUtIiunSpQKQB0jDh572QSffg3rG
         jpYV7/8KUBVtQuKg/4CBdkSCd3pTuaN+FqCmYE0Whb+NMUmeNJOUqjZp72FR3RjrUzLh
         iiuTTrAcW0FJ4j/S+7uTVQ5pq9Fp5u0bncTEDvrxBXj/kiqB/Yiw2JZyIxu9zb/NtjtC
         kT3/wm2dB7oFpUSVBcNw9gvpDjcBCFLl3aDgcpoqJVBpFlbwIX/TR2F8jvvDCmgDuOGl
         1szQ==
X-Forwarded-Encrypted: i=1; AL+hErHBn52PYBnfASmUh2iPSNnOWGA/nj4qV58swd0v8apc2ff2oDUDaz0k5QyDBw4Ts+nW8Gy4PQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Zndm9VmXfvwrj2ho9VSAYsC4NQjEEomE7NnjNcZT4ZqACj2I1
	3bHuh0J+P2R96uxjuafnVVNvzl6L4tA8eOClbwuAI17WLDfMNpJXQs8e1tS1mZdpt63n/Vd2iXl
	6tMDVUXjA2Xo0zhx+zJtnftlC/uqE0e7QYW1MMQI=
X-Gm-Gg: AZFdTZf+lHmrPkOEDlGWqpRRBYjmHd+t/nVaz4CPbfayhhxeMQ9OC3XLhs2rIibfOiz
	xT4aRJ3GAgaCqgIuoNBMoVF6aCjQTSjoQwbacc86ZWuWdCXc3fDAr/TObkZZY1Zi3GCQrMOJXmn
	qbzuG7wZkNDSAnfR1M3pvwt5hwAoiiLlVLqudo5+D86+Hxvi+WsyOoi1L+Iii6xztWQye1Tz6CI
	oa5JQfJKcnLy1xU/9KOZWS/RY+GrZUsQLQrlaWf+kjNz/gNpCV6y54lFVtEwshezA/d3Pnl32j1
	vllCdIx7PEi1OHudgGqk+otfsPy2drbwSGvOUc/6RpZRnXTDU38wmaMZR0OxIKQoV3bAoGLhbC3
	ohnwtDdlzyAdEWBAuWa3O5pw4dK4AxVa2Rr4qcgf2dDXu1+PKZ+L9woB24YRmSCflHUKsziLdC3
	TAy95hThZsQf/hdITr1uCZWGdymck=
X-Received: by 2002:a05:6808:151f:b0:571:ceaa:3e29 with SMTP id
 5614622812f47-57f201a6b0cmr5288506b6e.0.1796538854764; Sat, 05 Dec 2026
 22:34:14 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 22:34:13 -0800
From: jm5905938@gmail.com
In-Reply-To: <20261206061915.294783-1-lienze@kylinos.cn>
References: <20261206061915.294783-1-lienze@kylinos.cn>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 22:34:13 -0800
X-Gm-Features: Aa3M54oiBs0xgV0sSZQSxxLL3v8MBTZQ5g14KLyZUuxbv3HVxvtHSwm3DKwiyAs
Message-ID: <CANOyQmHmPoNOqavHTMvf9PRYLvs0ByGwuCiyY5he+MmDAZ9xAg@mail.gmail.com>
Subject: [PATCH] mm/damon/core: fix pid reference leak in damon_set_target_pid()
To: lienze@kylinos.cn
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

Hi Enze,

IMHO, the code itself looks good, but I'm also wondering whether
this issue is worth fixing. SJ, what do you think?

For the code itself:

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline

On Sun,  6 Dec 2026 14:19:15 +0800, Enze Li <lienze@kylinos.cn> wrote:
> damon_set_target_pid() overwrites t->pid with a fresh find_get_pid()
> reference without putting the old one, so calling it twice on the
> same target leaks a struct pid. On failure it also clears t->pid
> while the old reference leaks.
>
> No in-tree caller hits this today, since everyone calls it once on a
> freshly created target. But as a general API it shouldn't rely on
> that. Fix it by putting the old pid back before installing the new
> one, and leaving t->pid untouched when find_get_pid() fails.
>
> Fixes: ee5a5b0a2813 ("mm/damon/core: introduce damon_set_target_pid()")
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
> mm/damon/core.c | 10 ++++++++--
> 1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 6dfa31cd2207..c04c9656193e 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -872,9 +872,15 @@ void damon_add_target(struct damon_ctx *ctx, struct damon_target *t)
> */
> int damon_set_target_pid(struct damon_target *t, int pid)
> {
> - t->pid = find_get_pid(pid);
> - if (!t->pid)
> + struct pid *npid = find_get_pid(pid);
> +
> + if (!npid)
> return -EINVAL;
> +
> + if (t->pid)
> + put_pid(t->pid);
> + t->pid = npid;
> +
> return 0;
> }
>
> base-commit: 43e4338eed2ded03cb7ef3f0652eb703ca32af44
> --
> 2.53.0
