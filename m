Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845421;
	b=F7imyuNmqFK2okVmTXgom65dnM5lXN+ON0vutOiaMYJHcnzSoI2fEyf5iGe+wqg3bJvl
	 vapX4hPd5cETgqswzT/oG57UPTGMmWDhjU1YqrxMCpUZBFwbht5NqgTTp/RAJdX2FRv5B
	 LvcyTWFZ5ihhkqaDEV6AVxqOEtn5MH9wqewOq7FzfTAxY5t2gu088kK2YCY/yjf2ZRtA5
	 pjqb8q+A3kvE02NfD4+8UfzdwUwjGmeaEQLYpTITLj1nuwimhA+a+dZiXxKRu7lY/Dny5
	 d73cGN2dE987iejWgOezujgbjIvaTbGypmCeQwb/2/yEZKTXVEsvnFC+fAmy/sEM9MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zxS+fqZuOmqXPzNRRda0fNOjWLYnzLZTLo29XcJDGw0=;
	b=vzhTYsL16dAMzDowgBV910SRw8jMDx2cNNQVeDEZ0c++vyAEGyQiheBysIK75oppU8sx
	 XNCdWPm9JWW4wQpKtxpGB++EqGKtc7TzbqtvSjxA8OqxUGIkOvdMPyohRmY+aFjvZZi7S
	 zV7sroQAcbk+QjXqKhSKr4JKY84GaZlJa7izDuRAGKVzWBQKAo03/lxJlkg/DvlaEPCma
	 +5tSniKUz4vNwXeHFoGPc/DpRRCYi8ftisiAgTqEr5Rdfi/3O2Gs6gjBUZN8iNPAmnASr
	 K4RZMzpn9kZvayj8tdP+kcBlM3q64JlK8cFO3MYkN6YE7lbFHx7G36zy5VKY2MRzqZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucHZcmyC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91EE606A31A
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 09:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucHZcmyC
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1cf7d8e5aso894328e0c.3
        for <damon@lists.linux.dev>; Mon, 21 Dec 2026 01:30:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845420; cv=none;
        d=google.com; s=arc-20260327;
        b=LC4jx1SvIiUKPq1UEAdJNkDAc7IhZi7NJcAVX6HeCbIfJyYVEhAjGa/Yt8++fAOfKu
         0WxXAgzAdGVZdELdHuNv0lJyCBrWkmGB+3Lfi6I88/Hfj4GZOg8xLJ0MxnjQ/sUG4ENS
         CB5RxW3OQrSfO2zjraVcL0BohtHRzW45NX9Qa+LgRoHjYsB9kwq0V8625eOIJ4WP7WdA
         CdCIGuxlYAEEcQ50It9IhAng2ZRlWNAvGDsxFQHZrYQPQqu4qHr5rld9V2KHnTbZzsj3
         YMKXGBIG4vymep0veJQNQFEE6w8JeOjpuwMHfKE3Cwl+jqA/LPqwiSOrSwcf4bIZF/cb
         Tgzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zxS+fqZuOmqXPzNRRda0fNOjWLYnzLZTLo29XcJDGw0=;
        fh=xGtJHYdtnTIJ9Pt1wbkHwhPzQoUH1Oix4/FGqDnlKi0=;
        b=HnCDLEEwW1N0uJMVcqGdhYPoxqzUcpBizdc3BoqjaaCxpHh6LLwxi1pOOKDwYxZWF1
         Fo9JF/tUObYidy5+3Ed8jghwFKLngL0nUvAmEJp7lN4zsTXCKD+ZSlNuC0quX8xDuWvH
         PETLIEqq/TDrdAqaz+YMjznfWpJlJpW6bGeuJSXOKfqnlwzu6xMUhQVP+K85hN6ndSdM
         u0rkthRD1/jMXmgePfUsnx++zfw7bOjVaaNC11VkxKXn8Vj4iAA6LyA4fQBFsNVGeDWy
         q6ddH85J56I6E0TvIW9nGmbLEfX7gJ/PN/efZ2BLyEyJckv23VRgQxSFP+HiPYMf1IFg
         vpMA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845420; x=1798450220; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zxS+fqZuOmqXPzNRRda0fNOjWLYnzLZTLo29XcJDGw0=;
        b=ucHZcmyCYzzsIpMaWc0MfUMyZaXjbOqHWAx+WmfWuP4q5LO/9paUIyXRJkXwWKEDvQ
         IluzT4uoVzYfWwCJZxvp5jCudJT7MROzcCPUNUpovwdfEIhFfxXOydSwcjZK3aw4py2p
         lLWwgT6ZmkONyyhZbUbo/9ADqvrO7NJ70F13JhBsg3VlHb+yf4RFh+pxA9naYyVngcEU
         CiDHYqquchjvOr5qpkvZGtLjqxtAGb2rpVuGNofE+zifK7wqqksjI0l1MiYbXo27/GBj
         z+skcja9B6fHVEs86YAv0HzN3aFprnbQowWNd0AeEdjoxApujlZZ6j1Apxdza8T5slnx
         Z/nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845420; x=1798450220;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zxS+fqZuOmqXPzNRRda0fNOjWLYnzLZTLo29XcJDGw0=;
        b=Y9g/1OE8GGghmEgitIVmZu+hrAtg37Jxx4WJwWZ2WZUL0J1jloi1h924gPXi07NlVN
         ewE6K+PI9Z6ljtGC8+pZY+Q6N0l1wwZ6mlrTNLG8yQ6gd/+3Zy67BJ9rhSRIVsi2KqJa
         9bIYsG6Uv6bazo+aCD7epeijnUsQhz8l5wOXoeLrpLTFLKGlPRtd1jxM5BU+iMB82s2M
         TkGhDHFBBUAxtimeZY6O2XnfBIRKFo7hKK+Ze/0DnwOhzGTVEDg5BY5p1j1Ofbgk8Z8A
         kDS74N8XEdyv3ileaXJWRy6yYWkr4F4MjCk2LtjwqfObUqZQwvHRARk/j30Wwxfa8zoE
         52WA==
X-Forwarded-Encrypted: i=1; AL+hErE6ldYHIfUwD6SEi0O3F5WuAMNDiR7Xq3xMwLRN/a798oYUusAmMvvdCl28xDHWZS/sg78rIw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEuNC+s/fyTWFwrlmvkWyoMlDFPlMJwelXYdJqIno8OXvuZ8rjf
	tkktgWDkYrMBVWL8b6WBxyul+pX3VHJT1Q7mS3WfLUtduxAawYO0oK70knsSt1kfu/C6f/kGCq3
	xFy2z6E/tI+YMotsN0XbTmQWjmeterUA=
X-Gm-Gg: AZFdTZdU4VpXZlKvv/3jWLMsaA6bg+Qli3N0GfDaVYM8CIf/5zZXGvWbaBvAf/msTj2
	m47delRgvfnL8GqptknOpAfHZmxaYw2jWLpiWEeMr54cWYox1AA0xxCZ2Rfs6V1bg55gpkTJInJ
	I+DJBR6hTwoBdBbs2v85+LAYxYsAG12MTPGDLLFgJuSUxYzb4JXT3fwzPObVR/9F6FzzklSNxEb
	KrjwA8jTGJ7uw258ZCpNqeNLKHotOYLDi6yS6mVrLmQt2DY+ypcgdKxCEBQ8vhNUpooWTbljZlJ
	9r/UJCqFQBLlCy4DQaA0/s77MhXN5kwzHj0g9DA5ywHlpcIdf7QsgB1Zy/E48n+sNRPB5w5fF3a
	YyvbKdtabp8oatnQEaGIcniYdIFU8bMrxPZCBRYP1bsYQCxrVJZ/Ts/UajNziFbdnhCrPzxmBOp
	bcq4TXUfGzVOwqsw==
X-Received: by 2002:a05:6122:f1b:b0:5c9:66f7:2f23 with SMTP id
 71dfb90a1353d-5f1d886e3e5mr1765819e0c.2.1797845419682; Mon, 21 Dec 2026
 01:30:19 -0800 (PST)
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
 <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com>
 <179683654190.630058.17035695178112558014.b4-reply@b4> <CAFb32_Ax-zueaN69FuMF26KUnw2sJePDzXaCm1T2LgMP0SoOaA@mail.gmail.com>
In-Reply-To: <CAFb32_Ax-zueaN69FuMF26KUnw2sJePDzXaCm1T2LgMP0SoOaA@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 17:29:43 +0800
X-Gm-Features: Aa3M54rg02E_Y53GoctyZEBw11ttgyZkvXA7ADfdJRmQpibGe500YVXwtXYxyTc
Message-ID: <CAMgjq7Aoe-OxozR0mcsHTACGgTxf+_FT-5obrXROg3rue4Ddug@mail.gmail.com>
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out memory
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: Aveline Noir <jm5905938@gmail.com>, damon@lists.linux.dev, hannes@cmpxchg.org, 
	linux-mm@kvack.org, sj@kernel.org, yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:24=E2=80=AFPM Arijit Desai <arijit.desai@crusoe.=
ai> wrote:
>
> Hi Aveline,
>
> I sent the patch you asked for as an RFC on mm-unstable with FG v9:
>
> https://lore.kernel.org/all/20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai/

I'll have a look :), Thanks!

I remember it will be even better and cleaner if, e.g. we move the
workingset marking to folio_deactivate for CLRU. For the one in
lru_gen_refault, I believe it's a problem of refault distance and not
reference bit? CLRU activates a folio if the refault distance is
short, that's what's missing there.

I deliberately left that part untouched to avoid more feature changes
in the FG series. And can this be deferred a bit? e.g. after we split
mm_inline.h, part of the content should go to mm/vmscan.h or somewhere
instead.
