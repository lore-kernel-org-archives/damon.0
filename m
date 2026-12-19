Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797654297;
	b=d1uQXu0NiDi/SWKZdlJrWZ8tcVlbecM7enmfpffrBDWCQVbYGstoSzFOp+uR3j74CHkl
	 a13pd/NTNbe0WU2FuBAUzKGhZsAHE0BWPxC4/2b0Qux+sReovcCLADPW7qypf0Rl41pJj
	 8EMG/X9z59L1oCjeSq+gx8R7hufW9Xzju5bIwSDdE+3Z0id1p5KjsJRANPvW0cab5IHV7
	 6hRwX2u58AHtetEO5L/RvbdALCqnCHdRHmjLOWa7JUBd7zOrbvI62fE59S9lYddXLeUfL
	 EEimmT1s468rfjfB/VK/NusgZODoz+iXgrR3V61HvaImvK4YLk+gQzI14tWktuPJIxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=HJMjMOT2SJeCnbUwEjg1mpJPmx5LVxvoMDjf+auyiSw=;
	b=JGRV32p3LckDy7LhNusHWIBfNePPXP36/fx54FWjDgQx8VcDgRNZYCyrcKB4j0pKkDwK
	 8bnMYgQom+TK5lfKSmCScSuBi7Ex8s6NS2OjUbC9U1+4K00twwQ7qJrBapX6ikix7ZSW6
	 fUWPcyWUs0Mqai7Ewro6P4pU7tiZsHFZLf4m0ACHHPwRnS9OD3hrRPeicJJKkVMtkCiuW
	 oEDUP+5s0AI4l5qkBLgMi9cNaiqWkiOtKE/A9zKBLtTHzE7sWR5HJEcwxkpz4f+A+6H4Y
	 52pqDBtGLbucMQ8MXrSFE51Zz75aSvV3VvjceCI2qx6/okHJRvs/f+5mv8vhsa8t4Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=COZLS9wC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D022C606A331
	for <damon@lists.linux.dev>; Sat, 19 Dec 2026 04:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D022C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=COZLS9wC
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c568849c81so1446623e87.0
        for <damon@lists.linux.dev>; Fri, 18 Dec 2026 20:24:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797654295; cv=none;
        d=google.com; s=arc-20260327;
        b=LbRcVoOvDdmiJrPgk224rXznKzYmh9CNi2Bj9Q6vfwh/cvc/jKPZpG7aKkFbNdpphs
         6Of6c8MIxtZ96eVetXtTBdsrS4JmLRJgg1J9XpPbg6+Ra5Nqae38d1e9mJXzjeZySgAd
         blU1Z7nmXw1RKeQfOXQ+JO8AxVqH3UVsFEoJPV8YhRVV/3GrOpL8tvqw+EBu3L5LTEfL
         36wfWzo5F/9tgd3qvdn2zZOK5rpZeoxLr4/dOiczkqxbmBREbQmXPkI7uUiPV5FpUCef
         OANZDuiBpbKlSqTgF2uJMJ5A1xDNvuVfGlUMLSGvuNt72Zvxy29C85ahxZTJ5LtCC1q8
         5fUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HJMjMOT2SJeCnbUwEjg1mpJPmx5LVxvoMDjf+auyiSw=;
        fh=0uL8UjY8n9wgon4Adtslz2Cv5GdGiuEX5Cj5iSwxzdU=;
        b=rn89r6vucy2ZPQloZTapg31jdEAtoyoaBAA4YfvAN+UXj8dT03b89+cZsBEZgNdzyF
         p1f29JKBecKN/zuB1GDE6+n54xVedTwXFD89A2EskSm+iPn18UdBTBO2p80jOeeMXSTO
         35HIb/JucgAaonW6XMtyDYUSF97VYMKQqkNy5l2ITABbph4FGxLmh5ZjIucMTRrArbbH
         l/+A6iz8Gk2Vb5YPoiWmcyZBzesG6pGy8NM+3QJ21EGwXbl3QZF7vaGS3KwvyPwbgKrA
         G66VbX+DaQPRjU6BtqT9jcLMUUPY83OuwDZ89U6lyLjGWgD1k+2I6MuXmwEYvb7u+3Vf
         kfYA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1797654295; x=1798259095; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HJMjMOT2SJeCnbUwEjg1mpJPmx5LVxvoMDjf+auyiSw=;
        b=COZLS9wC6U2OhIL2UQJX593tGMjZV7YIy8OUahS6m4gVnSltJSEMZ5uo/3ZzSgVIlb
         +GL/hu+TpF/4ItOtDqUkVM2XaGcduWw0WxNeJM1kW6+P6+vu/jEc/vLUsXh0PHm4vp2A
         VYJgnPk9grLnpPg+f6xxV7mpExocBBTZQ/YtsoYVp4vjaWX1sMB7ikO7emrCkW01txCZ
         S+icqW/6IcPmRugNZ7zb/HOPV+INgADJbgvlYtCyuNL6sc75OUs/yNo4haWQ3mT/8B5B
         e71OiwzUajrN3iIzCIqrMUCcNcppuHEQs0gcKl5AxaTzXX1Cj7ulPdjvznCcoQVIO1eh
         6Jfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654295; x=1798259095;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJMjMOT2SJeCnbUwEjg1mpJPmx5LVxvoMDjf+auyiSw=;
        b=KLVN0G+4/PvzZc4Ch3TM/YwWn39kdlQghPoab2KUhP1PWcQQM4y7pM9IvmBneX1SRq
         LcdjgJoyOn40WD3143N6afTkRe/HGmBEXuoDKKpuaCOaTIW0TlH17SKyYbJabrk6Gr+D
         c/VgI79Jla7CtA0GVfZ+iSg7x0eRcXOHpMwHaM7LoGYel7wKDuFU4xWGmya/wawvrfhS
         cH3OCTC8tzIu39QPk2Hg7I1AwXHpX0kqgsX6w03gU0TtY0T9tXVwQJTTiK56LxhEjC7l
         Igfo4BrAGrIwICURhvm+Xd+LXBV+/uKbxX8HOnpN3NsqBBHtbxPxImI7EZqr7YYL43AK
         M1dA==
X-Gm-Message-State: AB4q+uExaQ/fSGfaiWYwghGC0b1XeWPhDs6NTTZ3OqM7z3aJjuBJzM3S
	F8UEaOJWONg1M/XP/DsP4pMLIl7+GzB6+BKif6Ia/oVr241rUu8MzBdWpG0RF37FOaFg9WQZvkL
	+n5qwEnrrIw9LApQKR6BazJfbjr6tHIwL+enz1ngJPg==
X-Gm-Gg: AZFdTZdhneTGJ5QYOgxZVOOfnUWMfIaI2FSmil2uk12J4A68BOoeMJQdVZZHTKW8J7H
	uzIzKH3LDOkAHCyDZAk8MnAOlRMAHiwOszK0Phnfco3YE1kNwyyNLUONYQ1vNXjItYI/ejxiC/d
	2xbyFE4UN8JsH2t0MGuJiANEgG2sRHvD+1qyNBFzJJP8C9aUWIwla5YXmwmeY3PP4lVE8hxHc67
	iApgE/iKppZzcOtHSKBEeAThnrom6uhXVIm57WfVSzCzHnAUW9do30vwCPDYd5azKA2f8LLGa/F
	YmpSQRcdITThisWca254afLMTiJrpeKMnzSR5HyF3RnhClbX0QKf/7qyzxA7OOPR9qLaoUnMavH
	KYqJOIQ80NmRruSLtOlrqs5Fnhq+iBEFDCjwSrlgC3TwBEYSzCDOqPWRglyc=
X-Received: by 2002:ac2:4e05:0:b0:5c3:a802:4056 with SMTP id
 2adb3069b0e04-5c580a38a0cmr80144e87.35.1797654295055; Fri, 18 Dec 2026
 20:24:55 -0800 (PST)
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
 <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com> <179683654190.630058.17035695178112558014.b4-reply@b4>
In-Reply-To: <179683654190.630058.17035695178112558014.b4-reply@b4>
From: Arijit Desai <arijit.desai@crusoe.ai>
Date: Fri, 18 Dec 2026 20:24:44 -0800
X-Gm-Features: Aa3M54oWJEgZahhpT7rsYERuK2EV9Ad9o17YjAPbJu4T0FV4s2woZBPNmDo6E3Q
Message-ID: <CAFb32_Ax-zueaN69FuMF26KUnw2sJePDzXaCm1T2LgMP0SoOaA@mail.gmail.com>
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out memory
To: Aveline Noir <jm5905938@gmail.com>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
	Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, sj@kernel.org, 
	yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aveline,

I sent the patch you asked for as an RFC on mm-unstable with FG v9:

https://lore.kernel.org/all/20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai/

If you have time, could you try it on your setup?  It applies with:

  b4 am 20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai

In my tests, MGLRU now counts the second and later swap-ins of
repeatedly paged-out memory in PSI, as the classic LRU does, and a
DAMOS PSI quota goal works on Redis. I would be glad to hear if it
behaves differently for you.

Thanks,
Arijit

On Wed, Dec 9, 2026 at 9:18=E2=80=AFAM Aveline Noir <jm5905938@gmail.com> w=
rote:
>
> Hi Arijit,
>
> On Wed, 09 Dec 2026 08:32:39 -0800 Arijit Desai wrote:
>
> > Happy to turn it into a patch, and to share the diff and test.
>
> Sounds good, go for it :) One thing: FG v9 is in mm-unstable now and
> it drops lru_gen_is_active() (active is refs-based there), so you may
> want to base it on that.
>
> I'll do the DAMON active filter part, and happy to test your patch
> when it's ready.
>
> Thanks,
> Aveline Noir
