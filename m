Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841364;
	b=SCe0enfxpuCTlV75eoJX4O2KVc5Jgi+TF9a8xWXajkPh8Ntwc+qg8l/CBNkkVXGxbdns
	 Kxw1l8oIcvINf7UhEkjqjdajwtRV/m7xniIopcRHQImOPaOBzEvG5CwxB0Cw2WMMZXZXo
	 4XYaopLImfpL1duNujVm/EkFca7HxcBF7PoWL4PNtBMB1+Hxt94iYW9aDpvUAUYMmNAcS
	 +ZnAw/eiWmTdOeM3Hemar0yL1aKEGHsdNt4TID8VqGAcr43IW84SYe9XQa9Dr4LVXJ6jQ
	 S85b93HTe9QGFGuJ+fS++NwJloeD316CqDAYSvNKKszSZyVwlX84ji4eGK7mrSxvyCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
	b=5Up/1VRatknXnf3vMq2Ojzllit26cOdpwmZg1OjJ8rvQZO6tHs7urVf6fCaBlndUSnKq
	 +iWQciV/BTuS3uO5VpPf5eADVjlwC40Z+gpR3kUt96uXB3iskAXR6LEEvQNPD8XIN6LSy
	 VMQ2VBEcXmh7zPxSKdfRW/pErFKoQoi6d2defe21ef6YP6n/CNY50DEHkcWNFi1MeZnzD
	 W+ZTBN4ciQptAE8li+ORDNeoAwKKkYwOn3M0cEI/xy6Adh2Oqb458Oedv0bkjtt1VtQTK
	 YRelqPaDDPpzKj8smd1VIvDtBqY7Ei1V7oFuwBE7GeGyXKbn0ZZDeRSFJx5y+wrwyRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6YC4T2y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C3A606A337
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 08:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C3A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6YC4T2y
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-4c3bb46aaf0so1341664b6e.1
        for <damon@lists.linux.dev>; Mon, 21 Dec 2026 00:22:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797841363; cv=none;
        d=google.com; s=arc-20260327;
        b=GnxYjGdfISG+5f3ul3CsQ1EirhUF03PjW3JGps0a5JJ9Vs52AVIzKX0eJS5DpS+CcI
         HWHzuPkGz/uQlwUwUcEtOetrr13ZRMPdd8rkgLvJPVpq7Od+d4ewCqb61ivjMcByR3/v
         /HJAKgCPfKGxaXhdwU2sZgzQuQ5dF0aJrp7Vws7DQPG7BsGflL4Xl2zA1ZGlf9qnamXV
         WE5OJrPiRE96Q4YWkBzUwOg8oEahTChrn2SHWwdvaiCCe09CJYBu+RCxJJbSXewY8vQN
         vzJ1JXHFW17XvkLVTZUE8dxRHRxMYd/14j7tk1XUs8J7wzzNCDWgcHVdBTp+CKLQawYB
         aZwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
        fh=wEDCcdhAzMOAH9CEqL7JSXuQ4UHV+P/huKNXYLP0xaY=;
        b=NwcDnN3zpeg3qXdtO/PGjabJG4WL0ylLKfeUXSF7QUIQPBshSLPChuErZOQQbvRhFn
         7ym4mYJdnGqPQ8DOovjUzpV1qAwZgOI+4UiTXGnJj2JD+StWuQnvgtfAbJlgeUxMiSgS
         7AaNzu8EQUPpyJK/SDcacu+J+qJbMJ6gYcibUXkNLayqlCHfFdG0IGSGn/+PbikiqrJ0
         dHz/k4nQyqY/dOENpny+rEOjU6vx73vB+abgjP8WMxtUoMNuD8M17ZdAuRI/ur6KKg+n
         iSWJyWYym5MQUTqEM9Xvl6RFKEr67SkMOwTkuQm7WyZxlfqGcb9eRKBk4BI9PYGSN3r8
         cUXw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797841363; x=1798446163; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
        b=E6YC4T2yAf2F4zOZuUF4CVHKcJ2gHpGUaUcYAhWDQglmSC8KanpUGw0+w/QzszJSB8
         4JYlNXqT+zxg2xCy3SrexnDR9uckr3PwRXIFdOBcakpg3FEne5OiYQAblLddFy+YKt2R
         vzwI0m6HpvCGBxFp7tpXiOcUWpSFJuVhiEX3UkwYvLhyn30ld3SAQKaRWv7D1Jqe2wDy
         F5juaUz1MJUI8S68GcSCEoXjKqTmr8Wx9IZbyelw0JVWt6MW2U45Khg6+siIJN2+JNfF
         tsN08Q+9KouajjJMPYFJ53/6aGx54xCMIib2Vqdps8CRq5wOxaq+sM97h69iK5PEvRJT
         EZXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841363; x=1798446163;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
        b=Knkfug9tbxiyqOl03nrT1R43gvS5PjTaawU2txaYnNbD19SXi7Ctcddr2k8eClJMJ7
         lY1Lx1KpdQ/2TU1yo2dukM6G8p/TmTBS3AcRNDz1W6Y+RAm+CquvrumtvLINCtbWq0Ka
         /XjeAmMqudtT3z9jIWtAxvV3W3zTmorRGZytPjDxqWAFcmtI0erOv0s/jO6p+QFYZXl1
         tqYcYsoVcm+xNA0VWZ5PH9q2E9SCb0HVzi/99nmhSHLjMFbZCwmw/ODVP+2XDmUUFF1y
         AOxw1OQayu4d2uSDW+7rk27lC7bqV175SZE8RGjAy9maXt1+ekRw8wsAkAl6mY0Fastf
         4gMA==
X-Gm-Message-State: AB4q+uHi2bPEUL4PJKnXqA14ckv0qkJgh4d3cw90l44vmKuDWfxRO3bf
	a3TtaxFyzgKSg8uQRVCH5Dsgc4SDgxw3sQvaYmP0krOIIV72InaNHoCsPXwjH31X6OKMWFHW+6B
	awfzpZFBczvkrz6xz/MY84ak7JEKi3TI=
X-Gm-Gg: AZFdTZfyBZJ4NJNOGsS/+pBlk6GKc0pCa9cu2QIMT5h9rnJf7v6+dQN7jAwZvT8JM1J
	40Zv6SmIqu3iZJGfjTQTXCy78fMtyOcm8gGQXTuTQAw15Tuo6+WXQddWUbUs3SG62kYpePpQb1t
	F+PuP6dHT57ro7fpH+HXthr9/x5CAHCpup65mLZ3fOrmU4V6keTlX9DAnlfQC6Ix+IpjMNw2pKq
	T5GV2vomyf+YlRWU3hFz47TOL3G8ZhfTGGl8HyNFL1Y4muKA5v5Yn4TeJJMOcQEiWqWoENsEocc
	z/8aHAhu7CmjbYXCIQAW8cnUXOc/HN0c80OmPCg+6QH8dNvQejCHWPXGGsQW7PHaNMLxL/b8om7
	zmu4QKqieSLAwyly56aHMjQwfB1rRCyFl/vKCn3WgBPSF5sn4mpTw8Q6vIQD+3KNr4CwzR0o6ej
	nPGaExwr0KV1qHEKbZgeYulgNWzUN/UA34ihkb0rgfRay3b3rB5w==
X-Received: by 2002:a05:6808:3a16:b0:587:ee90:1977 with SMTP id
 5614622812f47-587ee901d39mr1339190b6e.39.1797841363071; Mon, 21 Dec 2026
 00:22:43 -0800 (PST)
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
 <179761627632.1326392.17995499648514288394.b4-reply@b4> <CAPPqa9k+wxWtRhxaz-nVcLzVpNX7ZaRFN=24FSTuH2U5sSGNKA@mail.gmail.com>
In-Reply-To: <CAPPqa9k+wxWtRhxaz-nVcLzVpNX7ZaRFN=24FSTuH2U5sSGNKA@mail.gmail.com>
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 19:22:31 +1100
X-Gm-Features: Aa3M54rQ9iipXnaVrty1sw6dK7qoFrfS8vJBbrQUa1_VsySrqGMkxhVCZfAzwK0
Message-ID: <CANOyQmGh=GyP6mVcXMr_VWyeDM62a7X+j8QWYrQYWh9hFAG_uA@mail.gmail.com>
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: samera liu <liusamera@gmail.com>
Cc: damon@lists.linux.dev, david@kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, mgorman@suse.de, peterz@infradead.org, 
	SJ Park <sj@kernel.org>, ying.huang@linux.alibaba.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Samera

On Mon, Dec 21, 2026 at 6:51=E2=80=AFPM samera liu <liusamera@gmail.com> wr=
ote:

>   I haven't started on a patch, so please go ahead and send it. Checking
>   cpupid_valid() for top-tier nodes as well sounds right to me.
>
>   Please CC me on the patch.

Sure :)
