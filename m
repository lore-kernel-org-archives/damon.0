Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985571;
	b=LXexhoapurNsScRl5NAloPaV8nuny4HqkLCPtDWskuk34hr+jsmta16o8/uGiZapjqW2
	 ScD2fiQEDSqcQNNFtgxvrHfCf2xEC85zGCMreJTmXGXeGTEI7BQaHKG6BRh6dVZYI6DLI
	 cSgVOjBj92VLLb78OYIrp2QzOhD3N0Xoqxf69Z76wOSHtxEUhpnxKeV+cR9qch4ynVdUr
	 yJIvnhN1BWzCwNHrx2fOw48gTzo3S3BQ+O8UqRc+Ec3xqbyX2MBMvrE3uVv7VoUZljbJ7
	 JVN7qkwDMRIoUXTSw3J6rjvB7fGGsL83Bv33NKvTPZALDgzsqm0inGFunn3r9fqbmww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j0e3dkuplRuNSVB75fUEgOIqUGiuiPv+cUb3auIVR7k=;
	b=epvfZ8flfUOfhsCH/ofrXGKKAQC7qWhj6kauXQ8K2ByVHE7OSFq776gRs//ZKqXzVarz
	 8h7PI4kpohPVDA6UqzG8XfZfKucF1MIbRBCEA6sy6x4GosH4sl/3JsidaEVWuNurF9uC0
	 /2D2p8z0AtVIfEg7/QdQfqGXgn+DTfGuUzkddAQsKPL7OltUQLfzwsuQdZ7p4ZbdAxVXh
	 TPJyTJG9bP6bQ2nMPq33N0vUrVBQe9IBP1L2JxEFPBy14YD9LiMrfkd1u72tpBRGEYO/w
	 YPeN8FE+qURJegOcll2fELJpG6uaCiEbVZ5i2WSu3RMV48OEs6rl9OHbwi1d9ZJReXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdF3fK7z;
	arc=none smtp.remote-ip=74.125.224.128
Received: from mail-yx2-f0.google.com (mail-yx2-f0.google.com [74.125.224.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C05606A333
	for <damon@lists.linux.dev>; Wed, 23 Dec 2026 00:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C05606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdF3fK7z
Received: by mail-yx2-f0.google.com with SMTP id 00721157ae682-8b4cc095c0bso1858727b3.1
        for <damon@lists.linux.dev>; Tue, 22 Dec 2026 16:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985570; x=1798590370; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0e3dkuplRuNSVB75fUEgOIqUGiuiPv+cUb3auIVR7k=;
        b=PdF3fK7zkbKw56qkZZvg+Ar1fRdsm7ys6msxDC2gbbLzrUOnir8G6j5RPQA0zWbj+L
         Ufbass0bouqYvls0uSW52woD+euXe4fNS6P7ygXX0N7qGY7ojWKCatUYkOXdSanZy/oA
         S36Uet8nhLd7wO5pxgf1rW75lG2JhANRIiNfcNwB2c3yHbFQfCfuZdM3rprqMl8Ryjd2
         F6Q3knUYV2aHoQH6dhQ55sVmv84IqYA+86b+FymUDXQ2anmbddOUKuZxs/B3tRGP6nUP
         cTW2phLvW5N7Bb3yOOHI//QqyCTiwY621aGqswxMmsCFb6KHmVp6S6JOmmlc1X2TmspF
         cIaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985570; x=1798590370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j0e3dkuplRuNSVB75fUEgOIqUGiuiPv+cUb3auIVR7k=;
        b=VOKhJiYfTJ8CDsVxvrIDFsPGIySodZmDLjmDdPb/o5B94RgbuqtfS7GXLjjcKXoAOM
         ma4pNd96LQ2XlylpZC/qBzZcRbqYyT+FMAA9mv0klmJY9moBGjKElc5G/PuFRh42uU9u
         u+06eDOStqsVBXNc+RLh1JrZgmaQtRYfGt0vtUIATx4rweWIg5VJ4FIq7SaSxGsFA1sf
         AkSxPlvGtcRqrM/jWOiOGkU8eMomzjtLX5VUJJLYrJuwimJ5LUqRzv+cTIG1IfzrAG57
         y6NzFvEHQKKL8G2zjCkpRhM4qd/srP0i9ljOVVG5mQJI/e3hzvNntOjU9dkrkGKjVSnl
         LdkA==
X-Forwarded-Encrypted: i=1; AL+hErGzfndUMf4eEXY7P6/WrKcVSmdRnHyZzEHuZS0svCRu4lD29a/+ZSqeb+clNTDAyzOMQzLxVw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEL2pGoW46ZRtAi2PmbnfaLA1BobnJyX4+tPofP9JMK1J4D0V2L
	xlwh2xMWjt+6Lg/pj5UsdSd9LjQB1RrvMe0Dj0NiQaOqhACFF/mgAuU=
X-Gm-Gg: AZFdTZdG/RaXsVFm+0CWzFYNb9BVxrxjVzQK2nCs0O9Gg/XEriRGwKDdmY6E7oOEYNz
	ylfz6LmJDE2BFem7cEBmfjqmFc5vT8Up9dRPoIRG0lK/IpGJugqPqMb081Lz1gAH0qIiU58wj1n
	WvKVLTYB22Q/nl4wVCQS1mhZjkW0AP9zRh4zn5WbpjFYdcjPCAeIk2+C8ZCPZ29GvlooOxoqqRn
	RVuBe5dlmFsK4taK28FXz0zS57xsN91tXoTgW8VZzDtMR+NIQhIXsXN4s6oYE9YcCsBpBy4qiTf
	jiY6soY01rDmaYdv3Vy/kWYgIEv6dlBjP3Ukf+YH3grbtLiMCpQSp14A/uV/zdE4Pcuby6UjgXE
	U+U85ffOx1v2eOmWqF7tgRwwu4HQJgJTEZoCIt75bGCYAlqdhPbn5CVb6+9JYwR7icwZAWv1gPz
	w/uQmdOLDlC/oytM9CXQ7Mg8n0nf95fxNa6dnImen+piAihQSUEF2OueHN3AmN4pKJbYKpNJkU8
	EPmjLo+kMPG5WRk/Ho3ZGpzVyPPKtWSmmHXFcj5s3e1mCb/eaFvUIFfpGb83ZEuNhuh6Bcvf5Yz
	2FxKEXy54M7FodDh6DqTR0HlxQiUIDy5eJZp0dgWCFfOtYZko4T37CXwXn6tgpCTxCcqBSEaPKc
	IJK5CqJoomCH1/2lgNQ==
X-Received: by 2002:a05:690c:800e:20b0:8b5:7f53:4beb with SMTP id 00721157ae682-8b91931426cmr8515477b3.34.1797985570461;
        Tue, 22 Dec 2026 16:26:10 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:f035:d760:a593:1c71])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eb2838sm55297667b3.23.2026.12.22.16.26.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 16:26:09 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/damon: factor report queue helpers and tests
Date: Tue, 22 Dec 2026 16:26:07 -0800
Message-ID: <20261223002607.99164-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220220459.111681-1-sj@kernel.org>
References: <20261220193713.65239-1-ravis.opensrc@gmail.com> <20261220220459.111681-1-sj@kernel.org>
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

On Sun, 20 Dec 2026, SJ Park <sj@kernel.org> wrote:

> From the next time, please don't bump version number based on something that
> not posted.  Also don't mention unposted things at all.
>
> From the next time, please do following, too.
>
> - Post a new version as a new thread, instead of a reply to the previous
>   version thread.
> - Add full changelog for whole versions.

Thanks, SJ. Sorry for the versioning and threading mistakes. I'll
follow the posting process you outlined and verify both patches on
mm-new before reposting.

Best,
Ravi
