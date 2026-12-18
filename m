Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576108;
	b=Dq+defBVVbXq/deDkzwdfzCkmLS0Dsh4lk5Ka9ue7wAlBQIE7Lr+9CjSpuJvda4GTEU3
	 LTJJfXTp1o6BIXzAC4P701wMuby8OqgxIQM49k78xczzKSd/FUBGXhbC+owza7eYfIH4c
	 Tg1LnjofcsC8SYGFZiHRzO+eBBteudbvKZ4U7UXVzUE18BzKpBXQbvcfF7zWrFkiIOZVe
	 zBMFkpVNGusoCYoC5NBQgBJQIaTCbbjZ+spn2Uk6mS6d+Dt1cTpuZdfLdynaIp7xCTe6V
	 g6ombBZ0wgqPk+LtJlGTscN0HXh2Lb0vcIuNJ1Ju8RapV6QGoUDtHjY+dlzM1A9fTng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mm6kqgyOzkTtsRZgWdLK6iE+xSuqyqtTniE1v1RVJh0=;
	b=OZvEQiTWNHTHdrYVdLUDzq+hyCSJUK2ct8U1TKSKOyclexLC+FEYA637K57bRvi5HTlD
	 LxxnuuqhXKBMtNdZKRt0TrIEBmXV48gAF4eBWhUO2Oc0dw2yiJMDm4oM83EgVDp5vHnqb
	 VUadsbxnBK5ucE1mfq6k2Z6U/z/RuOySPgggnJDIi+TsQxgEd9csWmhTpGFBB6R9ZsOMn
	 EMTCva6cg9gtW8JKpwgKTkVyWwMBU+iV0vpoTgbhMznVVQDzcKQfjoOYoJQUrp/hSRlWJ
	 Gsyb/B9kmWOrkQVhLmvZFHEGskThx03wPqbTmz0U3uzef5yY7UdpNc6tm2e12q3mF0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjdTJKSu;
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1503606A32D
	for <damon@lists.linux.dev>; Fri, 18 Dec 2026 06:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1503606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjdTJKSu
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b4d009162bso3795387b3.1
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 22:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576107; x=1798180907; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mm6kqgyOzkTtsRZgWdLK6iE+xSuqyqtTniE1v1RVJh0=;
        b=LjdTJKSu+jX9AOJfB5zwdq5IaxbLpmNoNcw/dfZByIuTxoZwVIZsIx8VFIuhuneowd
         wS4L37RDWKL1QyA6/fC4VBca8GA9mKBFz499v5RHcFA1ThAea23lHYNBfSaB8FTESL6F
         PElIXqSXYUVDMNGjsKXIDq1VBjMxj18LmrTSzRTiaEnyH2Y1jNPXTmZ3ZSYIMVPyMaWi
         cRzFthnKQZCq5EFyqyC1qT50mEjkWMksi02uuepimp864/zrue1rqS+aQWUC3rrsOm2c
         EVsf+qUcAPWgWfTqXoOkIdzP4TEhg1HgQAub6MvDoqp8LUMb/0Oa1lIt4KsaUS555pmZ
         hPqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576107; x=1798180907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mm6kqgyOzkTtsRZgWdLK6iE+xSuqyqtTniE1v1RVJh0=;
        b=KsXIQYd1ed+IZl1MZgb4MTjkp2oBvEMfIpjtiqz+ZekxH+TAPAXkQ5tInlzYa9MGGL
         iHPSjkv498aTT/Xi144AFU3oPbNkGICjiwCVr/koco+01WKzTPwK+I1wDjTJZ8NK+y0S
         TLSmq6zInh1sEuG1DsioExkZzQB9tzqAF9AE2C9qyisay0M+cKndEm8So98bKx/lp0sm
         knsEnIo9Sh4zeV1H0dx6Tm/kcCjnRM+s5ZNbsXSFbfr/w96MVtMzX6o5/QfRnK0gOyxf
         /Bossuf6h9zhWODUCegPThfbi/3IBtMVDMw3Il+I8INGhH77l7QW6XxCpD+SDKgUwMUS
         0KYg==
X-Forwarded-Encrypted: i=1; AL+hErG55Bzu6jHKzR+YGCJg+grvRsbGQjxD9nuW4XlIo+GoMa8d/4E3yDunNPLmV916X0YITdNhDg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHuS9NGLsHjLBJpEKjuyLFnpr0dSm/F/IduB0QLrXl+8TZ5dMgK
	UMJg/zj39fl0RSbV4gg7ZhmK+gXO0H7SOmIRGRbmO/s7RIggMN29HT8=
X-Gm-Gg: AZFdTZcnqIQb3BMBrXZqihSmJopxhg8L1EfMJ9VUg506YBS4hBj3nAOawzgMGYiZXAx
	fwuZ1dLL+Pd9iwvQxt0c9/Qw0d05QAVFhloaEgqS8iLsu/JacdsqDoEwmu/1JURuMcw5G8hoENZ
	O/0jiM03IHy1dZDzACgiJAzy/rZEPzAVJ/I+clzwi0kYKmmm9CPQPmHkjxj29feCKgs5sWAznvq
	ZMG3J9PW8YOBl8KuKcdYnCkEPWTmA99qQJaWfuACJxYQLJzuaKXw31wt/nlUIAb37uFi289uvMS
	T0dp1ZsqUQSAUUaOsaoyiZTjE673fY4Alolrgq9KI/gRJaiUqphN4ViCN1z6t9hkmFmnYhFH50B
	YkHh5iTrjD+4bmeFx7FPdWINmr6fnmiSjrboiwhflPTSggblJ12gIy0+0TLpqOtOuI2kPt9PP28
	pS30vcHMBszuNoyWhT63AJ1LdiDsNXwBTJ7nheyzraqVVxo+5Fpi2OX0iU1LNRxVtpVytgWwJpd
	Xw0+gVlSdVxF1E1XWQyLzs942aEqswBVjO/1BidpdwxvYVZgRUCy9NUT1SXH6OOBzg9nZOLEcA3
	QJkIRY+grWvzsyG8Rl30dvTY6BpyXHHuT91BTJLne2U4Z+gJYrASSnGiyKnNZ0r+OHQjrJDm0kw
	x33QyV6Ym1x7Et8El4g==
X-Received: by 2002:a05:690c:1e:b0:8b3:be52:9836 with SMTP id 00721157ae682-8b7d8a0b081mr19431207b3.54.1797576107195;
        Thu, 17 Dec 2026 22:41:47 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433958sm49789557b3.11.2026.12.17.22.41.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:46 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 4/4] mm/damon: add KUnit tests for report rejection and queue behavior
Date: Thu, 17 Dec 2026 22:41:44 -0800
Message-ID: <20261218064144.52697-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218023731.183145-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-5-ravis.opensrc@gmail.com> <20261218023731.183145-1-sj@kernel.org>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Thank you for the review. As mentioned in my replies to patches 1
and 2, I will drop those patches, and trim the nr_dropped and
range-rejection KUnit tests accordingly, keeping the
queue-behavior tests including the held-lock -EBUSY check. I will
also take better care with the indentation and use plain tab
indentation in v2.

Ravi
