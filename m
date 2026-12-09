Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796833973;
	b=PQUCvzwH1lMPjZGt4X9BdO2ZIRYvDW0Ib/N++QBMAczhxjLnFETGTqYuJ0qholtNE1H5
	 5Miw72IL7yUnvGfbqX9dNiYQnVPTkOje4BLVB+K2kssOGcmJ9e7xh2bOvxaAQM8J4nfZd
	 uKKPvGdV2AGtL4gPGdtlb5YT6+p2TH2q365NaLmr9RHaMU0c5P3blXumclFeFN2V0Y9Bb
	 5NAWVFOUhglg6GsDWkzFRLEC9tcXO2c4OzWxC4QKPi5k8Am9NWKLQlg9+ad6gaBBpPm5u
	 gMsmRJjog7/zVGtJtab+bpW7BYqgUg7RZYlLVZ9aTtiRT/uSr1K+qdcIHDgvzAe2GRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=y1/RfvtMVZzhqdUkAPnSNnyG7Dt2svUY0VSna2WJeos=;
	b=yFlkL8Pum+0Q9QBYfTvfJJ4jl6ysDv43nBtiFNwqBEhbZUcGNJDTXu2Zn/JwrR0gAF4Q
	 ScYKsq8IBINapT6bkiEgvZ/K+iL7yfhscaIVKL1dzArCEXyQBza4RvplyuLjuVWhMYD7x
	 m7ZxOUvxYbLsaDcMvt007GBVGhDQr1hCu/nCt3rQtz9JvSkB1EtVIoTWiy9i5mnXMDUV8
	 ZZOM2ITRUAbdbFuxpNR9xVGgHMcjRQKCwOabsPtw+mC2zTM/Zhs/tQTlIJVfX3p9L99QZ
	 Af2b2cmqx4p4X1g+a3+1povFmlaHfDtJVQTsGvm99uDwA8SDR7udYiDhTUzi7Jv3NHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=fcZAYT0O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF506606A330
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 16:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF506606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=fcZAYT0O
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c37939f91fso27151e87.0
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 08:32:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796833971; cv=none;
        d=google.com; s=arc-20260327;
        b=WPCk9lEO/b6y9syxZIUR0fWsZYdrgYAz6YJJo8akYrmVbdwnZUIpGd904UzbndvtrN
         DyPEbyVOeDHb1pn7mmXnu4pPPoG4an/e7gt/xrHzkg6XtRxXiszsK/uTfVJxmzeMo1G+
         ECxwnokxLt99R6LZr6rhHCbznxOXPFCQF+jKbXaShclDusadEjG0nBcR4sns1ZfE3y/8
         8YCtzHpvqP6i9RsKVnFwhMl6V6vjHguOl/esob2umWzz/gve731T6lCfja3uLZ8UyWTG
         CyZ5kGQi7lKIz819C3ZZx4ui+BguS1K3tNgFM+tvf/8RTEgqiUNhWsPA3qmNxJEgOCTq
         Jb6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y1/RfvtMVZzhqdUkAPnSNnyG7Dt2svUY0VSna2WJeos=;
        fh=0uL8UjY8n9wgon4Adtslz2Cv5GdGiuEX5Cj5iSwxzdU=;
        b=nllkfgYD0wbomvd0/vCN6dcTRyvz+M4TudeGiCdAsf7VgR3K/SL+6QU0hLCB3AdJyv
         a5UwT1rLVACbAwv3ENmPp4Gx/69UurWfA2xaFOfKbHi1EA3A/iteWdot1esoUb85S3i+
         J7alkKKc3HU/3tFwa2NpVV3uyoBSgQVxy36rCAzvteZ2mN5V1ibCGixp54h5zSirVQau
         62nDSo6Qm+cXRdZQ/ebQsOBgktfIs58gjMYnM0kxgDbLh4b2oUydvo22DoXekjlmHCgD
         qAKvc2JHbPWEdl3b2oXtMAWxboeXMDBZtU/MegqYAvqjynlnkWVFs6qa3CPIy6BuY5N2
         flvQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1796833971; x=1797438771; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y1/RfvtMVZzhqdUkAPnSNnyG7Dt2svUY0VSna2WJeos=;
        b=fcZAYT0O62vTglBrCwaeGcLXDVWOoaqdkP3QERz5QK1l/59l4ckh8WM53FyFdZjrP3
         evF01dEIt8dT/pNMDXpBsHVcq1uCgIeazF7uTCB8AOltdm0Sup/+5S9N3zXGu5nYPNxp
         S00XOf55YPjBFYrP9btI5D/9OoP887YRsHQJoS0LiWn6GzaMNRiH/D7ioowRHnTwL5pL
         vlgJ1BHOJ2igOEbSudsLtCObDupADcI7mw312lk85CjPj/rtsWpU85RP5/6Xbs1oZa8N
         CxLpyOMLnq/MbG+1c7b3xxqx8H3RC0VTazjgxUUSpnYEg1zNubJZrzaJIOaVBjR/Jgsz
         93Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833971; x=1797438771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1/RfvtMVZzhqdUkAPnSNnyG7Dt2svUY0VSna2WJeos=;
        b=WTwgjQR6cEB6Yu/gGokVOVQzyUJJ/q1xCUhijqYKZgSLM4ZW9ZacBhJajVT4rVdoQj
         deZEywuQhe0Sll/T2eNad8f0WbXIkAw5b7iZxleSILngTptnKoFaavwHEP1C7/NjMMiL
         xOYaLPK54Aef6NSORPqsWQIhe3hKzlE/vPLhMq8bM7p5xcYgttnjTP8zWzzN6IeRo02D
         3oiUIBDllh8Ki4tzw5L2JQ3khPWvkDIcGl5sDEKv1qaBAKEA9Hol7KuNLSi+URrTrGFM
         a/ql2SvAEuoARDpFUQun866A4M+T4ki3OS28HXmzemv0bceldez8xUNzzibiE5xtrby3
         dijw==
X-Gm-Message-State: AB4q+uGMI+3mVKb9YCsQK48tpdGbFqrJvpiB2IyBEFQ4QbKWyI5hfxrh
	EdnUX9jJl5Av5RKVCxH9cWHKy/bm4sR6HsUL0btRy2zqNjVC32awcKnApKiZ3ZaxEcdkRSOBk/n
	hNfXbESLjRYZHx9868twl1tx6di2qKPGWED+fm4VFFw==
X-Gm-Gg: AZFdTZeSF9i2W47DE2EcdsY+tvz0Kb8OIIzvhAixMIBPu7j+/2QaAj4YDDewipyhDvN
	4k1I0Za94eWlmYRoLUXfriqBiA6mS5ANpk20NeKNsegOPqsCboWz0LXVL7mw/8XIDx/xqrF9Wm2
	zFjTf0NUZVD3OvxFHXDYbGz01OEGdAf+EQDndQF33H7LF65V0opzj7QyZ5EpaQcCvEZ2Pk62Xwp
	JNoYIOAfHBQwKWYa6NXxiEVHSri0AJzNtCL/zeMystIGViKT+ZF03w2x/x8ZFQ20bygBlVMfBPu
	Ma8G8YQH5mNf8+7iJK+12Vl+5KlgwqOsRjnCTSwgKkfueteUDJ8p2JnC1kafIJinGjuFI+482da
	DxFvYWhatDkjYH+0ZTBThsip7wAt9l9iGtTcop736dsEMk/Y343gCcWECQkJMNCCgFegrW4A=
X-Received: by 2002:a05:6512:234b:b0:5c3:6228:46a0 with SMTP id
 2adb3069b0e04-5c418eacc02mr5478e87.1.1796833970883; Wed, 09 Dec 2026 08:32:50
 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
 <179681450814.135692.1840946302951004101.b4-reply@b4> <179683307705.459353.15076767731974111661.b4-reply@b4>
In-Reply-To: <179683307705.459353.15076767731974111661.b4-reply@b4>
From: Arijit Desai <arijit.desai@crusoe.ai>
Date: Wed, 9 Dec 2026 08:32:39 -0800
X-Gm-Features: Aa3M54p7g_xyAaHVgUj5wIg8EYz_S_gjkd0wuRlwmOGXJe9100FflYYOw6i0jxc
Message-ID: <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com>
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out memory
To: Aveline Noir <jm5905938@gmail.com>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
	Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, sj@kernel.org, 
	yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> 1) Count the next swap-in after one recent refault, like the classic
>    LRU does. This also counts some read-once pages.
> 2) Add a separate access check between the two pageouts.
>
> Which one would you prefer? Looking forward to your thoughts.

Thanks Aveline, good to know the active filter breaks for the same
reason as the PSI issue I hit.

I tried something close to 1): on MGLRU, treat a folio as active if it
is in one of the two youngest generations. A page read back from swap
lands there, so the next pageout keeps the workingset mark. I used it
at the two madvise sites and in damon_pa_pageout().

On mm-new it made MGLRU count every round on all four paths. On Redis,
swap-ins dropped from ~500k to ~20k and p99 from ~0.9 to ~0.4 ms.

Ported to FG v8, MADV_PAGEOUT and DAMOS vaddr also count every round.
DAMON_RECLAIM counts only about a third (one early run): folios it
fails to reclaim seem to go back to the oldest generation, so the
check misses them. I'll follow up with a table.

So 1) seems to work for madvise, but it also counts round 1 and braked
harder than the classic LRU on Redis. The failed-reclaim case makes me
think 2) may be needed too.

Happy to turn it into a patch, and to share the diff and test.

Thanks,
Arijit

On Wed, Dec 9, 2026 at 8:23=E2=80=AFAM Aveline Noir <jm5905938@gmail.com> w=
rote:
>
> Hi all,
>
> I looked into this a bit more.
>
> On Wed, 09 Dec 2026 22:08:28 +1100 Aveline Noir wrote:
>
> > That matches current mm-new (fb7215802075), which has the MGLRU-FG v8
> > refs rework; PSI still stays at 0 there.
>
> This also happens without DAMON. On mainline and on mm-unstable with
> FG v9, repeated MADV_PAGEOUT and process_madvise() on MGLRU leave PSI
> at 0 on readback. memory.reclaim doesn't have this problem.
>
> > I've tried a few approaches, but this seems trickier than it looks...
>
> Without a scan between two pageouts, a page read back once and a page
> used heavily after readback look the same to the kernel. So I see two
> options:
>
> 1) Count the next swap-in after one recent refault, like the classic
>    LRU does. This also counts some read-once pages.
> 2) Add a separate access check between the two pageouts.
>
> Which one would you prefer? Looking forward to your thoughts.
>
> Thanks,
> Aveline Noir
