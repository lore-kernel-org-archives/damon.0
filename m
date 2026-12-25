Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189518;
	b=EsN1waIs5aCvaLY/3cl2Z3qT1j9JbLmRY1BfdwdP7vfGqLusKnvjpxWCXGtT7ncLgYcc
	 zgJ8aJrfbq/HeDr/0ldCMoyCj6i82Tw5a9vu06O+3jMeWRQKJyb3soc9Sv2xONBPt51zs
	 lNn2Y5jXmlQ9y1AFwO6B3vj+KU20ZJyiv3UMShvwCHEAwJHc2soZF0t0AtZsvXHvtuh0V
	 yIAnBFcSQddHqG9gozZ8kqAZCyxTomae0WmTsioeyJW7YAchvYgJAFO2qXoSS7n3H1KPe
	 Wmkv39NNfJodfnzMAey3IEeXN7bUgQd1e7OWP/3kLf/JbVHRVoFNCJmTyUyhbyziSgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=X2IFGIHzCu9l+Yc/KuFVPtgu9oiPhGcGjuqZgvI8X00=;
	b=LwMssPNxBcO4agJvlJ69kR4AfDaCkdXET18sw1Cwh5iGmJBXSItWVIZiE3IfQCOe4WsS
	 M+jq8i/6P26imfc8UIMKk9Jm08XjqUIAuPCYoAIByA5+e/Uv9Iyh6zzJG6EktoRDI2fK8
	 Kb52tcGGpTmvV3Cej8urFne2VZC6oV+7Cdpu95UmDGLxiaYX7hEWlWxjkQp58n60aaleE
	 g5cQ6/qn4+FoX+18bUTHCSj6U439752XlMD8VjmEGZjvJmPrG6/8vL1+8bGoxh6Y9W3iM
	 tdjHuwKOWI91vOMubR0JsQmtuzez1qSvuOOsId7IzaIgehHOVmnp9NWsVg9v5/5kvxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMMzY4XZ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA6E606A31A
	for <damon@lists.linux.dev>; Fri, 25 Dec 2026 09:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMMzY4XZ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7656669f6so20078045ad.3
        for <damon@lists.linux.dev>; Fri, 25 Dec 2026 01:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189517; x=1798794317; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2IFGIHzCu9l+Yc/KuFVPtgu9oiPhGcGjuqZgvI8X00=;
        b=TMMzY4XZU4xYHdqgFMvK3wSd0b8qKUA+465ij0QVBeY6WAq5uwjSnu4Qn3wpusxGA9
         PX1Ks2QwKoSYAUX7/JXsGzXaRFh+etd3YNvSF3s6KmMS4nMDND47mAi7KAA7tq+6aXE4
         kMJbbKLnfSpiSwbqQHtuQhkx7sYnk5A7zmoYqF0M+OEkEdl6a5z/a7r7C9DUhTU65HJu
         Sd2W9l82aMbdOpvf5keUG77skCrAN+Ygy/hLthEEt8S0p5GRpifBSi379VwWjvU+vFWM
         NxM0IjIAOEWUrtR/KEZHCC2EwOeiTKkYh8682yPOxDlZHh3q9MrhouRNkzWsYczsOtnJ
         yFMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189517; x=1798794317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2IFGIHzCu9l+Yc/KuFVPtgu9oiPhGcGjuqZgvI8X00=;
        b=o1Hmj3PaV/+AT7vTJWZWS/A3R8KFZdGnDcIcZQi2tKr3tRv1Ue4vA8VEXQCnCzhHLO
         xuALs6aiz1LASEymazVed4612epJ1CBbBbLJyPq826bl/TcOfFwFYrCdiLy75jwE3Hfb
         x0sJwnCiGtvitu8MB7KHwUidHVrgyt83CZhygPb9pSgUEGtgu+ZoFHJqDE8hvnEYwdjQ
         Ru4bVTkEx2DUvfta/fzwqEBRytLNJwWMOatMbDFi207aP8q8bva8YCVp0ah/6lycUHB1
         A6jMmTyGKoOd2hgyuzv9CHw73gMMcK4qtcNHn7M9yX2raDx0KaKL7pD85FxTJLSAGkzA
         j2Jg==
X-Gm-Message-State: AB4q+uF4sXMgti2VMdPVU2YYkoNBqA7B6wKqEzkBAh4RzBwIozR7tEwR
	GQUdLUm16did2Ou7AyUW6ZwkfkeWbsbSNPZ+0Ahepws9pNs83RwyxQGZ
X-Gm-Gg: AZFdTZf83Q/8795UQKozIvIEOnncpHLdfCGa5zB4mSDt62TZPVYyujjlJzlFxgZOdU3
	Yxtc7Lz42AEHdA8Ntwa1taoyT+FEqdZU7PxuJWR6qDQ0FN1KsSOoH4vOLnPcvDsa5qIKm62192L
	TGwSRSb/gY+t2ouTjoRu4QXnH9HCTH6/5W8OQYyqNwC7vi3EPox51u1CDCQ5t9ZIGQpA0BOGvBG
	zzDel3AZrI/J/urwyisvw1xfEoZxKkiw8XEuF19ZG4vK1Rd2rIpi7CSEHz68UfPc1cyxYAolXif
	TttxLBFRYoNYCH9lQ4A9fuBQedWMX+GDMYUUFaRq9d/4b2QbrwimREnW6oGRA9JzYKB8wMCD2hn
	IpF3xO92zoO9456W2fhSrr6qGvyJjJu9fmD1V0YopQE2yQBiStgUDm1VRDn5UfWKlL56WMxRCnD
	/ObV9+iymDP5krzuQN/gG72wGAIrzZ/oFHQQrkMMFdlYcKgh7U/5e++ArdZ+bOyKbqA5t8Xi17u
	Puc4fJjq2rpjBC3lNuZqx+KoD7vvbn7iO3jrfKWATfeRdpGf/slwyrU/4LX20UzfpbSaBFRn25D
	In2KT7B8xEo6YPmTgarki1M5yxpvufmEq35X7cXanthDe7ah0iQCX+Sr3sNBEl/Ifyo=
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr88181545ad.37.1798189517269;
        Fri, 25 Dec 2026 01:05:17 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm14653106b3a.9.2026.12.25.01.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:05:16 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: SeongJae Park <sj@kernel.org>
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] mm/damon/sysfs: multiple contexts per kdamond, still wanted?
Date: Fri, 25 Dec 2026 16:05:11 +0700
Message-Id: <20261225090511.468301-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi SeongJae,

mm/damon/sysfs.c still has "TODO: support multiple contexts per kdamond"
and usage.rst says only one context per kdamond is supported.

As far as I can see in the code, every damon_ctx now has its own kdamond
thread (ctx->kdamond), and damon_start() starts one thread per ctx.
Multiple kdamond directories already allow parallel monitoring with
different parameters, so I am not sure what N contexts under one kdamond
would add over N kdamonds.

Is this TODO still something you want? If so, I can first refactor
sysfs.c to be index-based instead of hardcoding contexts_arr[0] (no ABI
change), and then lift the nr_contexts limit in a follow-up series with
selftests.

Thanks,
Cong
