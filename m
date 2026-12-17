Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500393;
	b=iRazOx5SIVmGic/f9JZ8zd4i0b7HSsAc6d7enq/9m7A3pUj68Hs2HzH0YHoQtcSaEW8P
	 awb7K12U7yhcMFYzKJtJb+yRUiv6fR2ohckqenUqpyqxMeVRw8uodBGbrEbgwSpWHmvF8
	 3/cWwnxDqwBHRQhM+rykRnBwbMBfv1XVtg7ylArxdKDLFEpW2P/KSNZpiKXEoQWrbRmmL
	 0pRFeZLLqf1iZ8fzhWyfLO16jRKh2KWa0dlYpvCPGJbvrsxYwMCye9hboFeXoAgEyGdG0
	 mIy6X3hnt1OwYuhvB/0e/DfMUEU7pTYNGpCMdGG87+ATcEHUVs+aLSSSNYq+x84rPDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
	b=EbAuN43mIRL+LmICjVf8BUOvZtdT0lyFKO/n2Xo2CvNhtjjrAhpSj/GdmC27NZQAgTj/
	 U6m5aFv7Gb9B9cIxuuemP9CYbrmtdhlPAYF3TGznlfzGEGxxTXMux5gpd6G5d8RWzFmNq
	 tGsaP2IrDNw02I9Uh6lWUqM0FCf0jwzxKDILOgbMdXf5gszBKSsuuAh/JW38eZHxYy7ri
	 7dKYPt0QxtNCMKYAIduGscM8gvzE4eKr7+c66IyMussIJIc+7QbVnPxPw/Z7LqwIWdUHv
	 3j34t3sDNlJIl760IcX9VApycGxuMKES7DzzstsAOXtwXNnPplvbDqGlLPEJuGry/dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rlk/Ihg3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231FE606A32D
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 09:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 231FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlk/Ihg3
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680a673bca6so85755d50.1
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 01:39:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500392; cv=none;
        d=google.com; s=arc-20260327;
        b=nkzVv1gB9yRV/v7np3mu88fPUlAKu8Lx/9mq1NkWzm8cW8JkrNGqx8xAYZ8OXIYh9l
         pVI/HVt6VAvDuOU4iOmnUpYsqSOlLGpPOEmi5jtBjs5aUHAM8SDOaSo8GVVaMgF7NgFy
         zq9S4FGI55HI8DJvfUMd3W3GjbIDHFrG/tjJqFMPanSfurczVcn2Psy3xLbS6UHtrgFG
         QB3BH2tatMfu7WaBlmQwG4TCn8A+EPI1mYqGgdz+f0Hgy28T/iHp7XfwjOB2jX8XIM3i
         QI0G3p2CQIDK0qgmJIDQYAlZRSJbUAChSk6cLK+JmIaFYwp7VjSWxRdGNgLxUG95ca1y
         pCYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
        fh=5TtlhI/f6Cv4KxDeFy809li6oRhe1h2DMERw9vg8lWU=;
        b=OHFvHgQVkuDd5lGr866f5oX4Yc1HY/RYOxUB8iXV1rKNe0WVaSsJ81EyiTOAC1XG8r
         J389YiGtY+b3rYTeNMkwDhLc6mam8nnRcgUV1ROjtivkfIo6wSfHrfMuFLpSb4F3ITdr
         RyE2+o1R1hKrSweYIWFI5p2xP6ZDcxb9NSy4ctsDRZM5DgwS+0GfJFlVvtXl/H83dy0i
         UN81SFKXzUi1OMEHWAVhgZl4dTQSzMEQRn7Z3lJImkvC1tFZkNiT0l9qLxraeDtQmGYF
         fnGiV9+6vYfFm4yt49n/4UVdhse5Arg9AG4TxYDmsSpYD3WGeBMXLyjm6ykB2skJJYo+
         Xa9g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500392; x=1798105192; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
        b=rlk/Ihg30hvmDxkiFjGfMXzn82GRfSmGbj3HUqx40xFgCIsE2MEo9XhZhl9WMY0GFy
         2thMj0GCOUuy9pZcX/Dug8Uk5XFoxcNyu9kN3CnYQTzc08jsHVXhSvYwQ8efkflZXO9t
         eD4T2IxKVZPdsd9YziS3GMF7CZEmpzkiKlAKY7s4+r5cWHTG8dYMPj3DcyldXs9okJKa
         3+2+BR5FnjGOIucfjYANN/YqlzMrANfNLqZmJ1foGsyaIS/h+1MqkWhPmumLoebErvcg
         NwlXYE6ZamhtCQrNwUhX/He92zQWH9xMJyTtS5FjKxvHXphaTKy2JfsYSPsfb0nnkqDd
         06gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500392; x=1798105192;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
        b=kTK8aw/IQxYWlurvAUN9BxdvqoI0bL2g6GxxgbEI3p0glewSImbN7BOziGIbwLXxb1
         uk6ZmuYBPSuQSe3ahzbB/wWIgkvitR/pSybze1STSrgR7wc21ADW0pRGcGNPV3cx7WXp
         +CUo/H4VZPbY7DZiM34fjXMf3cicH68pxdTtEQrFhgkZAoLBkkEZPBuxaZhtO3W7l15b
         Q/LqEQf7nfjYaH5wylpbp7mgjDRExiaTg4vVsSOnC6rRrxLtmalzytdLy8+qFOfXal3J
         2fkK9+qdSQ4eCnCni+Fb9VxO3TYslAjMIPfPAP/yRSVyLTJY1iDMZ/j8hETsyX6JZ7uv
         KNLg==
X-Forwarded-Encrypted: i=1; AL+hErGIXIpHzswiUwET70wpfITQjEPqhl0aAJkCwuGc35nTfCGZXzL6asWbTVFW6wX94HGycJNN9A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCJukoMY8HrSOgQCb556KorP/zKH0PeDcB1qTBv2zqJVQ8WAZm
	BoKkQqXloHGorQdzE9vyBcisnMymm6KG81I64BnM0wY4+Ts1hBn9sKr+phBAE7O3D8lrW79MDSF
	L9KdvdygN0b6TjHP68myb80Fw5S6K8SY=
X-Gm-Gg: AZFdTZfqIl+WTTqI9Lumae1E/vbl513SonJhpD+WB/mEIUx4bTIYhYtmk3y9GtYUznh
	VTGIOwQRwPdREIPFZv4JSxhTu7d1jTM2dmlIK2Jzs2kdfplHF6QYFatbETSA2smrp9W0Jsq1XQ4
	Xx+TBPV8CrPeB55ZEtOkpCsLgPeczsXjC/3nrIO6kRMdZ9gmjr44bJxDbkezYb32z+sySwCK3w8
	XIWRJHPl2hI2lYGg7/u695yxm843VQjhT03P9fZciDAJk+z8tEkyMV18WVsBjGSV2bwjIHQfoWQ
	HY3zi9+ZzQSIzOyqKntqHiXHBuFAJob07ZZeo4ku2U5BHlUxhZbZRPEx1ucMEVjdTYTXeFeHc76
	a7kVrZHukrfs5+LJCgr97IOG/Pq/Vy2nFokAtStjDSF5U5NiQ/LBfpqz1fXo15D7qrFNekcU0Oh
	T5gg==
X-Received: by 2002:a05:690e:190d:b0:67e:47eb:8f80 with SMTP id
 956f58d0204a3-680bd624abemr831855d50.5.1797500391901; Thu, 17 Dec 2026
 01:39:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 01:39:50 -0800
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: cecwxf@gmail.com
In-Reply-To: <CANOyQmG80mc7dde8xLatT0K-NQgjAGQE3hExojwHan7O1Lvxew@mail.gmail.com>
References: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
 <CANOyQmG80mc7dde8xLatT0K-NQgjAGQE3hExojwHan7O1Lvxew@mail.gmail.com>
Date: Thu, 17 Dec 2026 01:39:50 -0800
X-Gm-Features: Aa3M54qJsGNEs7PTnl30w3yG65BDvKt6Zh4hR_5335Q36ua2r0poe2ItE4IDFT4
Message-ID: <CALp19veX7GG0mgHnGQfK6La32zxf9qQo_JwL2xkoN6h3a-a-Cw@mail.gmail.com>
Subject: Re: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
To: jm5905938@gmail.com
Cc: sj@kernel.org, shuah@kernel.org, akpm@linux-foundation.org, 
	damon@lists.linux.dev, linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aveline,

Thanks for the reminder. I'll make sure to leave more time
for review before posting future revisions.

Thanks,
saiph.wang

On Thu, 17 Dec 2026 16:58:12 +1100, Aveline Noir <jm5905938@gmail.com> wrot=
e:
> Hi saiph,
>
> On Thu, Dec 17, 2026 at 4:51=E2=80=AFPM <cecwxf@gmail.com> wrote:
>
> > Changes since v1:
> > - Warn about remaining scores instead of failing the test, as
> >   suggested by SJ Park. Drop the workload exit status check and
> >   the Fixes tag.
> > - v1: https://lore.kernel.org/r/CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0x=
iuJ6z-V0uUXA@mail.gmail.com/
>
> As has previously suggested, maybe we can leave more time for others
> (say, one day) to review
> and comment before posting a new version, unless there is a particular
> reason to expedite it :)
>
> Thanks,
> Aveline
