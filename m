Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858254;
	b=KzEdV4UbtXZJWlxTiY8yIF9eDgnxBdkfsHj0MLj3gxrdbW56SSh/ep0+YyKuGD6FZQqO
	 finpT31uTpJOa4pvK05NPYVxfmflJ4ObxmSYhessGiHnThNHxKrr/UHVg3FB420Nluwhi
	 8NLqu7W1LDPAKMFtB4KpvD0OzEnPoZlasPRWQrqu+qIiyUwmN6SkzThKSVLxjz1vfsbca
	 8RLVxlu/4gzJxkJ6skiZu3kS0Hs5p8vDe9lCD++UbGWzrL+ZoEl1si06dMd6VJ92LBL9a
	 TCgpdBTUDZwJdtktEnphY9CwTJdJY1SUNYxWFWwch/BtNU69jN5rO7bym1+4ayWUntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
	b=hbCLhvdFVQJ3zUoViJqOwPu7tt0GwTRKfhoWNBsCPceUz+usFkmd52VUw7h0QOQXqKAU
	 SRYAh+F157SyIlb8OwNyT5N3ONGg9e8kN15PYKvybaouAe1pWmQ9/GneQ4EuQFXliNhuJ
	 cztfhw2VQ0esgWvREpsn/Veri/fHzZiBXj2RqKl3nxOYPypZGSooUQKhC4XOiDCexcIa3
	 BcNpo9EkKtHnlfTy7NmIiZvsUs+JlLlkSBhuaPAQqJKyxTIRhhIweakqxXrVmIC+cAf4A
	 zDTytupqg9DRBdAycj00p206xEF4jiNHirnCqRAdEaTtMZzJWbWKqjzC2B9RHW8boJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZ7OmiCh;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E94E606A325
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 23:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E94E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZ7OmiCh
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b74e870988so5077b3.0
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 15:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858253; x=1797463053; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
        b=nZ7OmiChw08F2lM+lnIYGvJz0K0Pi1a1sqOHc+6i5ji2jHcrveAUSRRFDbTxsnArJz
         N3RaMb4KOniOW57U1+RywzeRAXQ/ygGAXSVm2IB+e2HH4B9SqkP1KUHfhXk/7syO9C5M
         F1WfYX9Jp9GbjiaNzB+v9Cx8BurYC4qga7qR70GldgMCDAJxAA06kD1Mysqf/nchoP/j
         Rff7jebDCJqGQm53au3VNTGNiyak16j8BZGLxdZlbiMEVCqx3QhjEX+hn1fp5w7TOX98
         hivePAtXoAlwRYI20UGWgUHL69Zt08ns54uBLu75polLueDJ8jg9r6QaDJ7Kk7i/3kMr
         YGOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858253; x=1797463053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
        b=D+PESVsKo4h/nJuPuWTzChDun9oAMUyxe02Ws/fwf2w7HFDteasJKzW0XEUb3kDB4g
         gdGteDAPY+LwUbZF5cQMM9uvv7wN6AWUO9xYis9K61TRFQz+Pu1yVtaWrKjYHpZxR/fL
         y2Kqh73XCeJsEL4hW+PdK8qcXemJC3d3XJVuF/EOXXgiJb9gYzbHgr1o/QTaXekCiP4u
         S0iksKbKAdyqshL/iSe4oNId2JSfU2jAYZADsHU37D8fUjbsx3Sfd4mTq7UewPvM28n+
         EXRSwoO1LxpPFVqBPpN8XtwJlrKHc+l5QOfzbOGWy7iS+6unjEG81XXNbF3X27VzPSjC
         ySFg==
X-Forwarded-Encrypted: i=1; AL+hErGuKvpgzbLzKUIM4te6NzWZeJ9PSTUqk6p2BnfFd6+x4xnm6Mf161h9yKnMwT2aYED2qYBufw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9CtLDGCQ3ZvYmH5xAZfto9w/7hFicstz5yXIohG5aS8quURaw9
	PUhF2Ws6+y8yS1AB4CfYf7+xrYHO7tDBaLIGKIUHXsMV+eI6omA7zcE=
X-Gm-Gg: AZFdTZeISb1sT1ORZ/R4LWDJFGFT16TrTKokR30K/SJ+XFUD6QC7aSMhGi+IGa15YZA
	qgIc4mJSvFBX5gcWMg8CtLkzozkHG3p+3Pc747Tncap1tjrRDmXKrwuzlg6+K1o4IgR3oMARV6Q
	zfO3rgXHpFFg7ZGWQRghWRRSvIBcNdcvG9Rbm6+v6rzMroOlJDpr58MxmesUtYC4qA8ygv6/8vl
	J8CA18tUeKWByqT3sFjDhz8sbA31zx+uK+gKx+hcjIjzQZx7rKMEYVSxdsLCJoVpaCsKE3rV8Kf
	GihJB6rRns86LkU5hikGOJlegosJGKS0XxJgpZSc1mDCF7AJmHgNveWH6Bwal6dccpB1zjU3NCe
	DIVZsJQGs8TNOUPdujKJdEun+Dc2H4ThoftUuhV4q82vrLJhgoMTNkulOJKpP01AEBz8MUAGNPq
	2sLp05Fp5zKh152isuQmw+6dRjK7sEZKW0m01L4hMKkAgYY1JbY1Hh12gY1zws+viRr9d4HFTwL
	RxI1v6W9glz8ac1J8jJ5AIv7EAr5mx7Qk/hyL192iROd+cDJ0W/ufNMjPggtlwY8lVyo8VAcvYA
	qyXN7Q/59Ft5R/BB0I++YSrNvYAGLTcXpeWtevRtzwU1ififGweC7JoxsRwXVh3M64o62fk=
X-Received: by 2002:a05:690c:e3ef:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b735a49126mr16599697b3.18.1796858253191;
        Wed, 09 Dec 2026 15:17:33 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:9881:7b8:66b4:e3c])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d40esm16157477b3.7.2026.12.09.15.17.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 15:17:32 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Lian Wang <lianux.mm@gmail.com>,
	David Rientjes <rientjes@google.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Akinobu Mita <akinobu.mita@gmail.com>,
	Andrew Paniakin <apanyaki@amazon.com>,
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
Date: Wed,  9 Dec 2026 15:17:29 -0800
Message-ID: <20261209231729.96509-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com> <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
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

On Tue,  8 Dec 2026 22:28:04 -0800, SJ Park wrote:
> So I'd suggest you to continue prototyping and RFC implementations
> of the extensions for you, without waiting for milestone 2, as
> needed.  Nonetheless I'd suggest to develope non-RFC versions
> after milestone 2, on top of the infrastructure that will be
> delivered by the milestone 2.

Hi SJ,

Thanks for the clear sequencing. I will follow and review the
remaining milestone-2 patches as they land, and plan the non-RFC
hardware-sampler versions on top of that infrastructure once it is
in, with the open points from [1] in mind.

Thanks,
Ravi

[1] https://lore.kernel.org/20261126020416.87656-1-sj@kernel.org/
