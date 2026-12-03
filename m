Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264692;
	b=h1PLzQf5HuHtbpy/WzHPZmKMoeD2wNg909aYru6zUx1WaItikIEYO+KzHiNqhWDX8DsL
	 6TXQNfZm8yTUb4/sAfwZcXIwKHTi81Sny+g9zhVk/CSB8HfN/95/15gGerXssKTaZ79fo
	 8CBnKFvYs4xbJCZRAmg8f9DLOyxVgkJyG6BpD/fLisuU2M4OqVUyTJdBCqU+4uJwso8as
	 qMgbWgThai9Bs8CVbX4Y7ZSqOOZNem/z5W58K6dGNAEX8CFdKcJ3a2LBLoqckFTPoIhy0
	 Ia3cqM6PunvHiGsYgkkHPWzPYN3tlc9ZbwpKDm+yXlYbY6yp0rkulLM31SU7H7ReHPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D6613l29/9gmkyQPI+Ime3U9r1Tvd/sKm6IFECehaGw=;
	b=yxpj7ehGTRnf/hzOimsdC+qEXiboRTU33lyhldm3uI0l13DnApdwJgPilrUOSJF7ZGfb
	 GDpxK7Fpjg906UtOVkE3t2Gag+d7s1lAF2qjQtZxo4er+0oealo4gi+enWxwx7cQQu2NV
	 48FnD9/dv8e9JJBgBSlrZ+6hMdyjNMvVSnX1hFOF0tmko6p6b3c3NoaA/pho80pI4CGNp
	 bCtUJMFSvCKHV7Lpt7CyCjL07jXo68fs9xXGvBYJvav24FMuE29ZS7mzI3meM3CdjqZVa
	 lGXSL4kV17TASjzG5BdP8n9MCseqA/K5sb9PL3YirlLXryeYNiEH9Xurj+KzeI2POTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyc4OzyL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6FB606A32C
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 02:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6FB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyc4OzyL
Received: by mail-oo2-f7.google.com with SMTP id 46e09a7af769-861b66a5ac3so1885018a34.0
        for <damon@lists.linux.dev>; Wed, 02 Dec 2026 18:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264691; cv=none;
        d=google.com; s=arc-20260327;
        b=L4TBG9ICA3iR1jjqwnKgLj21lYkDSWpaISxF4vPQngs5cDw1rYSEt+6ugmpIV2iiPH
         iM3U+u2hOsU+WVejmJqIBEb+8RsuvfL/V6BSn7J7xhxiAivMnsMGTgfhICgvk6qfkyh6
         q8aVyDXLbt7nkslIZVB1BfNW6PsJaCiIJDLddPctCFuhSpIP8z5sgT8JzYr0/xFySJNp
         8Q1uVK/gk4doMDPBLzRMCv9YJhBJHqgiWvkhoCO06VzpITzV3bwxDLVHTpV6aNizV0RT
         z3IROn/HJJlbxYNsvLr9lEJ9Q10nwq4Tkdv11KeNK//wj+krt8LIib+FgVwXnWC1TA6f
         Uj2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D6613l29/9gmkyQPI+Ime3U9r1Tvd/sKm6IFECehaGw=;
        fh=IO6bjHgrICoV2J/OhTBk3KfAq7LjYCyOCvMC+1ML5KE=;
        b=ok+2zj2Rmb1EQsmQwsUpDrjfJ9yW/pRhiXYKDTV2bXR9Xb0WEbBa8SacDBNHmghf7e
         veYsKPwRJeflqC0MnJk8Spf4jOybuxi6Po6gAgoOczcu9/L/DCqDfWNq3itvyjfAw/6K
         gLmI4NimBuwtj8dbKgwV7q3rNx3x+59Qd4GiZLJAOsgkCunW3SS8FQ6hPs0CG3AAzOow
         mo9DrQJBJfDSOkq5lBB42DlzvbcdvlI7qsJcUZ2Dt2prmitUWesCW86fCPz+lzvpuH2D
         iZYe2bbjR4NqB2avwf1wO4YzGFCHZD6FO5KtdDOK4t1e8z78jneRBgQjc1Xa2vLJKOLL
         3tYA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796264691; x=1796869491; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D6613l29/9gmkyQPI+Ime3U9r1Tvd/sKm6IFECehaGw=;
        b=dyc4OzyLKMoXGWubEmIqu1LZnCXQ3NSQbvCQGXlJK502O9aGLFRdg3rZep2F68ZSD2
         ws6Fs6l26TQYA1Yd/zk8sul0ygk7W3vva6lJ4LiOnmAgqGO5Svugf+kJUJqIz3PWFf3F
         gRgBfzagfMQGk9eGZRmmfw0k95lBO0YESkcgml6NIaY8uXXneSkHIw6gePDZWbtlq2GQ
         dr1qYByP1JX6+7EzDKS+EUXwoa5B6+pcvFa64Ih4F96Wz45LQ/qD2tr4AXtFo8/oRcvg
         +JkoJ5+i7i11jI1VugjSkMH/rvGgvd303R5WQf72h/WPV93s8PTT2XKn++GAaDS/SVMl
         QVRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264691; x=1796869491;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6613l29/9gmkyQPI+Ime3U9r1Tvd/sKm6IFECehaGw=;
        b=QYGT5QiouV0VstKiMppeaW99IwFUKMohSlT6JbOWhDTZnK7gLL2VuucLvlYEmucwf9
         ZzrjAf+SLKZkLZTebjzdk8WcyXkFIVqvVZ2NG1bZN6DEuSrRWhwqnz7NV9/3r4ziPt6H
         pVEL7g0aBf0DN/acOpXdlxQZuFuwfusJ2Oide+RVPQ0QOtHtq84fjXkFi+yZNx+pnV3o
         /GZdI7vU9hjCIpErEcvBE1saqYropsvr7xuYJvrovus0TIH3R2Iyi5fg94V4el1d6Cfj
         DQ4xWxkRlf/WRZQGo9F/4Tl0v/inShXyeG0SyU3chWNWrctAkncrNKYG90Fhzu8nakgl
         5lBw==
X-Forwarded-Encrypted: i=1; AL+hErEUjxy9IydbmQRFjzXuQy5Vb8p/iq4H4bArYfNHkDXrkQ1HdImH7Hmngi+qqJg2Z1ZmSGZ3aQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/JMtl7ucK/fBOqj4X4BBvkBRHwWI3r7HmcMiVM3p70vyGfrww/
	WCR0ODGKdHDy/6DckC9XwU8Gd+IiCFBIroOv58TKRaaiRdwz2OaDpDocZcnOw0RFdIN7z4hfdmJ
	SsGy6w/ZzH6OuhklAd6LhWh4uSBhbhVk=
X-Gm-Gg: AZFdTZfJGVW1vaVvwlWrRCjTPHDpXc6rWdqzabyuKl7jT5FiSHuGSU+nGO3+UuE/VuE
	KhFBsDSbqDX1yQoLKawSd0Ds5cDgx29p1sTxamniuyRmbYtU/3FloTZK0SpCqd02qqp+zH7GAbn
	I5EnIJbYzaaokL9lHTyKNWm6NbynqLXy4HL4RtbnEhdDicb7QKi6vDdTnbqIpLHbOYGicVfFR9z
	KA5cwGRaEW5jKuIjbQRUYSz+nUv5fYoOznjZp6gypTIEHs+ixjBHBdK4dPV+xYDwes4qAMf24CT
	ItvsnIXjb+TiV7owg+brmS0Bj/MvnDUYQZoY6FgwrR0iwGwSoJNO8mZPm1/056kwZcKpbx3yQvJ
	EhFike7en2I2dUZTBxZ/R9tBhx+B4UHFJ66yJnWrhizlam6dphA93iROywKyI8Zrq+WXwAJ2ulS
	e7nNzIUbI1zYEmsHIMNfAb179hDVo=
X-Received: by 2002:a05:6820:1344:b0:71a:e091:7368 with SMTP id
 006d021491bc7-71b3920f35fmr34611192eaf.3.1796264690504; Wed, 02 Dec 2026
 18:24:50 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179623279152.18.12629425945716322074.b4-reply@b4> <20261203013945.1143848-1-sj@kernel.org>
In-Reply-To: <20261203013945.1143848-1-sj@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 3 Dec 2026 13:24:39 +1100
X-Gm-Features: Aa3M54qXOIQJ2MWG5ONAnQvPRuoTPqPZD5F4MFmPdRnq4Wa-P4BD-pq3R87I8e4
Message-ID: <CANOyQmF_OGe=geeevstXV+YMauJ2ieZbkhjcW1JCT=F-B8LYgg@mail.gmail.com>
Subject: Re: [RFC PATCH v3 2/2] mm/damon/ops-common: use probe hits weighted
 sum in damon_hot_score()
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi SJ,

On Thu, Dec 3, 2026 at 12:39=E2=80=AFPM SJ Park <sj@kernel.org> wrote:

> You're right.  But it is hard to imagine if this will be a common and rea=
l
> problem.  Do you have specific use case that this can be a real problem?

Yeah, I don't think this will come up in normal use either. So it's up to y=
ou
whether to change it.

Thanks,
Aveline
