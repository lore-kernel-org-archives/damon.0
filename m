Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849436;
	b=zS1yU/h0BGNRabYbqHln81+0eg/E8ny+5yxLYQn8X8yJpgbZHdo2mkqSHVyjI/z/mXe9
	 kZ4fdl0+y7/HM89RQ9N3+eEKo0DzgjRdQmH94AXj+zGL/4K5SydBuRdBcULUoxSh/nIeV
	 u8Ds+ZX045/S4+oK4mSjQdETu+xsK53saYgx0IMaprCrkclhuRZm/rY/POCN33GAmcAR/
	 rScSOrMaQxWPkqCaSGIfVSBS2/OPlmQS0RHTHCga0b4kLmJnQDVThUfZaqWLgwjB57Npz
	 afF7UdPBwJHJrreG7W5VLglSIhrXEuGThosv0fuIzOLMBoqih2Rp5Pv/S21Azh1AWGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
	b=Y7HTIfIMT1Aomk/z8I1jXxENEFXOI1CEYr18LxwlQw0VEe4BM9IVWFyWfs2Ueft/MifH
	 rSwpvjU0Fa6h5OB9ciz/ydwiWDV4a1vQCtrdLnrR1tjvZVXP0uQoaT2fhEWLtmzvA8KwF
	 Co8u9XyV5SkYrrovR6J2U+savHIUrlLdiX2qOxzZp2FwR+GzCihuTEnd1PJZ7GljRnT4K
	 1iDHGOxTAJxfxqNLGuNUutxhYBR7CBksOlmep0k7rdHy2+KIWQrfo1cTJMHaI5sBTLVML
	 DJ2CyQ6xE5aDxR/ZyAP93VnaE4vKhEjEsOtF4ah6BRLjwWPvejm6gmJ1TAMCgBk8+Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGB+SVAr;
	arc=none smtp.remote-ip=74.125.224.136
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F01B606A33A
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 20:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F01B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGB+SVAr
Received: by mail-yx2-f8.google.com with SMTP id 00721157ae682-8b35e6f613dso3670527b3.1
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 12:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849435; x=1797454235; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
        b=JGB+SVArtan8+PR0sBfe+uY0JkTJJflpT6piinQ6TjcXB5wjyD3SSLXpWD1oWug5wn
         uiaxIjS5v+QJYnao8fAvlFCbRjNcsP3oR38y/cy0P2vvY6r8ZHsHGAWcAgTOMitxyEOK
         BtpSZs592DRBGHSilVw3UIQIgf5CHz70oAyK8WTLIvH7Kv7Kep1ekXHS7yVh4tyahFrl
         PIa4wmhBnULHcIoZrbtuyrEJztNJXWm3bsPjiNPfqmZge7Ot5tZLg9Xo/hqL5vL6yyZp
         eB6+zfh3g5kxgcLNwSz07pHA52FfRKQgFO2zMqpZU25jMXs379nh1jp5dfkQlw8lKJc+
         43vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849435; x=1797454235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
        b=lTOGOaCgvfL7l8bzQebvim+N9Is8jCLr4Cax0O0KTNvROczgJFSHqm9nTnEqV2DTXX
         52Fs5HmAsqtIPBaZMSWpRv5GlGpBwmgzfMFb/ec3CpMdqnzXAnHA7dIBkYzRSt7cHPaC
         aWYMlM286v2JU+DqtYnPuZNNotwG6/uvd8EBAEzqTT90Ngtr9a2gml3XTEibKaIDbKKk
         cYcR1OFdwU9by+qQfrAGbNJDyZmPkLQw2Wyj/TMCeQMtX0dfHEiG8JC8qdwjVscsKXZY
         IPGsvAJlF0YcwyucfuRN/i0Nc4f9nzPRjOwQWyzFUNsu8SgH991brs9CT1TggpMS311h
         duVg==
X-Forwarded-Encrypted: i=1; AL+hErEuJM+EmDMhwVvqtp8D4BmrwoY0BhnVla9bnkrOIKXJ6NEaEiMXIUvAElTwaPX0thOL4RSkVQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/TP9NmFYmaQja8DRk2UiHE6RHDLep7FkqQbfup2GoFedwdnUTm
	j36nRcFJeOETKi1pyvJBL/62ZgIR2i1QiKjcRWOR+G3S4ws/aEHFUOM=
X-Gm-Gg: AZFdTZcCyk13QFwYBiNWXljglwll3CQm/tWP3LTc9X38yAieiU4rd92vTqiOohEUua9
	j4Dmad04lzIGW8WH0AyJi+XUwaVQ6tLO2/Zxw3SuqAoLUfwyiVnBQRWudfwbNJ7m1rx6oX3GHQ0
	5qDQpSgyIZZN1ubL5lXvYvFxSZKUtZ2NUjKjg8BXnPKrCt/9OI21OYdld07WEPuRx3YQAeX0rrl
	IfnJQh56oYo5E4iAvQlTb8Y5WX/om7+7QFD3I562FXNA9lrM1eOMGIQ1LDXi6hjIZzllYxEAYeQ
	19usOeMyBTAg8B+QMokZQB/vNjTGYI9cqMiE7/Hk9FuTLr2oYz/DxkqGIkrpFOTsWk3wdocqfeh
	O3jgFuKldvAyNILu7uqTR33qfP0137SLts0SMvmfR7s5c/7L7Lnx/bYojeWwhdlxOrFsUsFxbJT
	FFo/t2e4LXJMqAzMKBBQv8+2gqD5ddkMYoEtJUinJp9pRUCCvwLnuV9X8xtf5mdZCzFrqKI0T++
	fGyWBWTFQU+6QE9iW0BW5rZADFCP5v9zCJuUQz7UPdGPZn5ulEFDBZ1PCV+aiBcJvLfQDIPtPaj
	qoGj44HSNWNkkBK1oQNuguPAPWgcm+389veFKXxkYAHPnwXvB7iPwypBjUoPRNLJ3AQn+A==
X-Received: by 2002:a05:690c:5716:b0:8b4:a76a:f628 with SMTP id 00721157ae682-8b735aa5fcbmr14556667b3.20.1796849435340;
        Wed, 09 Dec 2026 12:50:35 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:9881:7b8:66b4:e3c])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm15029727b3.36.2026.12.09.12.50.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 12:50:34 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: SJ Park <sj@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Lian Wang <lianux.mm@gmail.com>,
	David Rientjes <rientjes@google.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Wed,  9 Dec 2026 12:50:32 -0800
Message-ID: <20261209205032.95343-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209153911.ri6bt5hhdmnetwu3@offworld>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com> <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209153911.ri6bt5hhdmnetwu3@offworld>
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

Hi Davidlohr,

On Wed, 9 Dec 2026 07:39:11 -0800, Davidlohr Bueso wrote:
> What changes in my approach is is underneath the hardware control
> (config, enable, hotlist read, interrupt) is split out of the PMU
> into a small per-instance core, and the PMU becomes one user of
> it. Then other kind of user is an in-kernel client, which gets
> the hot units as HPA ranges with the count the device reported
> for each.

Thank you for walking through the design in detail. Keeping perf
AUX available for userspace there keeps the perf record path open
for CHMU in the same way it is for SPE today.

> My series has a DPA range to HPA ranges helper in cxl/region that
> does this in process context; it would fit on the drain side of
> your path as well afaict.

That looks like what the cxl_hmu_dpa_window() path needs; I will
have a proper look at it once your RFC is up.

Looking forward to the series.

Thanks,
Ravi
