Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045061;
	b=mmNKuD3MkSDdSwIXn0UeMF1KDKKyakO/ZOeoIStbP75+dthfJ8dfkJSeUtoOFPXsG4dW
	 d81kh17qhdqp9BE3jMF4r16LbLjmmyhQHSanZU8KP1eeE1lq5YDm9/zoBlkqCjSb0wrGv
	 s0+HsSEJEAHCKcle+n6XYcUP5DCBmZQpP333G7NPBh0CVavpfaxV8itdUY/cgse3vC0WN
	 28wwUtMIkKyJFwv14SjcNH9UlGxeRAugI1qVPK3uFKwmp+n01htkVyf+K1Knx/ynGiaQz
	 +WvNifCkO0lrKzRIWxVqKrSWhpc/S2P9xyxfoH0KuMHw5gJljLoa1V2b8q4iec85v9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dVLv3WLnSmiGh1o9KTM5PLH4Q/1u6/uHPem0PcOiD0Y=;
	b=Hauz81YVTduHwB/OaZBSA7i1/GzQIgTh2zpRSbN7LYCQy60PJlHtQl2xkjY5wA5VB8Al
	 Zl/KTmMSxbEFwKWLUuf5A+lNnLqbOBvlxQmKzQ/BRNIWlEK+JFJWLLDjkMTpeJNkgV+iV
	 z2WaMbUpwN2mxl+kP/ZS2ue9Px9NiYrDWgIz9PlVfBAbhfOltKd2yhcnJyNdKa1Ay6Whd
	 86HNul9bDEuOepZFq83dxjsoFrNJVYuxhwPpajA8C1Q6YSd9xYc0YuC9mza2j9CwsvgaY
	 HbqyQowaavsyj379HHn0r8ftXKkY+p0Cod25xpY7ZeWeYJungkbIf6PiA8thH/qGbeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9Xl9A0H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA0F606A325
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 13:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA0F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9Xl9A0H
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57cc80785e0so2673763b6e.1
        for <damon@lists.linux.dev>; Mon, 30 Nov 2026 05:24:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045060; cv=none;
        d=google.com; s=arc-20260327;
        b=RTh/lG2Z+9mT0gH5F+dVmtAJd0ijiQ2TLe5VoWIgUcf6vuTCBAE7fz+Nc9039ZDiuZ
         u40oetJGG5xyttaLjo4rHXNCmXtalRtebUcmw6Pm9vtnub5z+/AzY+jgY/+OXlVYLivV
         hKvahsRVnkwV/yorDOza97Ol4zj+oiW5Ds7Qy8BO7Ql2XzWB6poaxcq9BaLOnmvN6ry3
         rbJ9G62lrP/57vduzhEtn1AYnTe/YHFZ+bUhSWKBdiR+PRZLvQFtf2j4DjI1pZ4ugdpr
         RsMiwhxUY6entfLSaqq9Fb33c8mBKIckjnnocvCm2MUwH1yTvAB4ftXqo9Y7IfRL6QEG
         uJEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=dVLv3WLnSmiGh1o9KTM5PLH4Q/1u6/uHPem0PcOiD0Y=;
        fh=VGgHcxSuvu5fGNbkBT12mmsb5jNQBfLWJ+NYQrGOS7Y=;
        b=JMtmu92GBDNMFi0Z1e1uEFvdQ3jNU/Xa2kqLDhAeh1K1VD2E4ZaJsC7mYnsjADoyi0
         AyX208o3EboE3SgRHYDBx8oydw9K49hhWWbhBgohQj9YpzBosOAauiC6J778no4mmb2a
         5tmwOPGryvF/zjgF913WlaJO2ai+Ley3s2lywSaMlgRhxpeItb3DKgX4f7he62Jt8KYP
         hnSB4UcIJRd8ZbPI0C5GMHBRnwVJbJrQo4ngWe9ngeB9FnnVMlG/VktoKk0O1JqqwUre
         ghc0do8eAaLfRpdYa0O0HpFIdaFWMqaCziAjDNYh32DjTBYnR9NaXAAoM9Ie1ye4jvuE
         ZgCw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045060; x=1796649860; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dVLv3WLnSmiGh1o9KTM5PLH4Q/1u6/uHPem0PcOiD0Y=;
        b=K9Xl9A0H7oQQ/Ttlnfkhkanti7oRA5j0M8A1og8mdnfUIrjEi5hex6Mbi4utCmGC68
         6+VORfI/083GBG0wAZ3Hw7X9ziA3XUS9Y0sQC6E6dkrinTB4pkF4l22EmTDcpOeMB32L
         GgBfSO6W2rlYE+RssN+HIeE5adUSAKQZYDRak5Q54RPVek6gMd+pxme0q85hCUfW4WS2
         AT6vjl58rmO0XcZe+Nd13AsEgX+7UP9KLbz/4DGBCaDYeVh7WFh9lU3guwkgl4lW7yud
         3IRBc90t5UPfrMFMwIKYj5dBGf0oDT4F2/JFrIl/Ix5OiK0gMsHhOlleVS4MxwpYEhQ4
         dszQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045060; x=1796649860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dVLv3WLnSmiGh1o9KTM5PLH4Q/1u6/uHPem0PcOiD0Y=;
        b=l/SKeBbVZxz5Gznayviz8qL9tiatBHaeONU9ZSsL6ySx1KnNbBhEgsBKLYqc8lgZCw
         w/5N8DHlukbkgYnlxRHOJmzrbQVlG08gXbSQLCdILtWdsCFgZN/hpTWHibNiEZev7deE
         OE60H0BmvRRso4bGCjLxH12eVeGCI9s0p44hMcCiBUNnBTNfEpZoWjz09TT36I1VVMh0
         K9ydC80Ru8oKH1q6OJcSfEOAXWCWRVJVBfFbIK/7ThpAVHKm2jFZHVaFheR05rBbF0id
         Ij6Hsz0YgwuggEzM4UZ1roPc/wSwQ9ZGbl3tCe5CRmQ+i+iFsJFHB6AoY4ClwUEJ9rl5
         /0og==
X-Gm-Message-State: APuU4Z+245CDgRJe21Bm+EVxf6thBi15YO87KFalj3ukHwIEcHk3/8Oy
	jrUVvrDDM7brmZ0mYTHVg7UfMxTz4Y4o2AGnrACxV/rSFbX25T+xUo/+od+E644vkcGNI1CkNWI
	E4nboyxuGwLqNqNEP05zwCGv/1mJjp20=
X-Gm-Gg: AZFdTZcOKCJrEADd0RqUlMuTJkpU3Ou0IMM05xIZn+PhQLBy+c5mFxM7YaSnTDj/f3k
	dFyXQMkuci7IlHJ275MBU9ByZjtwPWorABmnNoGKGJRCjOWvMxtg6k9ErVHR7N7OK5wlF64Dlm2
	lJ5VdJPbdfmIwGOZVFo67qF5ppJP6jbuOhludcGHt0rTxkyqej7xC/rPTZEvEKPRuzVDmR2UnP1
	o9nxgNUXyRIMf1HpinOhN7VyzrIt58MqE5kZ0ua6Ac1qU9Z3ygaQiKhuLNTp0jssLhMIS/fdLx8
	YSmIzNltp0VkykLW7eJ3Oe8+aOmgZIW6jgfLepRCeRaKzrHZX7Kvrd7boAr41UCmTD/HFDHHQV/
	h2vZiSG5Qq/6Db9LDDVIWDoifzmf186ni71Y02IYwyRQmzWwy5hqcPkwKSu2KZMQSMUQ5lD78tv
	dlCQZkrErMNe5HE1OkwPEblftT1q4=
X-Received: by 2002:a05:6808:1985:b0:576:68e:26f8 with SMTP id
 5614622812f47-57a06c1b11dmr35520778b6e.8.1796045060489; Mon, 30 Nov 2026
 05:24:20 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 08:24:19 -0500
In-Reply-To: <sashiko-outbox-241159@kernel.org>
References: <20261130-damon-preserve-region-age-v1-1-8701093ad356@gmail.com> <sashiko-outbox-241159@kernel.org>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 30 Nov 2026 08:24:19 -0500
X-Gm-Features: Aa3M54p_XtwkgLws9kGiOllUKp-SU8kw1iDUSt8_aPzcNHiky6gZsUSHwtR4V2M
Message-ID: <CANOyQmE=9sksbrGi+Mtv-f0yS=Wm-nuYt2XqYXvf=EFhvDrsUg@mail.gmail.com>
Subject: Re: [PATCH RFC] mm/damon/core: preserve region age differences during merging
To: sashiko-reviews@lists.linux.dev, sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 01:08:37PM +0000, sashiko-bot@kernel.org wrote:
> Should this check score and damon_merge_score(prev, false, ctx,
> use_probe_hits) instead of r->nr_accesses and prev->nr_accesses?

Makes sense. I'll address this in the next revision.

Thanks,
Aveline

On Mon, 30 Nov 2026 13:08:37 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/damon/core: raw nr_accesses check in
> damon_merge_regions_of()
> --
>
> commit 31ad98d8e8cfd0d1ff1566fceab291b4a0aa0418
> Author: Aveline Noir <jm5905938@gmail.com>
>
> mm/damon/core: preserve region age differences during merging
>
> This commit skips merging adjacent regions on the first merge pass in
> damon_merge_regions_of() if either region has no accesses and their age
> difference exceeds both 10 aggregation intervals and the younger region's
> age.
>
> > diff --git a/mm/damon/core.c b/mm/damon/core.c
> > index b791a2621bd62..70545b3e16ff3 100644
> > --- a/mm/damon/core.c
> > +++ b/mm/damon/core.c
> > @@ -3745,6 +3745,11 @@ static void damon_merge_regions_of(struct damon_=
target *t, unsigned int thres,
> > goto set_prev_continue;
> > if (damon_sz_region(prev) + damon_sz_region(r) > sz_limit)
> > goto set_prev_continue;
> > + /* Preserve age differences for DAMOS on the first pass. */
> > + if (count_age && (!r->nr_accesses || !prev->nr_accesses) &&
> > + abs_diff(prev->age, r->age) >
> > + max(10U, min(prev->age, r->age)))
> > + goto set_prev_continue;
>
> [Severity: Medium]
> Should this check score and damon_merge_score(prev, false, ctx,
> use_probe_hits) instead of r->nr_accesses and prev->nr_accesses?
>
> When damon_has_probe_weights(ctx) is true, kdamond_fn() skips
> ctx->ops.check_accesses(ctx) and leaves nr_accesses at 0 for all regions.
> As a result, (!r->nr_accesses || !prev->nr_accesses) is always true when
> probe weights are configured, preventing adjacent actively accessed
> regions with non-zero probe-hit scores from merging whenever their ages
> differ.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-damon-pr=
eserve-region-age-v1-1-8701093ad356@gmail.com?part=3D1
