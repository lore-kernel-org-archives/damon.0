Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986827;
	b=XIwuXHf0DNzcXmDzDRvaPlvh6YffIzospzmdjNUKT6z1ivQQSr5NmFKdZUQwEld8bBVV
	 iqAvEu636D4fJrZeCH8FnkgPs7iV1tIt8dayaphoF1eBb+pMFE1iX3YZatYq9qJ3MYOJ7
	 5Js8Incqlk8NQA3diS9wVPJ68jrjyZ3mB+Syu0NGpng7nbBM3n/Vo29ih4+AdnQ3aGZGV
	 ZL8AKatiHdEGwL/FMYK4wdsZNNVCLqe3FPONMQRvmeQwmdXkILmPEu8nlfQnevlnSlZj+
	 p7LgsrtjHyWCQSXrB0YNxrAgS9G8GAJzRE18rmnzTDIouuxuVXeo9W3b10uU4U5AcHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IqIy3lBLMXG5p1CJ0KIGLW6YAJt9i+kiwGLwbyLy534=;
	b=SWKB6hQWloAs9KCtiDWtvOkoVqXr1JSL4vrHI8dKsyCod+5vszustuSPv4YL4wF8ccwf
	 VzbhFQIvcXdJWKGSWHVSA+9WIpvYevBmApyamO5tJQ9lR3N1WDT3Cf4CtUQS5CSD7ADew
	 WGXbstvFUG135oBd7m6HE7ZuqbKDkQ2SyTyVsEFaSk4yDsTEIEYevHBZzQ5+mB+fUPFnN
	 soipzjbpsORmz3eegypCuUYjhC3kEc/wRvNZ63Xrq2ljF0zUT9K71HXx05WSYNQazdZZz
	 6J+ik9JWHbvKAHhXSXVUeLsNINnN7/fGs12ZEqUPByfmbGrvly/SGVFdZll8gZd8KAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZG39Hfu;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15249606A31A
	for <damon@lists.linux.dev>; Wed, 23 Dec 2026 00:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15249606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZG39Hfu
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681ddeef490so390620d50.1
        for <damon@lists.linux.dev>; Tue, 22 Dec 2026 16:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986826; x=1798591626; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqIy3lBLMXG5p1CJ0KIGLW6YAJt9i+kiwGLwbyLy534=;
        b=KZG39Hfukl0UwohetJTWmomaWXi0861oVFOZfI8Cb+GU4aHuftAlsGaVyJQyCzebDM
         GwiWY+TzZ9/GudFSfn/pC/tPME7fVnvN3a1YgBRqLJPPjNHUjXB2UKFea6np7y8IduLF
         Ih8ZUxdr/rpuplyTl6QVGqtFrujjKXTu9vW64688vGfua0RqCiedWOO1x3sj6bJkY6Xx
         maf7hTugfPkgQdPh053/xtk8Z0EXQtioL1BgyxWSoVbOsqMz8jbvkSyd9NXl5qZWhlPc
         UCRE52BLwpDm/wok3SGy/BFQDfvSZRKntVEl2u9IhVjHOwfTEaYjmKpvkouJoEU1jLar
         kbCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986826; x=1798591626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqIy3lBLMXG5p1CJ0KIGLW6YAJt9i+kiwGLwbyLy534=;
        b=Nd6gjsm5TmXA+q/gTZ8YgQCEuocjy3RJO/gF2fRHe62HHDaFHb58Yk+ed0zJnpFd74
         oK+9g1ArqhwLUieKB8iGfjz2biOfLww3bwU9k+nSy2LbZ1SAhqhYTCd0/il0ms5+8H8q
         krIPBKpydZx0M/79z2pMM9QhGd6ZgWusuWXOYACYN5KqiHCV9aSCQdo7pUZyovbEw0BQ
         dz4HlK0T+lkrJbOCQQwZNs2QS9xoVifqJJcNMxnrD2+Vp/BK+pQrffbR2FOhYGlb/qml
         Vr6BZjaPjH9PlLiRSGkZ5k3+0+CmfbirDYRVoVSQJglwA+wAqiG59885ekY82vVOirRh
         eyMw==
X-Forwarded-Encrypted: i=1; AL+hErHqnhsmjEyrPXPGXk73YACs+C3xAGa9T6SXX8rhIGHemY7ElFX8g7UPdUnz6ZT1NrhK4/eNnA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFvtzU6ncAjUBaPMypRt8GAz9B8AeT0X/Iu4uvma1+Yg6lonmTl
	e/0k7G69QFdteU/yLUDsqkTKdLQ0zfd+b9y6+85OI2bgXP+/6t/L0kk=
X-Gm-Gg: AZFdTZfDgu0be8UnZ9Eo9gGbbywIfD6ATSpD6yEDcQG6ZkQS4+MimDyP9aj7ohC8Cd0
	K7oNepRRhuNeHr1/Zz58X+4bI3JpNKkSvKeUmowDLAaJ/aWhxa/cnVGhOgzt/YYUjvWW9/3KANM
	LXJd14khPi4roXKRdCcptreemVOOhwSQetXDX3NSZ28ckUM260702mIQz2VcRIoJz/uDKb8WhH5
	4EPgfy5VxpMzdB8p/Low0oYAwPwQxAurJvZkJd4mQCXq3yycELATki3vwgBH+FPZoTjt9+C/N1E
	qRtyeQgERbO5VhSe44BsZkDbPNThCpdh9sf3gzRGCon5pLj72YrfF9lb7MJG21jZbf0L35kWbZs
	JWpQ1Aoukp7uxU+6olXCaSBLD6BlZRXv7Zypa1KS+eQTDzYeIf0r9h+L1Jse7JmYvZL7z2moZGN
	uVkxDhh0H9dAKn9WKtisO/wZ3QMw9Az2m0AzxHI1iw7HlBVHxaVIyu3sZqXRHXJLB+ETpFq5dRn
	ThvWWxWS5NKgZsUShqmDJeRJzMYDTMIiYh9pS3a53jgyJOMqNkb3dB6tndESIkk0GWGgxc6AHGO
	oZs1OeSimZuw3ldzvmS3auJ8RdnwMaheUojokTAVuHq9ZPqdVBa5GJKbiR7JjI4YJzvdr3Tc3Ix
	xmQS+a2o3Dexe/bHRhqny8RuiQm6ZTzZnH1zso8Z0
X-Received: by 2002:a05:690e:13cc:b0:682:1116:dbe3 with SMTP id 956f58d0204a3-6821116dfeemr1448059d50.91.1797986825909;
        Tue, 22 Dec 2026 16:47:05 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:f035:d760:a593:1c71])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm4383429d50.21.2026.12.22.16.47.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 16:47:05 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	dave@stgolabs.net,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org
Subject: Re: [RFC PATCH v6 0/9] mm/damon: PMU-agnostic hardware-sampled producer
Date: Tue, 22 Dec 2026 16:47:02 -0800
Message-ID: <20261223004702.99759-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220225447.112200-1-sj@kernel.org>
References: <20261220193733.65292-1-ravis.opensrc@gmail.com> <20261220225447.112200-1-sj@kernel.org>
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

>> This remains a prototype until the ABIs are explicitly
>> indicated as frozen.
>>
>> Questions for review:
>> - Does reports/producers/<P>/ align with milestone 2 for
>>   hardware perf samplers, overflow PMUs now and Perf-AUX
>>   later?
>> - Should reports carry cpu/write fields for probe filtering?
>> - How much naming should the kernel do for perf events?
>
> Unfortuantely I don't have a very clear answers because everything is subject
> to be changed at this stage.  Hopefully the milestone 2 completion will make
> things clearer and stabilizied.

Understood.

[...]

>> Changes from v5 [3]:
>
> From the next time, please do following though.
>
> - Post a new version as a new thread, instead of a reply to the previous
>   version thread.
> - Take time (~1 day) before posting a new version after the last message on the
>   previous version thread.
> - Add full changelog for whole versions.

Will do.

[...]

>> Companion patches, posted separately:
>> - node eligibility core filters v2
>> - damos_quota_goal tracepoint v3
>> - report queue helpers/tests v3
>
> This is unnecessary information.  I'd suggest to drop.

Will drop these.

> I think we already aligned on the high level direction.  And apparently this
> RFC is not changing the fact.  So I will skip reviewing details of this RFC.

Understood.

Thanks, SJ. I'll keep the interface provisional and follow
up once milestone 2 gives us a clearer basis for review.
I'll drop the companion links from the next cover.

Best,
Ravi
