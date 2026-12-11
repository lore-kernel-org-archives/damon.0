Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996941;
	b=ny5hhKDm9V+phyFb0FSXBY/bxvgIwsWvSf381Gu3ClKKdq37zZQxv86/n9c9IIptjxtb
	 NhK4IvBZN+6bV0mzQGWTOrRIUMG0F0Wjov667JcxqbXFTnnnOhyvuVlXb7nLFR33rfPiq
	 gZ+TxKKrXRA8KngkCx8C1HTe+R6L0HrdMIpo3GzGNdnw2aeB1uTlgpuffE4WxXQdT+SlE
	 mQmpCUpiumQCDjdkB9YrxCOd1B7SM8udwNgGk6fTAXgyParQfiU4XZW8YblrgfrQO3+PR
	 21TQ8nLXTaJEf/69LWIGBNlEZSen0fluwykYtPVlwN2lIGUInhWHw5Seu0a1ZSAQfrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=NEA5rvI3uQySaO/0imd1L41ZYDICBzAODyIUqjTR/i8=;
	b=GyTOa4vZkxxlPJUNnJKg1YFpIRdBTaBKO5YyCLEK8mGjqjfzLY5M4iPlfoMQ5nzZtqj/
	 0OEMiux0+onEmWJnddPjTCWKdwu7xWW8vGqKWmooZW3PSCSflLSJAcnhwRnTggt3oc3Zs
	 qh7WzixalsK5BrLbswDpHqhZl6W2DzoIR6jVoAPOk4/W//C9JKo09qhnDwzX9DmuqyO4u
	 cuLJIkS1oWrh5GiejvRmDlGHZ+5rIFl5TkUqWxJlJ/wRjIRghAqmgvWN+AEUPhbm8/SdX
	 5hLVN8B6izEIHobjNXr69HlI0BY3w7v6ywRCHoJtEUWsPLm7gndI0NHAyUZGtEbR1cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Srz+do4J;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60768606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 13:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60768606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Srz+do4J
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f3d84bf925so631005ad.1
        for <damon@lists.linux.dev>; Fri, 11 Dec 2026 05:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996941; x=1797601741; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NEA5rvI3uQySaO/0imd1L41ZYDICBzAODyIUqjTR/i8=;
        b=Srz+do4JynisfSgERN66vSKP5MMQ3s3ttUkmznBPTQaUY3frfXaSbvt8fN6TK5Iy01
         FJsMb7Ji5OR7PXIAa/WioV2MGGqAsvKdsaLshljRlkrhUK1ktuUjMzbn1RSJG4w2tLJo
         4u9rZQxCoaep1sO6Pgee+roYniNvOsA9v08kD51rqvsPkccNDWhMZX8hpMWMKg2pn0/8
         rYL1swl/kaL72qF0bPcAXdFVqwBmsyRljYQzEijfjPtI3xckdHHUKcWZ6k6P8wQYkukd
         BV7lk7Y4KSSnxd5DipoZYSQi22Oqsa14UgmZqEwzdGFM7YFpzbXNB9APEXp5rt0cr2Ph
         TEaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996941; x=1797601741;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NEA5rvI3uQySaO/0imd1L41ZYDICBzAODyIUqjTR/i8=;
        b=BlEwN8zwBw004RoSBCqknRAxpguZZDxJ8oENJpjatijxY3tBvW6ssUiwxr+1+U/KhZ
         yjnxKqJzkn9OjHQne/Eq7PGvCjqazvJlMJAk6ba9MGvFsh22L8GPkCOJy0tk3UPbblj/
         TBcbzvzAwMEmfuIBk7YJhcW42fcEgR+vVJMG8bv/9ShStZtFLHU2Nw/550kK11kC3dwE
         UwREi0N4t2QVIVNRCG1A+ogeJQu5Tx8sUmlUiuorAcMuTV2WutQgpcLI+wHnE53fedGz
         Xm2EB0Mrq5N62eWTzejcwpANoPeJjJzm2+VY1B/dwQTiGO2xEO2uQt0x56TEtIgp/udI
         fvTA==
X-Forwarded-Encrypted: i=1; AL+hErG0YMe7TwW37OQDskVMY/nks3P9SBdcxpMnJKsI8zkrJT4tl1rhnYEzihAfjjliX5VSn7QzhA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHEvOXQQ2F2u+vBFvogb/OkmUGQGjKBY3jDlX199hq6JPXLq2bZ
	30/UV9SniElpOdRayXRAVisAZSS2mpopyWpHC/J2DmYOWvwc6EzaZKsi
X-Gm-Gg: AZFdTZeF424vDT1yxk1ky4vOClnc2Tpxa2wi+nsdiD1XwWrCLgJq/e2CEDNAyucf6Br
	e5RHWZFbLY8KMvgorBdoXoexxuDag5AnSa2Kxwv+5sD0TokuIriiMfczRjgm0vhu58EPLYnIdN5
	AJWp1bvrc5tpH5DoZ+R/4Va60PvQYLmtYXChXmKAH7RbKoVMwmrwG7g/BMD/A43ejHkY43JGteZ
	0cDuakGIm+RM2ZEREpN3UygNztvUcw6roL965osYSx8gqS2TjKHwFXn3Ld0jG/pPJu2aOdCT2yn
	QpOYvTVbOjTD6IHCPLmkswWP6EfNJlh1bRln7rJwJ7HNbIHkKC39/w3cXT6fCggB5X/iSgG7RCC
	vcvckR8hWLXFtpoTZu78EpDwRIvI7jijvmCwdmyj/2b9D0LOcxXUDar92EdKhaTHojPaeqP5XWx
	f9fyi0mGu7UshObVmcR3xzYap8Sd481VqLyrPos3XzclEXQ1KHq71gicIO85aKBSuRlH01vEzKi
	+O4B7+akg+MopMgRKrUjxbtguchu14iGdGfkHS/cs+Jpl5opezNyVOugyWF58QZAM8BjmcKpnwH
	1ypfi397nOzYyXBOrW3Z/yPUxFzFzs56kguiAOcsa/obw+Ejet27QZvLOEM/Oo+cBrCXRUvaqwK
	2CUyATsJ7+URcWLfGNoDs6GVf/fGVhp/tYgRiJDUCyvmMd2FDQksXYobrU9AfaA==
X-Received: by 2002:a17:90b:264d:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b8c2c04aaamr1081736a91.2.1796996940424;
        Fri, 11 Dec 2026 05:49:00 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm3837636a91.9.2026.12.11.05.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:00 -0800 (PST)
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
Subject: Re: [PATCH v3 1/5] mm/damon/core: fix 32-bit overflow in age
 conversion
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:22:20 +1100
Message-Id: <179698094094.7.363436141837121443.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261211030914.2026084-2-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-2-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Fri, 11 Dec 2026 11:09:10 +0800 liujinlong176@163.com wrote:

> Multiply in u64 and use div64_u64() for the division, which avoids the
> 32-bit __udivdi3 helper.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
