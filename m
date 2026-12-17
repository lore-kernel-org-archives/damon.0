Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797487105;
	b=sa/puT5xpn3mWLS9/ynTWgmvPsFKiDefzpvf/cLMaMX1W2VPGIksdzRhf88YjZzLo2CE
	 zLNkzizD0AqAgAl7aFGzDjCIi+QKmG69o9Ofti+/TG1W6oDThcZJLKhLqIiXdG2jGBAGv
	 1dpuUF5cd2IIiE30GNooY1OCBsEWOYPZ+JMeW9/o5KkDtSJepXFSn7FPjLpuQm0y1YMX5
	 9n4Dio8llBJAw077AKvd5BlnktXbN497uB1bsQZBW775/+YCVo9xLqBSprsA2yxAqHAri
	 lFeBhjbR7vPGHAIKcwVTjcoU3UZiMBPUgf23Q9TJsWvNzA5jiZPd2FGurIEGeUJQYxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
	b=DaEx1ztxFzPhph7JOnZZ+Ig24vEKsR4loA0PMm7f5S4aEYSkLcUiChzY8q8X11erndnA
	 w/9KBcETZU30v7xTR75O/03vhc7xt0UZ9xgxcywz0p9lqouJKsoBkDqrH4kyWiWhunlF7
	 UseheBfnytkeFe2BCEVhwiH1r8hCw2HfI/avFrCcNrpGVViBJcJI+6dzbAnflK0BxgZ+n
	 lwqdmjssAvJtYTVAvEw1r1qSqWZQTn4aUgbZcAaX4xjDlX4d+bZOA9WpJrUF0hjhczLbs
	 Ho0Mk8iwUWELxw2676V2SsduKFlEHH3eMhSoFxxD6Z95e4mr+ySE7mnfCrOVswkMbLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AKr/nQ+D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E76606A31D
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 05:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKr/nQ+D
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-5803be34d75so159536b6e.0
        for <damon@lists.linux.dev>; Wed, 16 Dec 2026 21:58:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487104; cv=none;
        d=google.com; s=arc-20260327;
        b=M0HaeZ8e8EPJSXtcHRwvxBf38pXtVT5QoAC1ElkoOfVlgMixKQRENzoDNLUjpgq8Zm
         Cb6Gn1Z7ys/bwI3x4Jl5/QUZ2r1YvcxirOSGvfjsI3Di2yFk8V9ucUGUVAuTlOl0INC9
         1yXcIMuYZH/qaZI1mqStcBRDwZAwXymzDEq9tYTMvT+cJgNiXNt2JoM6uQPr6mHOIK8J
         9kXAloqAzMjBHrp20nfT+Io3FUTjumtoApHG2zM3Vb1LJXZAQJGSVzAhUCBSCZaKxI5f
         LOi8IlqErF8Z9IFHYr3n1zTmDJubwZGiHX+DmJuulcc3mV6+OM9dOLsjs7CPqC0Qu7P4
         CofA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
        fh=iA7wLZVWJ+VH0gMp8QOgYludSDhS7CSIFx6hLJuesvM=;
        b=iXFiUudv1Yd8iX0MFPomTPxJnrxNzxebCnXxjCge0C2P23hFhYZfKmM2tujbvbdmMh
         e+zWMYygf5QfNqWvUb3Gkj9doFBb5QGMAyKq46h9AbhGFcRPsMKs79l5JFolQRQVV8WX
         4Dawy9TSgdqiHL9K1XewMD6LcVHHxnve20vd83GJ+CJ3ZnlSSAfEM4SVdDvMzV3v1sm5
         SP7Hnz2IOWihnY7S7o/TxUhf9MAxwZCTYvuFGMPKzbnItPzjS1V1itIu3QU4/ZdwhxB4
         ZIYAb0PlSM7yxN4Ee0e7vC51Out8XFZ9ruUvphA3LguT4MCogLMPbTCfud5jmK/eCVyz
         2TeQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797487104; x=1798091904; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
        b=AKr/nQ+DwTeh5/D/WIMnbz2wIF2TZBfA7aUE7yq7XZhSv5TxPX5loquDGRCTHExvI3
         MOz/rcg6CRLU3lImh0Q508LHtoqOIAnBDIO0+7BdaCHrxaGYozHbDKCbtOIL+8Y4zTCh
         T3OJWeSWUC73S4gxj1CF/nlQYotsdfWSPuEa8MUv+h0CwUicFkmqaLyF+hroLKKmyoj4
         TYNcgUIqOMG8xepxyD5aIVtej5FtGSnf1UoTmk30RQJSb5WoNVmUL5AJFESsOaBhlrJB
         PobM2X4lOdFPKr3Z65supLoVvpB1MLbabB/V573CdVKbbcMU6yvyZBt9jHVoKaSNWzgZ
         1otw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487104; x=1798091904;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
        b=eIy0ICjnsR8el9B0ez/Tc0h1Ha7TVVxMd/4w25ENOuRRJ+WWIHJMLVcCiITYutucpf
         A8o9BPyT3VRZDD5YbiXeuo/z444YxqkQ/eU7/szQUH/X4TL32n70FBJRwmyH0kffO5Yu
         2FJbWX2WnbRqGDC4c35FQYdse+GsrDqpqm2fUrKIURXK7xr5P5P8MjM3PtRJ2bHaFtyH
         lLo8CkpuMhBkBwLoVfV/pFX4eg5OV0DhaESowg+n7JYCq2G/MUv7S4JFYMF8ZwxaC1QG
         930ul5nhXgaFMfD8SM69HS3WQ8Rke/oJgnmNmubv7qKDsymPPiseRxvS9xNtbEtOkfve
         2foQ==
X-Forwarded-Encrypted: i=1; AL+hErF6b+XxPP4ucxbF2DWEHuAbv92LmmzfJt2WNjl900EKiXZI2o6lqklSj6CbnNs6p/h0D3MGLg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGLkOtOCOUzM6YT+WCpGXjwNptFknljdYcioCwyEKhdPgaqBkuy
	UBKzY6aV7L4KgWR7k4PGwKZwi/P67wCVBQJgtlxgCwjRUoFhV6liA6JVU/10LjKTtEORbUe+tnn
	N9guvID4A6vb2BjZl0XI3AOvmHG9T73M=
X-Gm-Gg: AZFdTZcu+HAfAirUpQcrGudRGzLWic4dgWgpVINWfSTPUYZfCEmyBdtYAd22OulIc5f
	XrNRTt391Dv7/ZJzZsgEKayu42L3p/0pRAv+Wt7yb5qQN3H1UQjBuYKLC8lmR8PWSiekZtipUfX
	Z/lH9dqudlQGabb0chmnWtribLkTAPwCT3qaeEVTS3u7Lh38bHD41Iv6BIAs7Sy7GXiVwmQZ1oq
	JVI5DmR+i9xgTJFPvbSP6FaW2UkoSw20JulfKbe6rEJP9b1UAWQmx+altFmx8Eke5pLi7WLkuTj
	f23oONEmBJvlcvpHq7gN4cdajKEOMNGVRoFca969AyDQ7YDelP5MujPWjes2GpD4qPEbBD5CEJz
	byMVEdfJjsiBQzNI0cLHyaHO84WLQqnYNRiAYBvC4OHapGNomWdfbBgLmtmqaUM7cY9y+nAdBr2
	9oyojZfJbtv895Vne0idEHfYJtbyFX2wLZShc8BheHblgNT4E28w==
X-Received: by 2002:a05:6808:6616:b0:57e:8312:4dc1 with SMTP id
 5614622812f47-582732bbda7mr474916b6e.25.1797487103628; Wed, 16 Dec 2026
 21:58:23 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
In-Reply-To: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 17 Dec 2026 16:58:12 +1100
X-Gm-Features: Aa3M54qNtcx9Bj9rJOjcRSByfONvYAmeGMY_UeLPBQcl8Wf0M4kJl0TCfaRZFvo
Message-ID: <CANOyQmG80mc7dde8xLatT0K-NQgjAGQE3hExojwHan7O1Lvxew@mail.gmail.com>
Subject: Re: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
To: cecwxf@gmail.com
Cc: sj@kernel.org, shuah@kernel.org, akpm@linux-foundation.org, 
	damon@lists.linux.dev, linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi saiph,

On Thu, Dec 17, 2026 at 4:51=E2=80=AFPM <cecwxf@gmail.com> wrote:

> Changes since v1:
> - Warn about remaining scores instead of failing the test, as
>   suggested by SJ Park. Drop the workload exit status check and
>   the Fixes tag.
> - v1: https://lore.kernel.org/r/CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0xiu=
J6z-V0uUXA@mail.gmail.com/

As has previously suggested, maybe we can leave more time for others
(say, one day) to review
and comment before posting a new version, unless there is a particular
reason to expedite it :)

Thanks,
Aveline
