Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576105;
	b=f9+SHrLqpztV9LzhU/XGfY6QoJ0TaHVHMqHvwP/cBOabNmjF1UrpvKAyg7/elDS7Ct9B
	 uEiJBhFItQHqclLowAqi5yIgccoGawW0n6zpwYV0qIZC1mVuBLeyPJ0jEWRsfMeJwKfy1
	 FOx7Fj/xR4BC35Re30sSpQneYlXoV9y7cFsSWWaJAOgsBQAmDJdO1jZG5xdE3r+203dG8
	 0nNFgf1gdFWVzrxF9qfeQfoLRGUjX+z2RVTfZhnAYZraRsBiJkk3Hm2muA3X+SVNq/c/2
	 /XTeJ2na3wpVOXC5ivsU3hfCPG0x3w5SDOA0/KBKCOB1ydeWf6pbo0z/qRcUFSocKTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g+7wIDDI49tA0zPlh0wCYFeqjkblOmTkmPqGajKibcs=;
	b=cSRDUadyU4CWymBDfvAewfeXGXsa68MvO60QwZHKdzyGL680vxEt+qnkkZfy+cdTyVwZ
	 UJhuyrlGGkFowhJyQSEK4OWv1di2S8vRFfR5IOrXIh1qRsfLMk9wKpypGKNDeu20CPV8+
	 Gl0GviPw3hFZV6Iv5IVrf4vC9LMeIO/dJ798GWEoLYoeWd+ecqVVBr2IaNbkpk4DKLyWy
	 tZAzJCemYH1N2IWPNqgyV8sFOPj/0DNoRYyiVneZnwCGmrT4dbswhnJNwu9nPzPVzckBR
	 aeTkgKr8d67xPjXYCKPOllxAsdAYFmm8uGyUaobWgyE4ViOF/MRI82ZevteooOFklJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdAo13pL;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3871606A32D
	for <damon@lists.linux.dev>; Fri, 18 Dec 2026 06:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3871606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdAo13pL
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-67dc3b0f2cdso170023d50.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 22:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576104; x=1798180904; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+7wIDDI49tA0zPlh0wCYFeqjkblOmTkmPqGajKibcs=;
        b=zdAo13pLlZ0zP58EKKsAswrkeJca/23yIBZ7yw9yHSPZ6PAyw38tYYzh2MxLhdPESG
         PqSg1ln6Rza77Rsjuk8fsYzAdS4xrUKUxJaE6MhOzCorKTYkKbygpmWmNAOG6O2cp2s7
         hGghykTdwUS++xCUT+UjvixE38h+HP7n+Uwhs/yvJlZKaf7NO0XQFTPoZvILOuP6GJEZ
         aFBV/XROhxjJogGQ9tcW9ijFYgg+Ds73P5dExqg85lU5V5KrXv23ahQ+ZsmH2/Qo8n3u
         FcNQaWhmEse1pSnfNu3wWuux6LpIOmuezQzWPCKRALwLDR+8uJg8xbTlF+qMMnGMMVp+
         fYYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576104; x=1798180904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g+7wIDDI49tA0zPlh0wCYFeqjkblOmTkmPqGajKibcs=;
        b=lRG1GG9MQCWF2Ymbp/ChjKbzrRk+Tg3WQY6EE3icIEPCYnjLbT1VJ6ItxTQ5mVZb6k
         q+gkekyd/9vLYJ9Ksu5GbyegnoYQXu8x8faEJnLiujzfa7vJFCGa34SQXRo/8XvZ2DSs
         gAyrZ3ltwzvXSJHeNVV/jEMMFWmTIbPwawmyjmLX+Qgj0qpDwPW61rvTtFa3Y0TisRRq
         3qcLyd9BJ7CaKoj+TtrGc+zmcCunjyVmuMrCTd71FjhPi0RHNbNTuRaxfUBRhM6iBtKW
         6l30fOTuJA2MpLeL5wwbhsY3tL6bGeHs2b7HL2e2qe7STo/GGM2TAGz7Ag5gffZMRKUd
         WVIA==
X-Forwarded-Encrypted: i=1; AL+hErHMXLedJ5PzFkRZNAHMc7IN6XxFybqV3WQ4t9TpXwpS7ngWzg0iHlPO2+8D7pKujjIctDK8gw==@lists.linux.dev
X-Gm-Message-State: AB4q+uELw68QoMaTqQDZfkdI3fpjyECVgFHeVXlL82aPbSFD++ImFo3y
	Zp08S4Sa+wbCl2QhPBDvghjDDFwJGpiPRbrWRUeOdIe7VKa0nuxBOpg=
X-Gm-Gg: AZFdTZf2LzWVoR5F+Lr98b5smUxUUgELmP3zPyCYHmkVyUxL1nQCXRduHluxpmXgfHT
	JDgnrA3zEO5XTIcJpM9IZKyC1GBqo10V+e3zwIWWcs83uhiesOMcMaPSxqWuUsXLiyUMI8v5lz1
	HFcST5pX6VhDVi79OpdFe/CJ7fOsk3LQttIcHUSiS+lvgv9hKRpIN52/7480YGshvZFdHdX1wit
	l2XYSm/JY0jTffejfp5qSkYva2kbvyECB0OufUQiYBPpjqsslUj84ma0XSlx7mjsfOumMHUbsGS
	FYPLKhwiQJTi9JhL4xwVdmXAiXnujEgEkwyonmHBCnG26LrUZ2KhugX7wDzE3MuCXjsWuIz7uBZ
	A8wSosmXvcj/SvZXQf84hDXubARXIAXplqKVGsrOs0uT7NNciGD10gs328SbwV+WDMSg1WyS0C0
	w5vaAg8L4UMRO7rzfnO4z0P/8FBwCaUC/gJmVrvPRTcppVtGb/GyOrygfWBwQDJMnZ2Chx47Ory
	oDtE33Wn/+SHNp44GdLZ2mak/+oLQ9Yloxon3lpxHOYaWaQS+cZovn3jIb6I9gmeRyA16xQNH5p
	wVB65j64ihFn/wsmYDD6cdqMPV+SNWUoG/dcloWlxxaco/jEV0LJuJQEsH+SoSx4lOSuv7qUOnq
	sniv1NexctlLWbtrYtg==
X-Received: by 2002:a05:690e:168f:b0:67d:eb6d:746c with SMTP id 956f58d0204a3-680bd5d530cmr1593704d50.72.1797576104014;
        Thu, 17 Dec 2026 22:41:44 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680b1797818sm2463492d50.21.2026.12.17.22.41.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:43 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Thu, 17 Dec 2026 22:41:41 -0800
Message-ID: <20261218064141.52681-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218022213.182914-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-4-ravis.opensrc@gmail.com> <20261218022213.182914-1-sj@kernel.org>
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

I will rename the helpers to damon_submit_report_to() for
submitting a report to a given queue, and damon_report_exist_in()
for checking whether a report exists in a given queue, in v2.

Thanks,
Ravi
