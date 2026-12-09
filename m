Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795389;
	b=bUvMmEHEF0j00axd2KgeJjHEXMQ1YCJpFNR7/+Kh9CQz2ZTRC/AjndgPPxn63qNCg+FZ
	 rh5bM+WQsWxzViGrPFtSlAcVm+WvYCVgIXRTLQ+K6B1YOHrsEJrB2jWjb4+1MYMGKIwpZ
	 UN8rhxJqdYCwmFdEN5PWd2rXpVy1RoQnR+I3Ks4LzB3htnxogE4J6+p8Jcgj0uolWyDeG
	 GtJE2xVCVg/+tTcXx6xP9eVmhrJSzWRsRNNTUHM+wnNNTyN3PhjbuJipIjXSiWcnceMhl
	 sXz0wZrkP/fX2dmCPdG6mix1a7pU+oJ/kl2VvJH0blf/MlIofiKcXKUlZxUnS2ENbVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
	b=UmXAPje0FvcBeETLbNQn7f/qUvXlFdK1Oh0OqhRimhiKD5YBe1ujMp5CF7QYO5Tj7pUm
	 q+kpwYcExipUleNYgeZST7rHvskweU7++Yqp0hKVLsLyYScOcxU2RdNbIVkgQtzHop2Xt
	 dTNiFHf9YwkR5wL+nC2VmI9wVtrkNbh/i7onE+FJ0MXlB2jYVQqIArH3+FwprBx0EcgQU
	 6Li1i0rjA30iT2KRQraTDRW28E5VN2A9nvoMJoZ9v066nHPmkU0plqhoQCCkVS+4nmTSy
	 AMbzw7k7d18KYFMJtGLyifw+pgNVFrNawtE+VJ8ni+UtTgb7jVLW78kpayq43tJ0rOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EPV/YGf4";
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4194C606A689
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 05:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4194C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPV/YGf4
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67a51292ce3so160497d50.0
        for <damon@lists.linux.dev>; Tue, 08 Dec 2026 21:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796795388; x=1797400188; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
        b=EPV/YGf4KSI8LicMmrWmd/BzdxURUd8zKYFGNHrzbX2tVnNPdvs9gphE4tmBy5gFOy
         uTLF1LWGugAFr1+cUSJitQwrWsnbQ91TcZatq8GZBcgkEExv0E3wBY/sNoFiOXYXy30W
         XS7ZKW2uhdnMe5SXjBGiExRi30LulLFwAzSliVuv8begww9rWzM0dj06H8rHQG4ItUMG
         T/7/gkWr0qqmhc6Sf5ijTLQEaDXCrVIMzjZsTITBkVuy3/dQHVYGe44H77XOGe5djHZw
         kelp8eZdUdLUy7jaBFt+q1nGVWyptF1nDMo2dEJjOrTkdm51P05BRp9ewknaYciI2fcN
         IQ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795388; x=1797400188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
        b=q5Adz4PnfbT4QweBLBBBCj6sSH7yO7CR5d3oISosLU5lUyZCro1hxWFI7J4B4ie6rG
         vgbCsaB9f2fHkSgTbz+GhtKxgTIGZ0QdrzseH62JAOsRIcPVHM93OXPitv5YBEmAeK/h
         gVtea9tS9BZXvsjL73AnrSjsKS3o26A2l/AFk2Zo4ij3xFKRlDbXmcBL/e28CmFlAI3y
         5k3KpZfdirhLLnLf9kfhQhzRW2t+LxpIDfSeTSLhR3VFeEYmp/u7U+aAZcme9uexAbEN
         KpcFKH0qn4KOy+EbYcVoh/RV9GAlxOjf/XQP6dHyhaVvL2zKLpZrXKY8SgYh9NsjMRN3
         p8tw==
X-Forwarded-Encrypted: i=1; AL+hErEiD2ydhJE+3qtWLm6usMGvyDO5qcIY9JnAlMfYIdgGCWGKjLiLecjgc0w90iYdvhNOax1GVg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9pkpnxwMRXPIJRLqANzwiLuzs77PtvWTYeWGsJ3hpQMGS59yas
	vM++jUXZgMPRREw5fFzG/ToTCLVaLc5Og7OTz9+gOY5+4KpN4iZFNi4=
X-Gm-Gg: AZFdTZcofd+i2QbwgQAFClBhH4AMc6sXLbsuz/QW8T3M5dyUhqPZQYfIw9s0/WBRlar
	sSYzs/UzJdUAWxarrpTShIcF37pQfLTLpAfFwab1yEQ1utW7OQltxjhB/2aDTmQ3zbYPjWi02XA
	zz5N/2HUcfaYzV3Fx6A6HpfRZt+6NGhlBxTh2NdHRAcWHM9bgyyw8KDvfmVY1SwEcI1lR7X5H8L
	qejcs1R7yStkO/Od+mu/ifVp+O7M7phTi8eKIds1Chb/3lAZFhezQfbFeKXkOlpDBGb+yitYOvO
	8Hc9VG2nG6K+L+N2WzU6NPYR/5hhmufnkid2AXFXKHMCoeKHAyEd6Y61pbGxA1DK3OVNh2d02hf
	znYXPvYw6bVh3/ruYmIQxTCWyMW4rC9b72nvQ6oS5vDvcy42cjTIj8A45O+4ls4K5QFrbUsqFRr
	FwZhgEJPfoFkNV/VnjJAB+u5OpqKdrdRJ7Vll5Gkn5LNUTN4GoGRaYVPqWuOArp+h9hkBKbFlVc
	cyY3Bvu6O6sljezuAe6ySxH/YjArXFt+Tqk2H8muc828XadROC1CX5d+b427lIQ6U6+79zXmuZ4
	Yr780Q33TF+JM3cowe1JH7Ae47dNKp1AlHhmwELe7teLEhue/SbvacvDP+7itVySQETYfOoBQA=
	=
X-Received: by 2002:a05:690e:1384:b0:67b:f394:1d40 with SMTP id 956f58d0204a3-6802dafa646mr683851d50.50.1796795388220;
        Tue, 08 Dec 2026 21:49:48 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:bc48:7892:6a13:5891])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb138besm879658d50.22.2026.12.08.21.49.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 21:49:47 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: David Rientjes <rientjes@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	SJ Park <sj@kernel.org>
Cc: Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Tue,  8 Dec 2026 21:49:44 -0800
Message-ID: <20261209054944.88433-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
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

On Fri, 4 Dec 2026 16:11:12 -0800, David Rientjes wrote:
> Davidlohr provided an update on integrating the CHMU driver with
> DAMON, noting that the CXL portion is complete.

Hi all,

Two questions before the next meeting, so hardware-sampler work
converges on one shape rather than branches.

- Davidlohr, Jonathan: in the CHMU driver you plan to post, does it
  still deliver its records through a perf AUX buffer, as Jonathan's
  driver does [1], or does it move to a different interface? With a
  port of [1], Kunwu and Lian's perf AUX API [3] and Kunwu's DAMON
  AUX backend [6] on top of my DAMON series [2], the reference in
  [4] already delivers CHMU records to DAMON through perf AUX.
  [4] combines those pieces in one kernel tree with QEMU CHMU
  emulation, as a reference the two shapes can be compared against.

- SJ: your plan leaves AMD IBS, Intel PEBS and ARM SPE to milestone
  3 [5]. The user-report series [7] has now landed in mm-unstable.
  Your guidance would help us plan: should the hardware sampler
  work (CHMU, IBS, PEBS and SPE) wait for milestone 1 to land, or
  continue in parallel?

Thanks,
Ravi

[1] https://lore.kernel.org/linux-cxl/20241121101845.1815660-1-Jonathan.Cameron@huawei.com/
[2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/
[3] https://lore.kernel.org/linux-perf-users/20261009160010.1829642-1-kunwu.chan@gmail.com/
[4] https://github.com/ravis-opensrc/CXL-CHMU
[5] https://lore.kernel.org/20261115205305.99823-1-sj@kernel.org/
[6] https://lore.kernel.org/damon/20260816142222.689624-1-kunwu.chan@linux.dev/
[7] https://lore.kernel.org/20261124153636.91854-1-sj@kernel.org/
