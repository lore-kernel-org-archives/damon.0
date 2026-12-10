Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796927263;
	b=MOxbRvzsEvWZyapW9VkMDdra57GlgQDGmz/1s4vNt0jP5LWOj/CTm4SM/YbsS4huunQI
	 d9F0SIckJ/r2h9WEit6K+TW3S/j1583oJRCQgtOmX5mTx/X2TUyCwZxyKFsGWu3bqq/DP
	 fkp+xJLrrBd4NelEUuop6O5xqsSZ8LPBLjQQlUXWpW0lUKIHVmMYR99R1HToKXppytpz3
	 5ArkuM7P1ckfnUck7eXUDzhtWzsNffsoqzQsHwtGlXna3x9I/tjL+WdkJd0gZdSXT40y8
	 gMBP2vj+fsF22VuVhgSAOVQ/VGMBP1w5bww8LSqwqqC6W5UPJWbcS82BvNa09WS3+VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
	b=sI8yTJX9zGD88mlVuSsBEL4gtvIVN7ewxw+8j8hhF099D0/yqdYAWeoYcD9OHzlYZnEa
	 EKbu5KCkJNBVkZ/pXOp1X07Mx1dSu2KyI1KbQDRjpsRDt0vPcti/8eO62z4yOw6WMBSl9
	 nQh/dZ3qhI8ChQhEWC8WPouswr0muYphm0ERSjfapcWFFVQRnUbqQm/6yZgwie3eXDqJx
	 5+XSGvlIvPqDu+7it+9wzJnb0r7K/0pIzDhEycLrqpXibs/5Sxn1gYagMDW7X8X5KjIVQ
	 uylsNASWMWVD+XezyW6MOGIBdNZO/mhgoacnUzVX/yo9u2hydobM7GpE2IAUFrPj3FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0j0leqBO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EAD606A31D
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 18:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0j0leqBO
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so1153547b3a.0
        for <damon@lists.linux.dev>; Thu, 10 Dec 2026 10:27:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796927262; cv=none;
        d=google.com; s=arc-20260327;
        b=ZE/rhuQmb7Fq6LfCv9g99P50ICfJY/bQ9BYlG8X/BcfcYkS6y5WbvDhVuRY/olnrIJ
         lDL43Wdssqkpd/R5vNhI+7iTFXgxrZ0P46jxyBi5VzzB0IXpCFEVPu24vjG6/3SRGuFG
         ZWe/FXCKzadAVBEptL1aBstXMTYKhhW8JvJWwjbaRzVWbo+JkWHO5Bn7iYZUWz/P0GfI
         qsVyK4WNXZTd8HOEYg6HpmFzwAVSk56TUbL0Tlizn7mW+tmCcxFO243i3blghmtgjkFE
         C028JMyiziGFMR3KrG7TpxZEPKqKqxLcSpcqTrhLCWoFye/zC7FLwH78337S5NhXUM6K
         njcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
        fh=1JEWlTW/y6vhd82V8bOvNHh/2Y1sAFs5+1hOkOa8mtw=;
        b=ielfH+4QVZ7EtsQLnwricJwQNGBfS1Wwg4mAhmKlIw4k9PDQwV13xtbJ5RfNdusG2H
         5kgah8TDKp3zaxMtiE72HEDGm43+qAe7bO6xgYg063ka71S27dMGLuTR8Qz/X1hFk6AC
         GIZ1SdS/nYgBYBOFKV2gbbJ/UxR3Wtybs9kgNwxkpFtMf3NEO3XZXJJKk4FFx8F//Kkz
         bxisiZF94HwyISOjKwShAXZHaDbfmygWtr+sQDvpf7rme6pQSTUbzSofoVO2rTS0fLXz
         AP55SdtRwBvkBqnqjhhS2R3RYy7WbDQGLSiLEN6gXpxw17Q/2le9f0AomLRwegGUTIoV
         hBZA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927262; x=1797532062; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
        b=0j0leqBOQ8WNpNwNcJ+KNUavBro9m1wXGmTqnYvr69uXTWBD3RyxTSLWFwz7rrKd5g
         O5XV5rb+dO3qJLkGzHlF/skyTA7MrNNCXEOgm7MV+TMylyuJaDKnSqbnA/rdmrydKGQq
         sJJo6NR+10efGaBnqmJYem3qwbngxBDDvFd6rrtYT821jpcwipURSmTSufo0phJRO/Zx
         OwVK68XeZy51IWxOalYAmnoZX1OoYVdtPytlTMvPNZN1iKtnXtMPKDOzDiKgjeuCRxSQ
         4luKFiyKQHnr9GRHkuouZj04HstYTH67m26MVlr/u2s1Wz62X3mkGjbjI+moXiuyHVHk
         BXfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927262; x=1797532062;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
        b=vbWT361dzefMnnNwWZNYTRWDpkkjtgeLKwwSpwSEviRV5kKqf5Byc72t1BKUKnqH7N
         bukRKiQCuQv1cRHU5jZb9VXdooGz87wQg5ZPOCUZmiDdVnVVeKXOLdpY4MpMTtaAkLuB
         zKNaBvtjm5cpBrZrY6WK8yLjfSO3HLAQMDnGJ31THqs47ozHRi/5WRFRusASmGBKbwPS
         ddh/aLLqF7lSKwMP+XIDMtYqRnw7R5MTDvOpmkIGSGtFYnNg4yZ5ryzfo3Mn4EwTivMD
         o1SK7Wcfu2YTAJSCM6HcYKzEVwubSIfVoYTuUq3WhtbilVqpzWEQIJRSQEytXZRV9XFK
         9l7g==
X-Forwarded-Encrypted: i=1; AL+hErEPGw2m+XZJKQigCpqwjCpS17ReZ/PRaVilfjmx5ljc+ByykqM5M0O81ESF3/65slgeDp06hQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG+4nY+xVdUGTOj4xUoEyk+l5Cgstr0z044Oz9uR55FzZpCll7t
	jbPbppcF68TxsisPxuL6NGPonMDeOAPIw+Mn+c1jr/xm/yM/a1j4VneHmz+mDbH0l65XsJ8TbUB
	DLLFpVgEHBuIh4XF97oLgoqs5F3/RFYg=
X-Gm-Gg: AZFdTZfNSiuUlFpi76NKQLm1prrDe0p23Y9wUyL7KCUSRnPIZ/HJWypV9jz7xe5s3oA
	6jPg6i5aLWrse9pBd7QFfrI+ol12y7pxZ1QsWOrBwxfvyuweU6dm4Ub5bni+O0PCvV3m+vBvCzt
	dT3Ap1P0W2INgKR8EjoEOE/VYZWql6/oOWgdLxK0gRdodTTqdU+KTZgVAmf8tHCm27fS8AUPkGB
	XuZkuAX0FM1fXeksiI37kZhbgdGmPRvniQht9ounuQ8sbv7PYG+CguY8ELuHEgDzMNYNgCuwsfs
	tLo4DwVGyB2+iSO5NkASBfSYso7GWaDgBBFVxvRUCk24kqSvL+GWYDLKO+5R1dhwz+kWo7aJhfA
	U6ZW9139RpmdPKP1mtFysW5j29Ur2PsoXwPSplhS+3dgQAKIhezZ4lBXv8dEwGp84v3AS7w==
X-Received: by 2002:a05:6a00:4f81:b0:8e1:6fcb:ebfc with SMTP id
 d2e1a72fcca58-8e7c8c51130mr348517b3a.60.1796927261778; Thu, 10 Dec 2026
 10:27:41 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com> <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
In-Reply-To: <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 11 Dec 2026 02:27:03 +0800
X-Gm-Features: Aa3M54oCPKtGGoYkbl-Xlg1yCNgG74NYVspLfXcKbBKpkvplVGdfag_HAUw3CnQ
Message-ID: <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
To: "David Hildenbrand (Arm)" <david@kernel.org>, Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Mike Rapoport <rppt@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng <qi.zheng@linux.dev>, 
	Wei Xu <weixugc@google.com>, damon@lists.linux.dev, 
	Suleiman Souhlal <suleiman@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Michal Hocko <mhocko@suse.com>, Yu Zhao <yuzhao@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, SJ Park <sj@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, linux-kernel@vger.kernel.org, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Steven Barrett <steven@liquorix.net>, Vlastimil Babka <vbabka@kernel.org>, Barry Song <baohua@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:45=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 18:10, Aveline Noir wrote:
> > With MGLRU, folio_mark_accessed() returns right after updating the LRU
> > refs and never clears the idle flag. A buffered read of an unmapped
> > file folio leaves no young PTE either, so page idle tracking and DAMON
> > paddr monitoring miss the access.
> >
> > Fall through to the existing idle clear for MGLRU as well.
> >
> > Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> > Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> > ---
> > Depends on MGLRU-FG v9 in mm-unstable.
>
> In that case it should be squashed into the relevant commit. Usually we r=
eply to
> the relevant patch set.

I think it's not related, it's patching a 4 years old commit.

Someone posted a similar patch years ago and got refused:
https://lore.kernel.org/linux-mm/951fb7edab535cf522def4f5f2613947ed7b7d28.1=
701853894.git.henry.hj@antgroup.com/

And with the FG helpers I think we can do it in a much cleaner way now.

Hi, Aveline, I think we might still have missed the page table walking
part? Maybe folio_inc_lru_refs* can handle these, but adding too many
idle flag cleaner/setter looks kind of ugly. I'm thinking that with
FG, will we be able to simply get rid of the idle bit, set idle will
be just a folio_inc_lru_refs with a special flag as parameter (lazy
promote that folio directly), just an idea, will that work?
