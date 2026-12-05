Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491080;
	b=HXnLYsrQ3zQGLmmKGBLj4l5A7Rdybh9cyY44m7/t5j3TPnYI1MxD87zc7tCNcKuIdG5u
	 wJnhDbb4QCvI6Ook9TgV7cqkxIjt+pFHSH59dRRLyRvkK9TAlsO+2+UOfJF3JKWArIuPz
	 Y46GuHuJEQYRaVSAAW9eDVs8GYgORirTuHjkMd6KvLh1drsh4xpvwveY3hfd7y/EbYd22
	 P65n7sQyBsB967c/l3Pw2S4OT6SNMXwaTTbBgR5AzC/LzRQJ5h65++LgEDDdyiefP4I2U
	 zho7J+7ITBc3vb9zf8M12DW2BCP0ptDIRGmifVMFqffiCCJ+nqpLWQnsNf59MOnG4zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
	b=43UMttxMSG8AiHWaLkGppQ1LwzREalBhkomQfY+KAKDfhurU4nmaWX1RRhILCZBA52gx
	 M+Uzva7TEl4SARqcdzh+hMQk2J1sPGb8FGu+rIziWVupcIBD4/NPt5rP8JGNAiwtJnUh0
	 6LNsHlfrSy9q02Z2Pzq7XT0gixvSKgurAkxVE8p3lX+CNOYQgz1VELIPPE2VcXrxxA2kq
	 oNsC2uevpfbII4cXmKyIuJSCDx0h3u8iqbKmmvxGweSYULyPY4s5eqVmY/pB5E1d1zW4n
	 8nuSKRu/tyEldRIKKgmJehoM0eEskNZ4flyA6uqyNHPsf2kc0utdNVDKjW9xyvHcAdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYGP5Sk0;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067ED606A31F
	for <damon@lists.linux.dev>; Sat,  5 Dec 2026 17:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 067ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYGP5Sk0
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso10972765ad.1
        for <damon@lists.linux.dev>; Sat, 05 Dec 2026 09:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491079; x=1797095879; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
        b=oYGP5Sk0ZVIFyX7zw2oSXDsB3u8zr9Pir6PDxCDOC8qFVGuhVGH93JEn3pucVFjD3W
         Vyqexutsmtrv34nmWuqn1GiJ4L0fvN9R/yyk2xyPNnW+7tWxK/2a/gXvS241Dn8Ohb4R
         L+53fd3/tspbry3W7UT625k5rwAX9NDNWfIQcI51O5Ytb30ZRfGZN+o07IFsJI8mWUfS
         AFSEa/7lomMYGOAE7SWB3k+BD4o+9BXGjlI+7zfK4gjvTAQJ3qpn075SfbHTBffgAToG
         G+YS2m6+QsGynDvDnAxKErgZuoal5XNnV5AgNIHYrdJaucjeYIEFjjK7hoW9uLQtfdYP
         24Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491079; x=1797095879;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
        b=ebuKDpRhZV2zjjXAk+nOSMJHC9j97cH+D3PSs0iuCKilAPdzVNDmQHPGqgRlEAZHZe
         FbUscBaO2pnvSnJhsqGeYE8KvNgcevC1Jb2IuZt8CGjMm+QBq4fNldoejrAF9GR7XZv0
         GPGDmZ7U0jp8lm6MLtxnHDyFpHw2WHqExOCaylsmjpdgL2FPS9kxk/oJqbWd3sl5pniV
         oQrm8sUpFHcO74LRVI8FmxQsljuPxjpSDvuUPtYPFPOeCfxSiJaoxC/LIqNcZKISjxEv
         MmB5JSkXxPQwz1ILhmOm4Yq1NjoaOXT6JolUjWUuSOL7MDj3c8bYcxDX+wq1vAIq4arg
         tl9w==
X-Forwarded-Encrypted: i=1; AL+hErHw/pBzC8maT1CTv71WQeMq/XNZ5SBa8Cr6N9RErVNLeN5mxpWRH8UXvRKnROIk+LRIBdpHpw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQ5fL6oLPuxKY/o9ARx0KHqTKdkY3zmMtIrkwbeCcaOLdSKrWv
	2vUPO3nhLmqb/LTlhE0MyFCuluhh3bM02URAW0rJ3Pkd90afLyj16CZUxkj150y8MEY=
X-Gm-Gg: AZFdTZdHJLEsimCwIw3/j2h+6C3OAEE2LVP8gN8GqzXC7vs0IY1JTcdZUVz8ROkqJX9
	WOegMFNKANiL0iA+cYpjBnXg7vE4aL58iU1yQHqfaxU/KirnEMpb1Mh/EahiJExlC5tiTvlST8/
	JItkJunRd1t57w0beGSYCwPU1mmiLTUGHjr78nbxYWHvFVQKesTGkucfDqz5qFVJxx3OPLqdz7y
	LhQ0BBYuH8tguGwfKhF+LY9cYBG0dAzVvsoOdraYncNRCV6DxiUT9n2+xUTwEzDdZ1ezXEu2zdm
	6Fpm8Wn1jjzNlP1VSo16D7G/gISWLIYbCyg/YIPIQROf0/ap/fPt1B21hcNxmRrdiqpao5Fb2gD
	lyH4MANlUYrJdUK0V81ppUFQuI4BsrU0njMVH9HQl/JOfxvzqNGRSfa9AwLVrFknhfB0s8QJkUF
	QGdhFr/9TRvpIDO7medEm32pjjkWbDVj43DctJxZ6ShtI0pKrHffTA7kA0Kp1xGuVWxV35TPaxj
	wts+Lrgmw2QQpGzC2s47CG10n3rI2hkZ6ytFXaQKB3kIy3z3DtjQSvIVb5x1hPXYYk+9Drm3Vkx
	wd+4N5d+8xIoIJypAuzGWCWc4yNyyrJyI0Gjkz8Od8NLfGaB7wx0TOUdWM9iZ/3QpkElzmk6mm2
	U4y0+jKZPUX6ixeJLGOHu+nt0mc0CtTaxZWSqK7qb1qYfyLVT6NSQSmjBkLYYOMMdGVbgboHzDa
	rgsoCXdIc=
X-Received: by 2002:a17:903:2a8b:b0:2df:aed3:2ac0 with SMTP id d9443c01a7336-2f1ba135b59mr59004255ad.10.1796491079296;
        Sat, 05 Dec 2026 09:17:59 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793e77csm28940535ad.43.2026.12.05.09.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:58 -0800 (PST)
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
Subject: Re: [PATCH 3/4] mm/damon/sysfs: support LRU-activeness based DAMON
 filter setup
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087825.104719.3685824866672489095.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-4-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-4-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:09 -0800 SJ Park wrote:

> Users can set up the new type of filter using the existing DAMON filter
> setup interface with the new keyword.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
