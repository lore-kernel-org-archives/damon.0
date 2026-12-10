Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877100;
	b=dW1wd1yor6CjgjBVTvB3VLOA0BlI98A6PKGUwD0RgopYK7Q4xoW5vWl6Ln4QxJGUY2nA
	 5F06oI1H/e3dFxGGSVn7K5K8ntYp0AiHp0XLJ13UKAwGmQWMnODOzP1xf5HiKa5qSpneB
	 l6WFSck5KhIVcfCsUqj6hDFtRrW/kDJ19nBaZjxEw+bd+PRmbo/GH/dntwgcGJjsLR5Jz
	 bsIr5i2nOA0ZmevYLrD/+ACo4BaHCAg4AvNJBiT9RuybH6xp2JOB230OiHevoMXSOv5D/
	 8H4YHH2c7Eiwsza2JropMjXqgCRuVaR0BI+JOkWonqBnxNP1ymLcIT6Yqm3MBfEMsVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
	b=p2ST5Vbyu5h6566s9dey0wblfYGq56FsxK5FL7VOzEqO8w8Pm704qlKB7g9HbuxMZlU3
	 wbslzsk6XjMbP1oyX5NmU1gwrQQTh9kFyT61xrF46ZC1/f4Jy02JNEJ6UaIRCRXJFGht5
	 e27cSCTxcmxqWVWEnZazHXhibKgKGVGxWG/mPrVkBL3oyQr3xBvBX4CdlO4mMDkit9gri
	 APzbj0YR/pPjUaQrsxKOQPK7PjF8MCdkqs8j5LOSoaMBiLuMixG5IqtuvaRcrarjxY1QD
	 8Zqlc4QDRU3oeBzz7ANSMH52ZFOySYzu5qnUF8xo5sMMw0asnLJkG6O1k+u0iiMRQGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiUavxHB;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25164606A325
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 04:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25164606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiUavxHB
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so12017485ad.1
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 20:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796877099; x=1797481899; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
        b=UiUavxHBfRR1wK+bXct+AR6B8dV23iCuOXV6iUj2fBo9Xz5nFPLdaZd76t46MTmuL2
         QuN7/GF3o7iuqV3CIE1j+zR264Zhj5p6v5JC4i9hqRzEjLzju3puaWb+Lr+JNJ7uoxAC
         hdHVTZWFSu5l++bcs6j1BAXKpeflaXNvdBiR8x1E2mKOv7VSE2j78/aNnKgbEjHA06ZB
         Q8Omkb2RNdD21nKTP9P0JIV4W+Unnjyx3G84f3D0kInJZyN2X//KJGcP60Q2Qzn6LnUZ
         NinwPnbtRyU0nMbsCskLWSCF7zgaw6ZTvX7wtRUadMBp8ZrjnyxvtTMAeZnxSR/OuXF4
         XONQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877099; x=1797481899;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
        b=21P8rSBTr9yP0SbUZmINFzRJ2+UhZBBnXeeglpl+d2PSWSl06ZyvhuvetRt8cnnBl3
         bTZ59cEqIBXtxhNDDTJ+RQWwNN+Uv9avqMBET8atfW3lQlI/dCZdIj/ys8Tz/OgQ16kS
         GxOYxAID3c66mqLsM8AaP/VrPVPlRbmsWMoRn5c1x28yIrDvdD3e6V6C8EU+AGNIsIVy
         LnhXMbQOjGD+r0UDOWQasmIz6rJQwV6IwCKS4o1yJ3Ozfoxjh05EBvvNYIUavPIdn/FM
         HjtdSpKxHZKJQUStPXoRQdO9SUjY9e9Ep5K3vPx8mFr1verXOoLperqEDkZyza9NXvF7
         wx9g==
X-Forwarded-Encrypted: i=1; AL+hErEGl05OYRp5yJtlTfFvxjMXAjIZPiXXXT2TsQIcymXVb8DdBgBO6kQcZoI0NKjUQ1MWk69w1Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z9lPc+Du/GFA2jtPybSsQojHiE/3esZtaoyKzS2A9xno8PlacI0
	diZ/Gx6BvAcOqBGQ55i2lvtLr1iGsR9nOdF8g/vry89s9UQs/6jsSD7y
X-Gm-Gg: AZFdTZfECXUOezyXGHikCKENmh8F9WDsiQvdZpyRVii6pOPRd7LNdR18f/b8zaAHv9j
	4wQy2xX2W2TI3Xjfq7EfmV55XV2hXIZfuIhqWan6Jgs75ywDCk7oTn8hTj/hfVzBwKQmyBVxu2q
	FpBFSkIKX6BfYyLMIK9vOysaf3+Hr3m2Udtu0+qf4HuyZIJ6AKdtMjufFejlwWLaBhYKyNEAfck
	cp0M+5Jac/XeuvPJKX2Jv+9XznJFCujIoJv2wPm9uZLkzFmz4hTKKvYvaFcciHs3uss9fuc3hP0
	m7k612Qz8XqB0vrwKOC2NMOQusJ7SER7KLRHr1C+ot/Z52/tXi3iZ5PZMjqb9Yfe/c2tvhbom4U
	x90rn4/4lCaEZOD+A7Dm+egTRNyYMlFre8HpsyTwgrj7Edrux8ELo2rChmPv68mfTkfROodOwBV
	U+CylYOYkLwQgg6d1QEyfosMld0Y9Wb0N5o0hGzh1sgc2e7zQMj7rUJ8dciARWEIsiq2k93tj4R
	CvzfouKcSAxyvcBhHHauz3QiTVcq5JPUUoixKLBOKkDYgtnVYSiJpFWg88sgtjm1hmydp8pp9i1
	ompJ0rkFmE/Z+6uRNNte8jtH4qlWA9rT2hmy9B4RU9WXtC1hFv0YcunsIXm3JioZ2SFOF8NHKbM
	DysmFrVU9xkJK2AbHQDgVdBDYjHxBPTSB5zwjuwu/xfLQYXh25R7YoXNLC3B80Go=
X-Received: by 2002:a05:6a21:3511:b0:3fa:5900:6e44 with SMTP id adf61e73a8af0-41c5bfcd6c6mr5855674637.52.1796877099321;
        Wed, 09 Dec 2026 20:31:39 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b96sm2614645a12.13.2026.12.09.20.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:31:39 -0800 (PST)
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
Subject: Re: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 15:18:18 +1100
Message-Id: <179687629864.60754.6217964265399275104.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 Kairui Song <kasong@tencent.com>, Enze Li <lienze@kylinos.cn>, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <skhan@linuxfoundation.org>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <20261210023410.94530-1-sj@kernel.org>
References: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
 <20261210023410.94530-1-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 18:34:09 -0800 SJ Park wrote:

> I feel like this is bit too much open-code of MGLRU internal.  I'm not
> sure if this is the best and recommended way, because I'm not familiar
> to MGLRU.  I'd like to hear what MGLRU maintainers think.

Makes sense. Sashiko also suggested moving the check into mm_inline.h
as a common helper, so I'll wait for Kairui and Yu before sending v2.

> Any reason to not using the simple and useful folio_test_active()
> helper for non-MGLRU case?  If there is no reason, can we check if
> MGLRU is not being used first, and just return folio_test_anon()
> output in the case?

Not a strong one. Reading flags once keeps LRU membership, generation
and refs in one snapshot, so a runtime LRU switch can't mix the two
representations (and isolated folios get skipped). Probably overkill
for a filter though, so happy to just return folio_test_active() when
MGLRU isn't in use :)

Thanks,
Aveline Noir
