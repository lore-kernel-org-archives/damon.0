Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986611;
	b=kwEdbOgSiNnblnsiI1E2bM+R6REwTzM5eLKQzCUPFo2cEZo8R0jVF4jjG2xw4ZxnaWfg
	 H99Rmr0EIllp/k9SgkN0MrzGgURhbICdfOGeWzJ+okW088hsvBLJPzlymQN145QbJtW6H
	 AUhxvoi+3W/OjRqv+cXkP/46hBNSAnvExLKDW9aJrPDlreCSsAUFvKiQG0yMVZYrh34Ao
	 pIjzbadDAFKx6j5eAcVO/afR7eI0Cr48O+hPQ95N8zIywhqH1CmNhohySCBVU040eDJ4f
	 VSqG8HQezMPWoEtcY5re/Jea9dDNLT2nV52tSR3MjEbuknL3UPpBJh+A75INbNelZqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pNg89XmxpsOp5xzhMyCkZmG460WPA+InyGg4qGgJSsI=;
	b=VXH0scj4CAm0xG3NCHXDDQCRke9k2h0t+Ey0vftPdUlH1VHckVm9OOL4ZvID7OJp8Zph
	 y6x6mRuk9csgyMP2T3rLXb7G1uqL9YTNWKomr5kJN3tpyI8K0u6SgLgOzV2riRCh3Q8gy
	 Zn4lcP8/3AzKModJAyG/IitX7NnhBPkqcdInrCdP390em3LrlYDvbKOe02DR/3L7qfy2j
	 vK6v4w9BbpBuheN93LLOGaWTkhCF6Y+eD6IQHd44m4sQCqO22kRqRz+1WNbocEhOVGyXJ
	 QhD45dHOWpH7tUv/9CxMPhrAQ6ZOdWnDdpmTt0EYXWjiJg79VmKJSQj3Q99uvXRMoEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdVQacyR;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69030606A333
	for <damon@lists.linux.dev>; Wed, 23 Dec 2026 00:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69030606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdVQacyR
Received: by mail-yx2-f10.google.com with SMTP id 00721157ae682-8b90927d41fso1363557b3.0
        for <damon@lists.linux.dev>; Tue, 22 Dec 2026 16:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986610; x=1798591410; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pNg89XmxpsOp5xzhMyCkZmG460WPA+InyGg4qGgJSsI=;
        b=SdVQacyR5o2SqMj3GM/jGSeE2/H0/2zwJ4jMqbU5GHYPhucfCte4YQA/+h8FQ70JYJ
         mluxrPfmAKiOT/qUAtwrwQOMRzYIIiVZP8eRA71MCb8N5JJ9loE+bIhSaNqSiRfvvFI9
         LILOEz4Xu/CQCde1UpVX1qD0Do8ghZGr8xiWWrxHErruuNLHOH4PlAnobIz2p6tTnyf1
         wh18cK5vYkC1zxBq5lse2NiRi/njlsYzIUioo6ZxefGIzz9NwKSjrf8DmNY/S2rAgu89
         8jkvahhevp7/lmY2K8AyQ4sYF4LUSCVcGh2ord2alYgHwc/P4sOvhpqU0Rl8ikqLFn8w
         LH9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986610; x=1798591410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pNg89XmxpsOp5xzhMyCkZmG460WPA+InyGg4qGgJSsI=;
        b=wwyOlNVn0puLrM8BDgWhn2mdnzYSIh7VUIPj7hvnzsW29CTG/ycygvw8jPY3tSpJmn
         8qU0NyrlhprJS7FMvqMXXRMUG/4bSak5dMvHwju/XFjgFF6dT5Gx8GBZCkfv7OHUON0s
         Uoyp6qbag8GpQ/rivQHDG2ZzCE20MGYXoxqxXuMVz+ND1+5ia0CMEkkKnbPAaYcAxUEY
         wXXYm0cYaVZO2we9ll4/Sk368GKDb+kGA/Fw/zu4/YWSJ89tMG2yUUy9RX+INpFzhNby
         OTuXqOnDoiyjvGniuHXqazU1BJLNJL742WfKCezbebLAlySLRf2UPKO314x/K5kYATds
         xv1A==
X-Forwarded-Encrypted: i=1; AL+hErGbdTCXPf6DTmxZmZWH2THBUQZ2nx2Lwm8buNqYN5ae+uugcv5o7MGHStc2hKQ5CgSYvaZ/CA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE/0vgLm3RwnVoWo3K9PxuOE9R7TQIHHleutVM34XBhJiLWP32k
	CP1HJlc7iJA9Z0vBA864n1uBuLTHKIzfPXZvejevyEEHcmAne+ViCWU=
X-Gm-Gg: AZFdTZdIKruqgyRYVMxRDyO/UjVdOIYetPZVn+FmTe8cEUSAyTpfxOBbFTmActzMreB
	Sgm66hBr5hvkP9R+sqbnLGrkz5T6ZsRUaT+gPl6pbZsyNoCviWT+hqZdYaHN0pPo20Qvrb0JtnN
	zXrWAwONI1zs1a7IYlRt0kbY7TU+Rl7XR02nS1mrhPqwGSTLXe/kd1xyyhc4O0ss+ca1JSajWrS
	hz1bE5QgHBvb73AY7vSANMMCqZ7rSN/n5VcsGeP4Yi4BdCuZi6QiFcUXKIUFXqGTcYn9AzPJgF6
	G3lPlC7LmDJIcKYJ8ikWMxMj0FGJzrzjWqaRCqNnrAx2Kz21dTJROVX1uHXY/9rWa80ki7bkaJn
	tpZl8B1A4r/PnfXcfjR5ldbSn7KNu6dP5Dar9zua3PCZN/2FEyDGA+tphvKGB4EJU25/4DWYhoF
	URmBhaQkR9qBvRzGi2zM4ObR/koCiPe+1ZiO69EIe8ZIGIknLSIvi6H35VG4CEp5guOjB0htSFi
	BEnisrFr53Tzr8AImR9V4gutigj9qkb+YY25DIuacELppt9/v9VI/gcTan0yWJSlyPous15JMNu
	XgbKGUtyMAayvsTi8Smi41z7IveZyJWT9uH93nw7VLFIUp0b4gMigsTALek/yRoA2ErYfaDjd9O
	LAki5hN3vIucLPj62Kvaww5B930oLho8+Zfpjx6A=
X-Received: by 2002:a05:690c:ec5:b0:8b4:dba5:f100 with SMTP id 00721157ae682-8b9192c0506mr12083217b3.10.1797986610440;
        Tue, 22 Dec 2026 16:43:30 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:f035:d760:a593:1c71])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b900c2d880sm34816887b3.11.2026.12.22.16.43.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 16:43:29 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	kunwu.chan@gmail.com
Subject: Re: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
Date: Tue, 22 Dec 2026 16:43:27 -0800
Message-ID: <20261223004327.99638-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220214424.111042-1-sj@kernel.org>
References: <20261220193709.65224-1-ravis.opensrc@gmail.com> <20261220214424.111042-1-sj@kernel.org>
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

>> -    # perf record -e damon:damon_aggregated &
>> -    # sleep 5
>> -    # kill -9 $(pidof perf)
>> +    # perf record -a -e damon:damon_aggregated -- sleep 5
>
> Looks like the above changes are not really needed?

Agreed, will drop these.

[...]

>> +``ctx_idx`` is the index of the DAMON context (currently
>> +always 0), ``scheme_idx`` is the index of the scheme in the
>> +context, and
>
> ctx_idx and scheme_idx are explained on damos_before_apply tracepoint
> documentation.  I think we can simply say those are same to those of
> damos_before_apply.

Will do.

[...]

>> ``goal_idx`` is the index of the goal in the
>> +scheme, matching the ``goals/<G>`` sysfs directory the goal
>> +was configured through. ``current_value`` is the goal's
>> +current value as used for the score, after complement
>> +handling, in the units of the goal's metric: basis points
>> +for the ``*_bp`` metrics, microseconds for
>> +``some_mem_psi_us``, and the user-supplied unit for
>> +``user_input``. Comparing ``current_value`` with the
>> +goal's configured ``target_value`` over time shows how
>> +close the goal is to its target and whether a runtime
>> +change to the goal has settled, which the effective quota
>> +alone does not show. In particular, the live current value
>> +of a DAMON-measured metric such as ``node_eligible_mem_bp``
>> +is not read back through sysfs; ``goals/<G>/current_value``
>> +only stages ``user_input`` values.
>
> It feels like too much details, and sentences are bit long.  What about
> something like below?
>
>     ``ctx_idx`` and `scheme_idx`` are same to those for the
>     ``damos_before_apply``.  ``goal_idx`` is the index of the goal.
>     ``current_value`` is the goal's current metric value.
>
> Remaining parts look good to me.

Will do.

Thanks, SJ. I'll leave the existing examples unchanged and
shorten the field descriptions as suggested.

Best,
Ravi
