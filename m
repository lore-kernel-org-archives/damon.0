Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807295;
	b=hY7MyjgdtFRb7GjC1jXu8L/2fjt5J1PGF3ME/VvUhptSj+X2gLoa52sd1KJchxvaW74I
	 0kiGy2VZGOUnRChdC4ElpZk8BR9nFkRX/GifQPSGmPESsY7vkIXoc4W83BelziASshJ/B
	 KtSnX/pHyJZwc93uV9SmvwyaCuucb1rZE9Q6ZU+VgTZzHVXJwOLJjkfHsFO9iL6zYHsV2
	 RGpe8c1t7Q1pIWZ4154S8cz0axNpDANshtzkkwOSjFk4XU6SEJ8WWpkqHGBeqwr0A+4Th
	 E0VlnTiXLxGBBGF1g3/7NvcgBA3avAFqaHaC+jChJjV5SBvMbQa1w+x6YMXXhHd4ekQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807295;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yoOv+DVLGJuDG82s1oss2AysDZX9FW1VOwxwZ1fCUpY=;
	b=fCGkbgCAXIVuTTtgYu6ydyMo9To5qZCSTYiM7VK6xxWr8f31dx/a0QkTbSVZzvYN4WlM
	 IfS55KNKDU+jKEKURqjQelcbZ2Dpa3hWrDwUmk71fFpgT0AmNhvcbMLabs2PZHBZyiHaZ
	 76295jadatUwyIGR43VxJgf8QuP8jKNiGQYWiLzLPnzrOeI94LtvNdA6rl9k2liggtM0T
	 vI416ybhcyqZ44jVJu9TXuy/jZRH/F/InslYP+zel31mVtFHwLvH+e9YK3w5ucD/DZrhT
	 7KWg+bxq421KbdizdPLMWhej3pOK+57ZtphXsBKvRHcAB2KKsWBiUHUZEDg9vGsg8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmQsZZuh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D1E606A31A;
	Sun, 20 Dec 2026 22:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmQsZZuh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6371F000D9;
	Sun, 20 Dec 2026 22:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797807294;
	bh=yoOv+DVLGJuDG82s1oss2AysDZX9FW1VOwxwZ1fCUpY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FmQsZZuhueLK+Z9tbOsmstoZcDQZN67uEl2EzJjKZq+1oHVAuANFMuD40T/7Ioc/R
	 K3N5jDYhPEuTndoy81SQtllQCjkgjqtjUO7KxKszCOgSUwdJ3VoghZIKLRb8h2HNQ9
	 X7jRbKfl44/j5RuNd9JOFnh2c/Hf/fhDezDJi5m15nB45m/XHSLYFDjnUmBrbNxr4H
	 Q+1tjgkvMwm4mtAJQVwI3OysvMsGhYZgNXUPaXLjdjMGGOAjQr4bwHOKCQnaPgusp4
	 i3N4002VP4upc9CIYQKiveN7w+nRPqsNKjHMZk7IH0fLK6YTjMoirXYurmjufnhiBo
	 gjhjprSj6/kXg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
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
Date: Sun, 20 Dec 2026 14:54:46 -0800
Message-ID: <20261220225447.112200-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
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

On Sun, 20 Dec 2026 11:37:24 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> This RFC lets DAMON consume hardware-sampled physical memory
> accesses. Samples enter DAMON's report queue. Physical-address
> probes and DAMOS schemes can then use them.
> 
> This remains a prototype until the ABIs are explicitly
> indicated as frozen.
> 
> Questions for review:
> - Does reports/producers/<P>/ align with milestone 2 for
>   hardware perf samplers, overflow PMUs now and Perf-AUX
>   later?
> - Should reports carry cpu/write fields for probe filtering?
>   The earlier design example [1] had per-CPU write-only
>   monitoring. producer_id gives coarse source separation, but
>   not arbitrary CPU-group or write-only queries. cpu/write
>   filtering can return as milestone 2 evolves.
> - How much naming should the kernel do for perf events?
>   Named values are limited to the hardware, software and
>   raw event types, and the software page-fault events
>   (page-faults, minor-faults and major-faults).
>   This keeps DAMON from becoming another perf event-name
>   parser or duplicating aliases already provided by PMU
>   sysfs and perf tool. Everything else is numeric. That
>   includes hw_cache, the cache-event type, and its cache,
>   operation and result selectors, even though those are
>   generic perf concepts. It also includes raw and
>   extended/device PMU config values, whose encodings are
>   device-specific.
>   Is this partial kernel mapping the right direction, or
>   should damo maintain the name-to-encoding mapping in
>   userspace and write numeric values to the kernel?

Unfortuantely I don't have a very clear answers because everything is subject
to be changed at this stage.  Hopefully the milestone 2 completion will make
things clearer and stabilizied.

> 
> Changes from v5 [3]:
> - Add usage.rst documentation. Use human-readable type/config
>   values for the supported generic names, rename
>   sample_period to sample_period_events, and drop
>   sample_phys_addr.
> - Drop write-only report size/cpu/tid/is_write fields.
>   Matching uses range, type, producer and time.
> - Fix recursive cpus_read_lock nesting, hybrid/subset PMU
>   arming, extended-type PMU filter bypass and software-event
>   forwarding. Retain the report slot publication fix from
>   v5 patch 1/6 as patch 1/9 of this RFC, and add safe queue
>   initialization publication and zero-size handling.
> - Use one value per stats file and correct locking claims to
>   match the code.

From the next time, please do following though.

- Post a new version as a new thread, instead of a reply to the previous
  version thread.
- Take time (~1 day) before posting a new version after the last message on the
  previous version thread.
- Add full changelog for whole versions.

> 
> Companion patches, posted separately:
> - node eligibility core filters v2
>   https://lore.kernel.org/damon/20261220193706.65209-1-ravis.opensrc@gmail.com/
> - damos_quota_goal tracepoint v3
>   https://lore.kernel.org/damon/20261220193709.65224-1-ravis.opensrc@gmail.com/
> - report queue helpers/tests v3
>   https://lore.kernel.org/damon/20261220193713.65239-1-ravis.opensrc@gmail.com/

This is unnecessary information.  I'd suggest to drop.

I think we already aligned on the high level direction.  And apparently this
RFC is not changing the fact.  So I will skip reviewing details of this RFC.


Thanks,
SJ

[...]
