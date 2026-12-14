Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272751;
	b=nOXy6VaZZTWI9yF9z/W9RKqOg/j323mpxMamsKVsz+A9BUkzWVjXIXtpseP6bI160oJY
	 /z7oKGtj1xdV/y5DdQ5WdQh1Tfet62H1xeWsjyOQD7f82ppAMj/PCNeD37+vsJBAlo6+5
	 IFM32EqNz86YnZsd1pw+L8gmFWU1MLxDJFO+JFq9ijW/Xypn8Gr2IJFVzRQj5EgrB+O5m
	 IBeW2tsCLb+oZRISfrbraW/jifqYhC+ziHmL4gGXdcO+J5Skz/dz0h8+1rKLx/69g1Q/T
	 kdw5aAE9UTTjw+IflkXbc8uGJyN7vdktaNDbEjITWUA+XkNnPpTUdokrpguMSx7Je/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ogvxJjZVK+3Hmh9jju6i2EALX4oaahFMc8MbQmmA8VQ=;
	b=z2Y9YcGVHVevVlkUkOQXcCcMbsbV4Ab2v5g1a/1ON+dF4GFXgFaKbbHDw1hSffy50GRn
	 UCgcZbjlvmlBqyHPenaNQELUDE+6EsnjZqLNL4k9UesySkDmPSnyqShDWJKnKVpq7YMBr
	 QQx5kRT68OAxBWyUOQOAfAG3hHo6yaG9dH93BUDLZSzwCeiyp3QmRLSxq27mZm00dXmFf
	 U3facy75pMuQcHo2x/jOlUbNhR7E5KO2DUHP0rDDeK1MlJUusg5UUfKpSlSMk7FCmP0uj
	 i+sbcSCtMcW07T9lswJLgVXwGcl3IPTtPtVV0z9o+oTpK6WalTCtlVusreOaxAvKzTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/C/2epv";
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C68C606A31F
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C68C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/C/2epv
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1c94c0bdfso625083a12.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272751; x=1797877551; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ogvxJjZVK+3Hmh9jju6i2EALX4oaahFMc8MbQmmA8VQ=;
        b=f/C/2epvPASQmMXx1Z2bdEVQJOQu9RjtYPvJiQ++jfTP4n/dLFvm8NJkchg9FhL//G
         UmEnOaSNA7URaXu8Gt6IO28ApJTChDsEcim+jeXf/YSNFnP0xiKlJ4OvOQVt59JIhlvg
         lKmS2XOKxU7crZIBj77SP0ipRwo4vrZCA8b4Pc3cl1r/o8GtULSyJRNApghDPYQ02YR0
         1zmUFfkqedZNmmrORCZierC8Yf8QPnNfg7YUNGNP5q1i/CILM1fF2QeLgoP1V/5G1BaC
         utADrToXnYyczG6Vo6/mDl5edksob63PfGBAzaHdFS7w4Vzf7p3TkH/HLYQ3OloLOoQD
         CCYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272751; x=1797877551;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ogvxJjZVK+3Hmh9jju6i2EALX4oaahFMc8MbQmmA8VQ=;
        b=2qiU6uuKKcsZB5MZCRzBLbyqdX7pDEGVmAM74LsroNQC6A5ksfI0twbZI9FNf6y6zV
         XakkSAwDckHwmOfBbxlt5uy+kGVEDBE+Zm/7GidU4BFDC+QfDGTy5DY/q9VE9AQWjh1o
         Jr1h5z5qMFA564Wb2S+jIEKjXMjj89euIdVy0Aarl2ZykBfF/OAWbdoTAlXP2QDtpVTm
         r5A6Xjn48+wRp9yPQo1lNaRxzhou7oRBAZTQ1fgymwoc3F0hi5h/5G+MmuemeYhtO4ks
         hlRUu4i0tnd0n9xZOo7ELDASqlsGrmrURKZVHOxkAyP38GODyGPmWjxxkL4Gs8PKgS8C
         V/Ow==
X-Forwarded-Encrypted: i=1; AL+hErGlxLrW6egJiHG0buc4VTf1NRrOd1Qh4XcuFNQr/ykiykZCVtI/8v+IwXpgIXFgR3N1ND6/lw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+alo/3lhVbwaUu8VKXLJlHnCSovKljEU1JsvTvV4U39W2njVMM
	Bl2dp6NxloQmegAJqkuLkIGzqJNG9xjbmtVGycPVSRcpMFaJqbVwRJzD
X-Gm-Gg: AZFdTZcZGfVH2plsIe5P8s3ZJC/+z5gPAvUBk4XcTOXd8dR9Xp00iEKFRgL29oy/StK
	QVUbL9wlakQYHBdRmJnMw4VxKp3n8HNrq1NAcy3v1G42EDKRPmq0MaAUkqKJlju0OGW6tUxhW8y
	TVWWsL7lY/PkG+L1fny66KvORkuPhAeYWh+9TPHtRd3kY2HWpyGpv9D4RtXMmL0/PgHQzMG1mo0
	U+lFbxdQtf7Nux5qnPJrtBF1cAdq5CqW79zap9NwkdSfaYGSxy3alOcamQn3uCDjisfB9KemHWm
	ygSW8ftxlL9pnt6DRsJ3S9ALl1mNEAAl4tpBpEW2jbANPDg5Iv2qyzm1J3TvDnxXaHqYqx7KQYX
	Cg8khJ/qYuhxtizExk9nY7YamACzOiJ+jpymQ9Bkfv9j88TTtZUALa54oLMK0fpP0GCZ5ixDCog
	BTou4kuGp9PHf7VjT9NN8uY0uYnTa0Lrh9ieumw4xCXH3GkI54DzoLQbIZB9bIKd2OcBCAnK6WU
	RvaGwXal/ldc9dTB+V2vCDS2UTRzQWzT/D+RsxsnRY934spsMJBkscQ+GMQPiu5ebAWub4VveU1
	/7sD0o3yFATy51ZhFYXmY5wFCw/CBTqJCSmllbxsK1mVeUPUKsl1FPv90Me5x+qPblj2ih8zFG6
	rktki1NNpDba0VtgaBxbxTNKJGdAAOzm8WChBmGNDZJkdRFF3uSU6JS8iXLXfRQ==
X-Received: by 2002:a05:6a20:4305:b0:414:2f28:b381 with SMTP id adf61e73a8af0-422f3531eb9mr7297866637.12.1797272750511;
        Mon, 14 Dec 2026 10:25:50 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:50 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/5] mm/damon/core: fix 32-bit overflow in intervals
 score
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:21:34 +1100
Message-Id: <179727249415.23.11479759941981637929.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-3-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-3-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:40 +0800 liujinlong176@163.com wrote:

> Accumulate in u64.  Calculate the target access events and the score in
> the way mult_frac() does, by splitting the division into the quotient
> and the remainder.

Looks good to me and willing to take the follow up :)

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
