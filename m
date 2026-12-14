Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272800;
	b=DTweGQpmPvcKeOtjMsDx3V+AVcla7+Nf7XDIZTf9TSOy9BiaHzGTanVyIMG+mNPkV6F6
	 2Q9WcZRe5qFruAWf6RgtWCKZ0nqJ+dEMN8Tml7Ho12NMeDv7/tY0XND4B+8wNnJhad8fe
	 nxbFMTBy7lCS88ks0q4Sgqvrn4fV9Dcplsl4A2f3BVlyVZ+rBVrkFwzdnIplX/EZ6FiYh
	 QHeVUDpPah8xPxGgpjfZenKQx9rwJNVH9IpRFgM1Gf17K0fi3wdyYSEs+Zw9pk2OA7Vlj
	 RSnakNLUCTUzZsqNZfINldZw3LrYdcubQjQh3xC3+CrmWQwGt9tbf0YnVfubFxD96AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
	b=KzA6HcRNVa+cPtSHCO2XotX6R9Vpq7m/GVTwxsAf9dkaWLqubJAUVrXNmjqGjHdVogL+
	 8Sajdy+nnfCrPgtUwpeJY9W9g2zfzB0361uoRQU93kg+GMPCmf/ee/qGKGMw6Ymr+EZee
	 O4/+eMfX5fHuz2fBvxfNNZ7Cx7k/aqrya7v3klEQ2s+Uic3CQdy+D4xzbbTgdo0eWlkW8
	 iDbAp4wanF25WVJuRG+y25fZf1yHJtWGgZxF/VsvbGd1HiqPBd29u3rLCuggo2hjy7VUA
	 iirisBcShfrAKiGAZDfSAvalKM8CTxESXiDZvEW8NkU8SlArw+I9KX8rsjCX39veDNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCo9BqVG;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4115606A322
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4115606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCo9BqVG
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b9caefc1so536338a12.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272799; x=1797877599; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
        b=cCo9BqVG3CvOYAm+hg3ix1PVk8SaS01GyUnNU3NBTT+OuWOrL53zlk7b5n9ZKZyzJo
         n5VBhZ6NBlaygSu84H4KJ22ddAKSMjnVPHI/J96hAM3pig7OD7FhQeDT2C5R9n6Sqaxn
         9EFxEngh63ADdyrXpXBHmmfnumX3nxF1ZKNFbdJIGjJlFg5aQ17+XPmTdmhwJ/WvoGRh
         XLaIwyYlWSFBoj2ZQ/o2ISE9vmt566NeiSb5NPfFHvNU8ppdgQjki0y9kQrpONls9oyE
         PjMpkTBcFG8rRYopstGLTjeDHYTrhN0r5dJwDQYxDsjyyu49a0wxozPXnj9mtzF1xXk3
         6j5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272799; x=1797877599;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
        b=cyAq3nEFc/IwHcf7TcDhBXyCYfxc7v1U08ckDeuKE9DYmE4gF22wiCx/iL9BSnutlo
         SDRCtQD5eRr2ETpaILo1k83QVARmR9ifD8zAmJS6prfHtGGM/Nc5QIWFFcYxttZlNRZf
         1VGn1fHowpcjCk1Rk9tAjmlFYPBylsuEiPTinHAt9su6bY6+ITnlNuxsJ0IzAUhUv9mV
         tgg2cKMhZ2VMUHl9qFmFCeELJ8nNoaCHJXzp/V2zizBKYRkaF8b5/SSC+lv7deOmPUYP
         Qi2hBhfaVy/4IO3U0uqmsIUaUycBTm7UNI2A5vqeVAtfLnf8W/6wMBowQef3MqZ37NBW
         wseg==
X-Forwarded-Encrypted: i=1; AL+hErGJTRT/CrwngcDvCtO2/jyU5Jx64UDSPYHuaX7vYhvqZqsJgl3sfI36/ALXolHYv3LqRylxCA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8FDByUdxvypUvi6KnKBJDNu7Di7qKQw9nn7nBQQMOKFri2SBxD
	QhqreGrul0zTmUD/bOvoLmtDIRbat5rLLqyyfikRprYfV1lsdSvkAr1W
X-Gm-Gg: AZFdTZdq/Nm2O3PSzil5YYTol9ojWT+OaHQmkKXPUaznxJH7qlx3AfSnK4+h+QJslcC
	vYSizxxsLuWc9jzGRXQhA+LBIZ8k6PdgZdRc7sTmvwJUtSHxGfWJWFE7MbPC32+yQrS6Bj4gMdc
	46+GDoJLJEQrgxgkSAHRKUx95sZM1HwLUxuMWh/SqVjv2eTi6yibvogqZC1EXJuop9SYOGXfWhZ
	FyZaan5uOrJgCX8Bso5JzxY5L7QzVZni7iI8wppcIf4am7qgrYQval22j9IpOdNcBUwWCkYhk8J
	CqiFVGcakzvT/7qrnsJpyOGaSodJfggsAAUrigKqA8olo0lE2gcsZfxqeoggiemIPypU6PbJP9G
	98BctW0TIm73tXPEGUacjXbCRdoSFOe+GswZQ+bbcsU7EwV8QNp1BYh3SL4YmheIRvZ0/JuNdFA
	mraHqEUuEx0ks85iFNmzDKk/MMsskH8dT4Vs1H0zgkrjnZEDUyfb2IDk1V+ydQcVrffr/eUwT0z
	Dwa9E1V4vLMhFUqB2VNgB9VbrGo2S3JcAxW6U+Pmc/iJnrYjboSuDs290fk2y7sqtzCXT3nb0qv
	YnBN8iOM1HOTWhUAYe619tM8S0Wz1InTE/3YRvLBeKgmagVaXDBT0k8pQPeG9egN4sQRt6rMhHG
	3mebUF3owt1yqr92GaWuh8Cx5oL0xyQA2wP8vN2trzqRqGxRdszkPh8/6sTaxExtP43Dv3xbLhf
	64VqHk5ic=
X-Received: by 2002:a05:6a20:c902:b0:423:fc03:6a35 with SMTP id adf61e73a8af0-423fc03723emr5006137637.85.1797272799015;
        Mon, 14 Dec 2026 10:26:39 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:38 -0800 (PST)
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
Subject: Re: [PATCH v2 1/2] selftests/damon/_damon_sysfs: support 32-bit
 systems for size range
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:08 +1100
Message-Id: <179727156848.89.11423796210870872997.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261214081531.501398-2-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
 <20261214081531.501398-2-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Mon, 14 Dec 2026 16:15:30 +0800 Enze Li wrote:

> Set the default to ULONG_MAX instead.  This keeps the old behavior on
> 64-bit systems and lets the tests run on 32-bit systems.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
