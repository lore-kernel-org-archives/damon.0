Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796076091;
	b=N57vWt8XEPlWYNOYB62Th11cU3QdXZnBCAvFqqS4w15u2of7c8Fcg8UDhTqjdqT2DSaj
	 /9zD216F40HIrVq2j/JzuQSJMvV2BI7FPyLaoMjGIZV500wRzRnuZE03TLR7y0jFSPB/M
	 AicVCyIHWI2MmUYLw9NjoxIduLZl2a6DrR23/ZDrfCIEJBbt8780SJVR5ohGaGHCjGaUv
	 GhdOeJI6B38ksvvNQFUFEQEcmtkrr3hBsnn8eR/5H51S8zE9+/NDz/Q89VpBA9zaa0nft
	 Aj+bXhO/0ritGgXeXl3zeCJOg2+wtJGOqCzm9f59qnNr3UtYa6jEwCsYLK/Xfld0Vvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
	b=PbJo+cB4166x3P6GJrmlYbCmbfn5umhfVxxKyYEIGRINuPhP3vbR85Sva0mrbEMQex1F
	 8I2llJPyBtGXt8ehWgaHth+EZAugsk4QbkZc+fMVVzK/MHlJa7pjxKQ3MM7xXG42G/YMR
	 qbG+M15/hLvxdTe5+7h7aea3aD2lqPxoDfTwftEWjRFupB+bi1etNrBpaTGo3tMzSkU76
	 v8ysDi5El+oxYLrjOcPq8IFBRwwoiX1iZHImbStiAOYR6IGCxMNRM+5WHGlDv43UTE+Ww
	 D9dT+u+7s8GjfEhj41c8dk5AJFT6P3o6zVwpM/Nw0bkq7oLypZcTex/Kak6oe7EjecQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=BFKgMIHa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7DD606A31A
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 22:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=BFKgMIHa
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae417eb235so93549991fa.3
        for <damon@lists.linux.dev>; Mon, 30 Nov 2026 14:01:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796076089; cv=none;
        d=google.com; s=arc-20260327;
        b=JJLonJgN0FqyU10wHe+hWYeEah8H5LYEGzbXPnaF3HweG3ZD5kxu8QHRvkXm4iC0zi
         68VxE6Q4Ia+GmgQz6RR+pp5H3TrGlgEsk9T2WWePmDnRFyl2eEEvMjQvgmvIj7ikAlyH
         rA3WCTkLcpNqJwlueHdjdOdpjMp5JoEIdZYkBnQ/oThT25A5musHz6Nq3iQaYMYoxfUi
         GuLWHXuvlxGyIFCY8AywgGGf/SBIaIVrYs2UMkRXQyaNoD0erxpJ0rfVbF/i3Bvx+Oma
         lEm8CJwA8SVo8oNmRh08+aWlwJNU+WX+ZV22YdEVTv28/5gdocKgokpp65G1tmAHy1XZ
         atkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
        fh=ULbxzszw5JWPfwL3s/MEGT6kT/5PTdBbd9Ve2Hmo/+Q=;
        b=qIOwMRGtU/uM+qIUbctRTSgFPY2awy+LQCutGhtUBkbZxIPqAQAabFYmnZ29GwTD+t
         sIC+RH+znp1vPoHExNUU/CN56y3X2GbU88wuUKRXa6rfpOOgX/wsdCX9gy/8GCViLGtH
         irNdownZoHuHFc6MK8xjPu64XL2pgdKsOBRfuEyGHosi1tipAMe+WpEBo6l3v/peLif1
         id7Kqk23RpW46Lfj8m4XywaWnsovUZT2tR91ExOgKEh9tcdOw6rfBPXEEs8+0eLM9ewy
         m3dFfZZCstVb0p3QZjTLFuj9VV0Y1DZHJK+BRc7x6xkfjjjjmb+/Y9BBGIipQiffqIz4
         z/Pw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1796076089; x=1796680889; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
        b=BFKgMIHazNZ1OlN5ToAX/oK/P2f3u+1PagxmElbljf2Gog4ODt9u9CBEubfCVFggGa
         O5M0+lnmy/Xjoa4Ehyjwb7krd1bPOuYHtOwRkOCKOTY0/edSAZdnqaaCTznfBioR6h3E
         a/2AZhrGNFEwIwKbFoWMSyUmzRopdY6Qhdyiwsa+mNY3pIr67mgsCB+n/Gr0xozRr3hB
         Yqd2WYXyQ4iXjJGBd0J3b5kjvHWvnPgZloxFVq/AVbO7bwl/fYnxLMr8zKuupd9D3XbV
         zSdDPDOC4FdSM6K06e48XsyvVzgrPMIV2X8KPb5j6D+fDJQr2yOfFMhl5mI/jhWQiadS
         +GCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076089; x=1796680889;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
        b=XaLmqcxXkRcR0oUW78kjDOdLXQ35omLIItW3Lb0Zd5MWEyoxCZWrUbgsZXJgTjABQI
         DQ+xw0YU3JFe0kW7wBzAwRVyY3E7xnmhgjtQb6KZLPntHVAAjGJkEZcz0xPje8013VZz
         PvpfOETSt+1cUgeWxe5VHA/JN9MNNa1K/+bf4bkfw2B8XtTj+SM2ja7m/MyENwtp2ZGG
         U15s9toVulWNfeQGLPcfvSROYN+FBZmsu2x5A8D6sr7lbQI8yQRU0FDTTeTaIGpuKEAy
         99MZcvbQvC+iTuRTkCxjh4uNoyAK+FMc8gtiNXQMxbKIZJbuqfMtsgH9Epw0r424YWc0
         kzRw==
X-Gm-Message-State: APuU4Z+dTQY8QX1NjYDkajaT43hQ4Xkq9Ry21t3es9PPwcHGps5VVDPK
	79ttiVqJIN18JzT4gS5NZwg9ccHvfUpXCP/n1heoinVm+b6LVfdUn3TIB9Og55JgJ7KmPs1Knf1
	AZ/eiXN4164x5L2XE573FWqHrJaqbLMIID3i8xOyQ9A==
X-Gm-Gg: AZFdTZfVNUsZnvwwlGXqvOpyfx+zPCFkk63s3baDAQ4xseqL5jBf3dHnasX5abJasns
	Q9JEK4G5QfSCl5pLfxXjSVbjDkWCNP2RXWy0P5Tkn0g2MVMCfWkqedNI/4VjqTN2tpbQlAZbnRa
	vFqE4kmO8NqtixqZFSXUA+g/ZC4gYesik/o9ocMLmqTL4gNSRluj4eEhrUBDs4ASav4aKp8Hz5P
	A0ArMV6gJpvwPbmSagWhS9JhZG45eg4NCUyYW5TNI9Tnp6eJUUNwfgf4lJb/PC/szF0zMxVeQ9i
	zvJrO7OGxh4ceNSH7yzSA70lqOEIW97AgvIdhNnjaG/30hHfC/3PMuxzraXO6GItDwuZmpEybkb
	3FP2x5FqlxYOBHM5meUBiveF/SKWEnse5vO/p1wQ=
X-Received: by 2002:a05:651c:4186:b0:3ac:efb1:6def with SMTP id
 38308e7fff4ca-3ae7f9f7df0mr94315161fa.12.1796076089295; Mon, 30 Nov 2026
 14:01:29 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Arijit Desai <arijit.desai@crusoe.ai>
Date: Mon, 30 Nov 2026 14:01:17 -0800
X-Gm-Features: Aa3M54p_32gKQhjoOHHIt48eCTYUJpvSWkFtVehQg6RBwijSzK6giQ5-TjU1AT0
Message-ID: <CAFb32_CXuUi=ntyNqKCS7ZPmqQbayLdHQuFNGgZs=VLxqSHskg@mail.gmail.com>
Subject: Re: Wrong example command for auto-tuned DAMON-based proactive
 reclamation, and solution/workarounds
To: sj@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi SJ,

(Replying to https://lore.kernel.org/damon/20261122202258.161562-1-sj@kernel.org/
,
as the original mail did not reach my inbox.)

On Sun, 22 Nov 2026 12:22:57 -0800 SJ Park <sj@kernel.org> wrote:

> A right approach to utilize DAMON for auto-tuned proactive reclamation
> would be using 'age_ms' DAMOS fitler [6] instead of the age threshold
> (--damos_age).

[...]

> Workaround 2: Small coldness threshold

I tested both the age_ms filter and a small coldness threshold on a
vLLM CPU inference workload.  Both work as expected.  Sharing the
results below.

Setup
=====

- VMs: 16 vCPU, 62 GiB, mm-new 7d1a16abe4cc, 16 GiB swap file, zswap
  off.
- Workload: vLLM v0.34.0 CPU, a 3B model in BF16, 8 GiB KV cache.  32
  concurrent users, 96 requests, about 1,700 prompt and 256 output
  tokens each.
- DAMON (damo 3.4.6): DAMOS pageout on the vLLM worker process, access
  rate 0%, intervals auto-tuning, 256 MiB/s space quota, and a
  some_mem_psi_us quota goal.
- Setups:
  - as-is: --damos_age 2m (converted to 1,200 aggregation intervals),
    PSI goal 1 ms/s.
  - small threshold: min age of 2 aggregation intervals (set via
    sysfs), PSI goal 0.5 ms/s.
  - age_ms: min age 0, plus a reject age_ms filter for 0-119,999 ms,
    PSI goal 1 ms/s.
- 4 runs per setup.  Each change is against no DAMON on the same VM.

Results with MGLRU
==================

                     as-is    small threshold   age_ms
  output tokens/s    +0.2%    -0.7%             -0.2%
  inter-token lat.   -0.2%    +0.9%             +0.3%
  worker RSS         -0.06G   -2.54G            -1.80G
  swapped out        0.20G    3.13G             1.93G
  swapped in         0        0.028G            0.003G
  some memory PSI    0        0                 0

No DAMON: 26.5 output tokens/s, 18.4 GiB worker RSS.

The small threshold pages out more, but also pages out some memory
that is still used now and then, so ~10x more comes back from swap.
The age_ms filter gets about 70% of the savings at under a third of
the cost.

Memory PSI stayed 0 in every run, even with swap-ins, so the PSI goal
never throttled DAMOS.  As far as I can tell, that's because
MADV_PAGEOUT-ed folios under MGLRU don't keep PG_workingset, so their
refaults aren't counted as memory stalls.

Results with the classic LRU
============================

                     small threshold   age_ms
  output tokens/s    -0.3%             -0.1%
  inter-token lat.   +0.4%             +0.1%
  worker RSS         -1.70G            -1.55G
  swapped out        1.76G             1.65G
  swapped in         0.003G            0.002G
  some memory PSI    10-30 ms/run      ~20 ms/run
  quota at max       24% of time       51% of time

Here the PSI goal works and throttles DAMOS, so the small threshold's
cost drops to about the age_ms filter's level.  The age_ms filter does
well with both LRUs, since it doesn't rely on the PSI goal to avoid
hot memory.

Note that "worker RSS" is memory unmapped from the process.  Much of it
stays in the swap cache for a while before it is actually freed.

I'm also sending a patch that makes DAMON_RECLAIM apply its min_age
via an age_ms filter, as you suggested.

Thanks,
Arijit
