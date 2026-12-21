Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839501;
	b=1LVp1eLtjB1YpYBDLavIl7j5yyMAe24IhnTS/hhkVyLmF7JJmP9G4sBQo65IrOIss19r
	 disiDSjsFTxsB/6O8Dr7bwaz4xztgvCw9Ltuh/U+8H6vp6St85NIiABX9CEckDoP73jbO
	 zWtAM34/5aV9+QFedYOkUpyMDP9j2SJ+yg1pM6tuol5KMFt4gIjK8zlK7S1mTRUPaqvZo
	 K+3IfJNV+fBHqxqa+0FyOT4PnY7HXh0b6cXDYwsKpPV255lnMvivq3eIh0uA9ifD0mBuj
	 XN//lb4tdqD66ifrw3IYRkSGctHj1KnLhGzVQNKGtslJnrOTTB3Z0tVG00r/u8XJFVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
	b=RO55hK4uz0CLnfdPIanaHAwwef3bcSAC7DSiFca5cDhGRSmMETPTeQ7LctvAFdiZUAbr
	 J3djqfLvtDHirXys+dXmoMiwvRvx+tUjchZ5UboEpxwKIpbd4ii5j9FaNDVHiD5Ehu0bo
	 9Po1smxck5vmmZgGwpXkiLqwBgyx//ou69z2n4u6kgrpeo7yI4ILTVldLbzvX1wNbHIBw
	 0S4+wYN1179fmybobjl5f5Rdts/f/UA6yUTJWGrVYXvtw9O36ZQotX8//FfPzKZvOhsdF
	 DsBEPkIOU8vJ8D09uHR0JwFHv3UwaABp4sD/PW+5uB0T8zOEgXjScZxM2RTAYfAVUpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbMVFvKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F37E606A334
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 07:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F37E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbMVFvKd
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5690bc00e9so681466166b.3
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 23:51:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839499; cv=none;
        d=google.com; s=arc-20260327;
        b=QneYiao6QBI6ULf6S7gPi3ODqJu6A3KY6j18mplY3g3nnhB7sRXLH3+S83FHynkuaR
         fdu9ldvnxRBygUaZdHF0B9Epj/f0dXIXhx/eWEtPT/du/8HR4LW8ZcaDrmSxN9E/YTPy
         7ghvlS2F4FzFVo2k49gGGCzScGUl2W2ZQYr7INkiFYD1jtBHJqMAJR3SLswncn0cIrpB
         siUUeIyMxOU3mCu2+q784ash1EwazK9al43Sa1A1r6A2udA8kIiOp6YcOTE1zuzcHXuC
         H2vJ3WZYis1HWBVCIat60a4a1yvwBoj749q9vE8GpoD6mBESSiJKfPNFkKP1WRRpjMjT
         cmhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
        fh=Fp4UhQg1KtqhE1uZUxLyy0a/kq0cABIyoV1EWlbrVjk=;
        b=R8p7XXWCJle1Jq5FRu9VYih334lN0/GnhSrn1Fwjidc4Mut7QnHknDi5IR6twml7hH
         oNRV8dAsAERLzuOljsUJbV7ixn4Z60JhaDGRzunGSridAOa5rPQiQY3ewQOk9mnfa056
         0ohAGxlOjwXDgcMijKUOtpqtQBgUALJk0OnTKPO092hSIfZcH4uAzZ+1gLhSfvHp3b7+
         cLVXeuX64Kvf2KcvKgEBYjb82EfJOeZG1vKxReyUYuTglSwVkGuKlDRNGC0XhgOWYB7S
         Fx+VLxaLWxYFmUr++vqcbMC1mczmzVeXc8XrMEK/4dcdrNIqseZ/DZUVB995IcsBU0f/
         v0Kw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839499; x=1798444299; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
        b=QbMVFvKdiNBJRK8l4iMAIm9fZNVk91HxW53Huh9iGyixYgO+I6JAN3rSbj2ItAEfN1
         IIC5MOwghJlq+Ex7UmJGiUklkQqJh560Jc2sOF7NwJBoykRyyJijA/u1j16Pvqtnk7sU
         h9dPVJEkvtdDB2gu3b5V7G78dIp51NafpMOFFwnmoTkp7/GD5u8kUR7lGCoxvXtMwP5t
         LaJDrnXhl8yswsQE0SAnetyf6RPMi4T6vZtKcCeXXJvjIvvVra+Lv8SabepvML3lY4wq
         IjTk+eiOBNyHk69EBtAbTYY2EbKhqhqSvWuagOQxd7aQYZ+2bcW/gAeQzKukFJLy8wFg
         FlPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839499; x=1798444299;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
        b=tlyraYFEUoOsEPk0mUn8+mDqm0MPmWQIzU+1fsvYYLCgHsS5bqOxq/nYYAMmEmv+33
         xjeE2imA/cQqOn34JPdto39HTnikGsOPo3w74wId7kLBA49L4JwmXvv6BYq6Sj/m1IMz
         tVarK+FRjARWPCgBxsHkV3Wp+SDsyZoK4hbxoILk1XWsHG9emXwx+eH3KHDT9x/OCYI7
         IUcA1oTgPgIPzlniZpZVd9yLnHCpcXwFTxO+X+n106XF8pfouxUZkBtgrHqvfB3gr9oL
         d4tIiGaTvP+Xq7tIqt53OwIDOYi9i2NjXmSCFUzn9CN8j7QwgsjoPOUD8DmWZBb/IVT5
         AzbQ==
X-Gm-Message-State: AB4q+uGbA3DY6y5xR1LNozeAoNUyjylxrloWxeSJnZr9ll/qHGpXAfOh
	8pfIcO1NIaHsIJqtvB6IgFlLiA8pz/Ge8kyy257xNSsXojjDWGjc8OdkIpRLLQOYjhTTcrnawL+
	Y3ATNh8bB774rwnr1fq4UQjxJvtQUduo=
X-Gm-Gg: AZFdTZf2qGs2qQU858cL5Tdy9HUvKln+fOx9L6V4l7e2KeCavgGOUYlNozSz0BDVZ7g
	SBJxHDGfPYzGlK19toQR6QbJVUDTErMsNFpQG0XcYUm7v92FTgE021A/QsGPcI0oQ5zqQX5BnXG
	uD+qlgFxsLvMmBFYXqmnCRwbANCVgZarZzExbHkvyUDi6wbdhUUcdczUMUiDXl5acUa5j8SJWDz
	j9mCCCh8smdm2xtsmriVhiCWPWRT+qAtDemxuzPGL0sTRVTLqd5tHXvT3iXqJcMGaIevpniqd1v
	aHI3MHaL2gMM0jcEzzIyMc7mMoL4xUC01kKSD8imOBuPESZDcIbQa3Kc1dBDWLwLpVk4JpEOvxs
	dgntzwdIFPswrskJF8FA3l/+6FsmxCq/SP31m4yIzlbF0fgWnPYi2Mg7Na7w=
X-Received: by 2002:a17:907:60d3:b0:c55:448f:7d8f with SMTP id
 a640c23a62f3a-c599c79d212mr396706766b.46.1797839499212; Sun, 20 Dec 2026
 23:51:39 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
 <20261217050948.160703-1-sj@kernel.org> <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
 <179761627632.1326392.17995499648514288394.b4-reply@b4>
In-Reply-To: <179761627632.1326392.17995499648514288394.b4-reply@b4>
From: samera liu <liusamera@gmail.com>
Date: Mon, 21 Dec 2026 15:51:27 +0800
X-Gm-Features: Aa3M54oFHtbUCcc-uO52fSXTJiYcRhjffvNuigZkE_h001uDJUfDbHKRVJl6LCk
Message-ID: <CAPPqa9k+wxWtRhxaz-nVcLzVpNX7ZaRFN=24FSTuH2U5sSGNKA@mail.gmail.com>
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: Aveline Noir <jm5905938@gmail.com>
Cc: damon@lists.linux.dev, david@kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, mgorman@suse.de, peterz@infradead.org, 
	SJ Park <sj@kernel.org>, ying.huang@linux.alibaba.com
Content-Type: text/plain; charset="UTF-8"

  Hi Aveline,

  Thanks for reproducing this on mainline and confirming the root cause!
  The note about the first access needing to be a read (since a write goes
  through wp_page_reuse() and resets the cpupid) is very helpful.

  I haven't started on a patch, so please go ahead and send it. Checking
  cpupid_valid() for top-tier nodes as well sounds right to me.

  Please CC me on the patch.

  Thanks,
  Samera
