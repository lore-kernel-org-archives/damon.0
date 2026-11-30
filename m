Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060473;
	b=fwn8q+mIyCsg5PPbyuLr1efiN/FH+7XXS9n++FhfTTyk704KfedP1Tyhz9fMcZLHeYHT
	 55FqYBfTTrmiQrGk//zwfDEL8SxJo/+yFL62Tp1Jaa9JXV6B4jMkOMPYoumSkXTjzohHL
	 EgBGd9qMI6QOrXpEVYNZ5vdsWdh+ksg+30Gmou+08/56mtkXAX6AYZovEfdzsHsOMOdxs
	 +mRPAZ9x0DqyeqrZGp7qWxYnMXii8fI40g/0TUxNtfxLFGWkJUgruzuvX0cUlbUqa5C8T
	 bkbJh/2kq2SZmycLCFBQlTSGY2v3XFalO0uWdNo2GZbYV+lpmpBme4AFOT/dcafDd2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
	b=KOtWYH91fKhp72ilsxLKlSOwnwLCDdQlZq3WKctWtNJP/ib1iFu1axhPkmyl/IyFYhfZ
	 hNJycPAb4dzqReDe/EVHBOj40ma/KgRf4IRNUAa1/v0ufNkzW9HNKoHrkrTlT9PQj4XJq
	 ksxNF5+2Tz0djJvQQ/izDXrhATMXEcho6WcKGrSWTgv8b/qxMd0YctBSKV7fObEPhF1Ga
	 it3fIFq34fTNvOTqxKSXupVNNkSaodGEZQyKCsrDqaSfDFstPhfSEF1tdwZRsyJW2IxOD
	 d6Vz/wX/7o5nbz0tzGLPwxM0JT0NSYutMfivmvB7sNeyaZzZSuMRA51psOv0M7MwYTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ltx7VWAz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37488606A325
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 17:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37488606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ltx7VWAz
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57391a89682so3130514b6e.0
        for <damon@lists.linux.dev>; Mon, 30 Nov 2026 09:41:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796060472; cv=none;
        d=google.com; s=arc-20260327;
        b=NBVZ1aOKB4R9tM0r+IPp5V+TOZ0vg5owcBXPtUJhC6E6gbJPsgCWwhEZqIlcYc1ljk
         DammIGudZEOjPg50Xw1ySZ7XbBaDoIYFRtRaIEjoT9Za2OfReKJ7AC2iRyesnxXVEZ6K
         VDrhov31bm277oEBCahp7O4OnC4sIPTfbAkvl+pHlxgx8EWG0CGhCUuDe1Q/P8IHeVOn
         s6D2LqJjntU1yJDk3AOOo9csOV71xHSPKBWkrrYucUug+hj0TUgEDJ7jwi4Mx/QX465I
         tOMgUnCDyrR9mMG3m2LM4xqZxbvRZ259N0XW0YaTIINhXTd7wBhZwyRxltJw0cqfUSyS
         lxJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
        fh=tuSlr5PW2Z0A9Wx2HUy5Cp0ZksGuY8cWc4wJqeSP/6I=;
        b=XYkKRg/wi+rE1cwaA04PmR329kvQedWFJmjMgYCU2v8PTVtrwvPPG2GBXoQtrxaDSH
         HufyYLEMP61YRfdSZXUt5Iqv2nmkkBNfVAgFKBA2VaAuaBsTb5x9gfHlgJI+3voVbDl3
         vqKyJuK+TW8tcbOLLKzJzIfclTFBoyS3DOXp+LEaEwkfUNhRUcqQP2OSQrra169AR+3d
         1C918zDBECD44HwxFo3ywP8hZqm25SYP5poKQ99OuBuW0Vi3Rr/WRnWH7auS7RBUNOM7
         tlB84refPpFx/vTCAYzKq8oodgNVXAoRYnYb++QN8803gynBAulZjbEW5uAHg6TNHpr7
         mwlg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060472; x=1796665272; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
        b=Ltx7VWAz7U95cY3nLMNbjVesv4HnWOvncb/Soqs82+qKgSSI+iMdfFDrSio3BqAVhv
         6uPX9DaOXbAjP+XKvWLC6VmRKTryQiG7pTtQh2mbmyOkGeZbOERtnfxVzolpYEJufAOy
         iF5wWYRIpRb4iMuEvxO/CSYn89BuJkIkLjirgUrrCIxW/TphyjLp0LyMAUVOIrAcfk02
         uAGNoLvbuXX9UXte0TKFDXFljEoZ6qXDy3MUo7jWdyY1gd0cI1OYHZX7UaQu+ojB8jnJ
         /f7X/XL7SIdFiVIeBml8ZQ+XL2RdYXO7D7Z71nbyJTuKxe2ahSDSFcDA0wPJCWeL6okl
         +j1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060472; x=1796665272;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
        b=yqAwWLQdxCXL/BGmeJHKDe74n92+gVRS5uL8IDv5wNZSGwYsAdhC+q2owWUt4phqTV
         JGcnBBUKzCd202QZmUCuiWpAmpy7JwDevpAZHGQeVp5uQyRn0cvzw3uXZ9o8dH+sLhAr
         tUOF8RXxK9ro0Gqc3WQUgA//srZqH2im4ZWFyNqtq1rZ5krpoidIisnJh3qox5nWpSSC
         JpfwtYORH3mIpFGUbQ0NEbRastOTmShRES6Uq+UBHDqwz3C7RjcOv6+0kBTw6SVlruu/
         XJ/UOzMaO172pL24KFANfWynnmS8IjS4n8/U4ZcTGig2xBxXfkzfPTiKlInxFGFV7nnd
         GDjg==
X-Forwarded-Encrypted: i=1; AL+hErFwJZ6lSUxGiviBd47Y02/Iy3VYJM4YZRLUpEu2TfJb7oX6FK+arDqHBGtWQi+ImmoCX74BzQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8K3mYU7P87keCIViHo4N5jOyb2tQBaa6AcKZL/JIM+k0e5XOzW
	dYHb6rUgcUKbrq9dO+NTrJCASyvopHPH5EF9OyQRoO9YtSUc67l16uiYk6//+yUPKKtWZDy0Sdo
	CvD2rn6IXvxTH3G6b4IsifiZ1qiW5NoU=
X-Gm-Gg: AZFdTZcPwUAynZnTKD/aRPRzkDeV80pqmO5r3eDFA9ot0+e6ED+hJoGEWtsctQny3tG
	qqCGJu73i48oMRmABDr0V1WV4HGe/jdf5YFbxHBi4Ewt/Ae4KxRTnEDvq0Ffl15ccAaNQy0oRyy
	otarzQWl+TXx6YUtAVqaaCsdL51gcradPMBjTDiAKgbhTlA6kji2cFHa1/Ix1rcStMOz8pPp1Bs
	p5p3bLedIrHmpeYVN2dZby5Cdq2l4+EyHyau2yzYLgPRp6rNaVa4JOLOq9S6ZqTBbnddhC8Gz7C
	nBRYYI7KRP6jVWXeLkFzA4LA1J8FyVcqTqV0Zt12BqyDRWLTGRbxCrPFerqDVD7svCoaooCdobm
	c37T7wltjuU8sa0emZ0kuujH7oD9tHOdh/TG8RBJWIl0cON5GFPBlLaESHdBVWszOIUE8W7iuiF
	JKtU7fxqt03hTjr6x6qNcE3SWo2W9EGA==
X-Received: by 2002:a05:6808:250d:b0:572:f24f:c443 with SMTP id
 5614622812f47-57a056c81d6mr33652997b6e.8.1796060471992; Mon, 30 Nov 2026
 09:41:11 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130-damon-preserve-region-age-v1-1-8701093ad356@gmail.com> <20261130155346.90801-1-sj@kernel.org>
In-Reply-To: <20261130155346.90801-1-sj@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 1 Dec 2026 04:41:01 +1100
X-Gm-Features: Aa3M54rY3N_klmZwHdTeU7BE6rW59gqu2t1od9y2bXUlC6In0QGvBU24v0VeWcE
Message-ID: <CANOyQmFV+1XDcQhkXuSynXbmqUcnrBNvtRxheVLA_g=nXwUU+g@mail.gmail.com>
Subject: Re: [PATCH RFC] mm/damon/core: preserve region age differences during merging
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi SJ,
Thanks for your reply

On Tue, Dec 1, 2026 at 2:53 AM SJ Park <sj@kernel.org> wrote:
>
> On Mon, 30 Nov 2026 23:25:42 +1100 Aveline Noir <jm5905938@gmail.com> wrote:
>
> > DAMOS can split a region to fit the remaining quota and reset the age of
> > the part it acts on. If the two parts still have similar access
> > frequencies, a merge can bring the size-weighted age below the scheme's
> > minimum age and delay work on the untouched part.
>
> But it will eventually be processed.  In real time workload that runs for
> long time, I don't feel like this could be a real problem.
> >
> > On the first merge pass, keep adjacent regions separate if either has no
> > accesses and their ages differ by more than both ten aggregation
> > intervals and the younger region's age.
>
> To me, this feels like an arbitrary heuristic that made without clear
> reasoning.  I'm concerned about the complexity.

Hmm. I think you're right.

> > I'm not sure how this change would behave in production. I ran an
> > eight-range SQLite workload for 900 seconds per run with PADDR, a
> > 120-second minimum age, and THP=never.
>
> Do you mean you ran DAMOS_PAGEOUT?

Yep

> With only given information, I understand this patch can make DAMOS more
> aggressive.  Correct me if I'm wrong.  This result concerns me, since users
> might show more memory saving but also performance regression.
>
> >
> > So I then tried lower limits.
>
> What is the lower limits?  Lower minimum age?
It's the maximum number of regions.  The minimum age stayed at 120 seconds.
> I'm not sure from where "300" regions came out.

I tried a few limits in this particular setup, and 300 seemed to strike
a good balance here.

> I'm not clearly understanding what this means.  I understand you are saying
> the impact of this patch can be tuned, though.  I don't feel like it is a
> good justification for the complexity of this patch.
>
...
>
> To me, unfortunately, this looks like adding too much complecity for unclear
> benefit.

Thanks for your advice SJ :)
Your opinions are helpful. Looks like blocking merges based on age isn't a
good approach after all, and tuning doesn't seem to help much either...
Maybe I'll try something else then.

Thanks~
Aveline
