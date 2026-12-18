Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576093;
	b=FgLK9NrOQQRJB91+64HTGcJVhb6m9b9U2tm/MLdLDYJwjwTWtAajqGiMRDp4Dn0TcgcU
	 Qn2QavrVBi2yZmWlt9gOnzj8771Jdm+lGo7aKGkJcqGWxY1Ef4QaIEtTm6s8ikKA5q6tK
	 VV4BxgU8vGffH9C1gpRO80LIeHD2vKnWEKi5FJJybRAn77hU3oGsnoKkjBHdk7w95tyv/
	 PidMgdgsrAtg8N+hpHUAr4teTk6zqkChprw2mdzMh2AWvzJotrvrV+6CBdTyDU7az/Ubx
	 NfCMKO/eA7bAb/O6P3aadKUwoWrU009riJKC9VwM+1YXnKF99zHWTGEJUkoNomQYkDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nq1Eo2zNKsDpkHSdiK+yK5DXY1qlp3euPKWC+GoYL+U=;
	b=clUI42CFRYoVViqCYzlL03RegNlC+i7gs4eOUr9CM6/yzbSjFAkTaKIHbqFHGn8HlBoQ
	 nNY65/xiaABOvS5WpNqHmTgrk0N//qt1B8Ovs53ik+gtOfwGWu0fT9D5pWYN8lQp9LVdg
	 DhxCR0R88Z9GBfA06m4Gc2kE3mlFbbv55PE7v+EcvCr7LEJuQl9eXIUcm8PxOEdtX/4xR
	 rjgoQxcTALybCjzE/M7L09kDZBAfYEmBHvh/o/geM4DCYqUDEaPa9ADRZFP07D9OXtd6z
	 QhiWDaVoj2rTiZDL8AXSmgjpaWRvjisudpBcOtmQgNd13sD7+1mrX4HusYQOfLUoM+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7sXWYWS;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3EB606A685
	for <damon@lists.linux.dev>; Fri, 18 Dec 2026 06:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3EB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7sXWYWS
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-67ec6215f4bso589542d50.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 22:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576092; x=1798180892; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nq1Eo2zNKsDpkHSdiK+yK5DXY1qlp3euPKWC+GoYL+U=;
        b=V7sXWYWSlyX4AkJ2h9wpG2DhYHpecabG8hXoWOJ921O2hEHj7Gd4VPhsh+TeFZePAJ
         LekOsbYA8bGEXehUydnasZKINzktWJaCm/4EQI0PLbA1ougV0Y4jRD6C1znlsxskD6Hl
         28UkzKRmScOnTjxg2NQmJOAxEEn+oQu9kDCtgAOR9o4p6xO4w4qoJQf66/yB/fgWvIAj
         hNk6ZwqoQdmz1GdCzUupdh8PJiFtlHzv1aafGj6rmK0ebF+OJ3TlCwrXFUsbtSFd3e6N
         cupZvwei2wo68hF0DKDlqxpAqxhN0ivCf+3YvkC1069IFM1zDVvWEXfuM3BaVju84GrM
         RfSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576092; x=1798180892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nq1Eo2zNKsDpkHSdiK+yK5DXY1qlp3euPKWC+GoYL+U=;
        b=Z18b1YpFJcCFzKPyeuijIUwZhJCYoFPs5BKCHSurU6C+lTHF06zHuzkZE0gLkWuQ44
         xowo71POtnLvJfipIzni3NTOTzRc4yK2GXmKxfEaHnST4WrQKC+ajcUPNK4zHntYK2U9
         aWgWg1hXhHUrDF0bEZAuxcZoRzSMkNT1Zt+aNdsrPIAViY0yhkkGJwRbOEIOTamA0pGm
         6sghKIjXpIoMkvKx0nsmeICOnQ+csRCIlNGun/W1bHZ583Hzj9NDGYao4zDzPCs0+PLj
         uInSkiqteAqs0OIbliFmFMwR0nmSL39IoZHsyeo7OifgrhGwoVNqHUN8Esro+YPD3/VV
         aUFw==
X-Forwarded-Encrypted: i=1; AL+hErExrNYZ0d8sC4wKYlhP0ret+X+oYr3IBk9NWHpGljbCO29i+LnlH19o32PW7rRMfIZJKhygbQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFH2EjqWsAIKOjAB4gICfQrEKFQ0AsySNg/7PgYlKF4YWnezG1Y
	VNgCJCCI4hLFLX44EYTaC568YuDKCWDyhWXy/nc/dg42MGJFharA5aqkH64EcfHjew==
X-Gm-Gg: AZFdTZfWyml/fuuSJCa3fVOxhEoU6mY1SrvYsGw8cZG13SQKNQIqAW0T0v6VkxZ1Uu7
	sJ39DZ24ORZWORQlalrzQN/PxV/h30w+RORZMSRy/kM7sgsU4Nvx3UtnzmsZrB1SIqg5H5f5V8s
	Ca9YUOwM1UuVSfBaKPNfGjnCznWXtTck5TJyxXfBTQSgS7qdOw9Xy93sx5aJbSHd3/SAvJePP8z
	anpGLfyyalsBQCQ3TPLYyo3fLR4vfYZg4vbQVjqEW5YvT6vtQb2VS3cjjhYoE0c4bGAI6JYDWIv
	aPD04BkMmqU/GnT0Yy+C4GnrCY/YxvGqxYxhx1MMaRITrDwHneMGEb3QP3trFeEbRu8wrwl0XlP
	gkj2bwhH4+KbxTEhNJ4Bq9CNpRDXHrsbsad1WdcuCS0g38K3kjat3PWQDyeBCawrcb62bnLaHmy
	W0/yPJos1Y04Ok9WuKASUpUWAWaPqbM+NdqTby42haip1niSvf1MgNCYGFpLDs6sYRq1hDUPLFX
	Hp1QOU6rxkUjEdyYspx/JtHr4jzXdHDvrXJFmD8Dj7EnJBcLNHX1rbIRPbCV3RvkUXYcjS/ZoSz
	WqblHP3EE2pDxS7sB53pvTjDcQELFj2xebf6AsT2aCIBNssCHdrWQoywu/Dmlm3nwzFxmbNZX/I
	VStDUwtJlMDVwuPF/Jw==
X-Received: by 2002:a05:690e:4009:b0:67e:c98e:f866 with SMTP id 956f58d0204a3-680bd5c3657mr1470261d50.57.1797576091908;
        Thu, 17 Dec 2026 22:41:31 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095361b1dsm4278351d50.6.2026.12.17.22.41.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:31 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: apply probe_hits_wsum filters to node_eligible_mem_bp
Date: Thu, 17 Dec 2026 22:41:28 -0800
Message-ID: <20261218064128.52616-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218050622.184076-1-sj@kernel.org>
References: <20261217205833.42732-1-ravis.opensrc@gmail.com> <20261218050622.184076-1-sj@kernel.org>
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

That makes sense. I scoped v1 to probe_hits_wsum only, as that was
the immediate blocker for probe-weighted schemes.

I will fix this in v2 by applying the probe_hits_wsum and age_ms
core filters, skipping only addr and target, and update the docs
and KUnit test accordingly.

Thanks,
Ravi
