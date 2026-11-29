Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795930294;
	b=JZx4k0474CMhbHxT7qXNTWA1Yy8b0i6+Rv/TiIvHPxaeaiOuDXkDAcQONHjcWRWOQmWh
	 tMm/6hqC/mBlydUoyWDXT5zXD33TRBUNxckLFNhKUDIBUNnhAjtZdBVhb30wtrkAxzbdR
	 uQT5kiNcJj3vTWNK3KXxwS1MG1j+HeD4WVu/qCEkJTs69ijRDQawhEmylXZaYxgUtl1Iy
	 qCvZkm3mVBbjYLgftjsBBhMuofgjcqj1XVFrOz+8U07vMhgpvq3SEDmU4FZKodMy7wXja
	 UwyONm3SNBuKUo3ltNNqbGEref9BW1fyd4rKSHmFQL6BH1n+4McQ0UsBq0Y0jE2nEmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YYwSlp0zXIkMxZ/LebXv8YsavC3P7pjlzZ5pqAvztBo=;
	b=00gYVRZysPV+cvMMKMzR/u5BNK66UE0ivGqf5wd8Ipmf23kUq23/xFqn1dk2XapXeLGB
	 ax6opZ1du++HZgZj/X9/pWu7hUmjofCF/kbePIJ+DLENXqSvTG5e6q1LPBml7Xn2lgDYS
	 g/WznEOZDGgKA62ULH602SxIWZ49ll5vVZpqPgd2EFJ2+n33hLK+oAZi5pS4nISKY0epn
	 PNeiaKImf1LsRFDL2/PwuQKOxISNh6MoF5hWzl+GZhO+vSy9xFQL5N/OoR1bJFotS8g7X
	 go5LcR+8WajhRXv0pjfOesEHpjbU4OjGShhlxuhVZBuPVqKP1G4Jl1aQ5Dkv/a+6uRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbEiR669;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8219606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 05:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8219606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbEiR669
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4b5cae8da04so3171229fac.1
        for <damon@lists.linux.dev>; Sat, 28 Nov 2026 21:31:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795930292; cv=none;
        d=google.com; s=arc-20260327;
        b=rf3iC97f92k5syoqDuabqAXr8Yc3l67sV+oNlp8aJc6lF88M+WWjVYdQ+vVLNSKqPX
         4fb56xjzwTp88MAalZpGbD8nRezhmhVbMc2/IztpffQrTiFpxslasXX3aaPfyvWmxL1T
         kT39/rnIULCZEyWa94ympwC1/+ktlNwA3x0Kc3GEgEdWRpIoubXFj45UArbnGd48s1ml
         LW/x3shAnMrglweBjxUkWiDR+5ee9ZiL9c5JbF4PHtCw7vscTzayuaCtXxyk3/Ou4UAi
         RH3m7j+UnGj313NmdbCHbGpO/F+L2IkJzI/fmKOdFuVnz70tKARvwtKvJ9BSFAxkYzFE
         ID5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YYwSlp0zXIkMxZ/LebXv8YsavC3P7pjlzZ5pqAvztBo=;
        fh=nwczwluEMBZjD5FD4GPD7Ct1ty4ZIBfyFRXoUkXiHCo=;
        b=lCYGUSD0B5EL8QY7GkbC27qJ6BilsEwpiYaj7vSfy0p16EcRGEO6qhT/8RTjN9uQJO
         uSOUce4xUOqtttXSyv1fkcA3OH2p3/LyQo7vfghDJEUs0gLdOZY6XZKDFn/IL/eUGL6i
         BAJv6wFkLpTWTXI9UXGiMvgmg0LlTpqMmWsUnz5XoodacsRTcRQ/PfgZ5uMYTRTXYqic
         HOSQhEQXBAkiBHexXNaEWNJQMW9LRosq2qOZx5hk0aF/fuWo0KJChAIEtUJz48Dx+wFo
         CoN6yzwcVZR2LIkh+YvdYVaQ6OnSwxZlC6aZZ/KSB4A5xVqUHz2Qd5dAQps51uSfu9Ay
         wKtA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795930292; x=1796535092; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYwSlp0zXIkMxZ/LebXv8YsavC3P7pjlzZ5pqAvztBo=;
        b=YbEiR6696zJBwNkNWpZ6PD9T8btxrRYRtnk3ne/vPzJgonSnRmdhTuvXEjhy2Dp8GC
         eHxZeE3pI8TdL/Ins3rc/7RNQrkM2Kw4OMmaGSIHdgceU2bDFc8/6MJmjx4NVEWFic8p
         cX8i0E69sIY3qwTlrLUg0UtCvfyCqi8XVp+PzEtM/IonB7hu7ipyWJ6k34fVP7cU5i5R
         xbFMpowUXYvWOvszc4ijaQ1yRs+K1NIWRzoTqJtsKAHK3HpqzM5ATO5bfGPKYX85jyPR
         4Pvn6+MC45oXSbXfD86PkABCVJrm0w43t30gAWC6clbSW0eex4V2o72wAaekHDlQZJ5B
         3iHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930292; x=1796535092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYwSlp0zXIkMxZ/LebXv8YsavC3P7pjlzZ5pqAvztBo=;
        b=V8te0J8JFLXyAnc6QLZTyVVGMAV0IuBA/EIM781eWeqeXICVltHSYM3kHnOyQNP/A4
         2YJsNtFiijqlgBGZ4QQzcvw5gxDk4AaEt3ms0X+wUn3uBZHHm6mHdJLRcDyKaN3ONqEu
         D1fu4dT8oiRMMJ9iwCXmet4v4m8BmPxWFHfI5AUKe7NIYx3E1hwbSVmng1R/9FhA+Sof
         HQ574C9M0nSYx0pZc86vnB/Af56EB4rZWClsw0S5Ns4cbalOm8ctOeo2cEYA6zJQj1wi
         ZLadFQffPZxyfgiqu/YcgN2/gaHYroJigMUcyuBpJqoOxWdPSijvdJNodvPXVbfUzIPY
         GU6w==
X-Forwarded-Encrypted: i=1; AL+hErG2tWnsCumwMZVa9IfCqM7tbgMnzHtvsffANUQnHfNT5gChqY4ikYWQOO7pfNaHfoV9hwVE6A==@lists.linux.dev
X-Gm-Message-State: APuU4Z9eut6hPxEHX+izBcnRe6kFZsDSxa2oNe9Ieey8yy7ouXRbKAlH
	LkZwUby0or4oN8qdaEejKjC9QjBezf1AIM+Czyae+0FFpef5rk8JnjnYXU5c1h8gZcZ+sAXjo7B
	h5xZFQQcD3oVfFECwrkn1NQuotxbJgXV2M8t6uFygV586
X-Gm-Gg: AZFdTZdpsXPXhZcovlfRMYg7Eaf0kwjgzYv6UOq34/z6k9+hKx9eIseyQaZo836xf35
	MKvijvAOmDOGUM4YyXZu2oVKEVVAYqiqbpEST8hnmtV+S1++du4bGgQfH8uyzXVOi/NzgR9KH4e
	3i42O9Ij2QRCD+8Srpl1lCDaliPDmvqUH5rvPlSHZZWAW4AxrEMVnj2+y8CTL8DbdvEy3MwMooZ
	o9AsusUaqZatVvSjwhwDJN9oldEifYSjr+dtTGDpYOTQLY2B0kbFUKcD2MCtf3bw/N7YJ2ESCas
	YHmIoczHTOMN98MbkxHyBMU1q9neHgSi5bDHWCpHu7xjWRxZOFP8vso63NFjH1K1KVSzF45iyaK
	mgnv405Vcmn2/9kd+AbZI7pIdJNcdexqCeBeJl9K0JjjBVB1VS2nQzKev1loWaFXha7HtYuF9A+
	qkR0JraYWSnz0s06CEYLYNmlcdOr6d8Q==
X-Received: by 2002:a05:6808:4fdf:b0:571:b166:3d77 with SMTP id
 5614622812f47-57a0af33b0amr35935787b6e.27.1795930292217; Sat, 28 Nov 2026
 21:31:32 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261128230153.590355-1-sj@kernel.org> <20261128230153.590355-2-sj@kernel.org>
In-Reply-To: <20261128230153.590355-2-sj@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 29 Nov 2026 16:31:20 +1100
X-Gm-Features: Aa3M54rdhfeMrgE0-C-xHqNbr8cz6ObI45TbwUZe1KWQBxVoRqTk0ZRV0jvO-_U
Message-ID: <CANOyQmGWWOd_BwEW+9wuBxwQu9DZGY5mcYazWjSraLw87Act0w@mail.gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/damon/Kconfig: update for features other than
 access monitoring
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi SJ,

On Sun, Nov 29, 2026 at 10:02=E2=80=AFAM SJ Park <sj@kernel.org> wrote:
>
> DAMON was initially introduced as a data access monitoring tool.  It has
> been extended for access-aware system operations with DAMOS.  Recently
> it has further extended for general data attributes monitoring and
> attributes aware operations.  The Kconfig documentation is still
> introducing DAMON as a data access monitoring framework.  Update the
> documentation.

LGTM, so

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
