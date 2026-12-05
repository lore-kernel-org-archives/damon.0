Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491046;
	b=Sl58u6y4UsxvzCkgY8C1zGsIm1+FaCQISGXnLQeUN7YflIdwj5moqtupDRM9eCNDJcOE
	 SJox63bZjGEv+3XHsnXunxe/6mNR+wjpumvzmXfvmJLIB3J954PICmYkVSK1ugFgE2VHN
	 LJ6mcFhjeDrO3fri9NRHHf8ST8zWNiT91XUm7NOJXYxe+WnVUU/fwiNl/6VcUeDwRtYwn
	 SDCTw9dzfgWkqmzyRY0P/OqkxR41gEv5DcPoPjJEAAuwQ1XZNt7d3SctbTHQa6MMAG+mP
	 bqD5wki0Uyxbz1Tf8FlqR2XHsCe5XzCPJETsxfHUkNG3dRafJUfefQcVgevdaPOSbJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
	b=FM1iZQS+/jJze3JhbVj9MU9nkamgHgRCKEuFAtdcGeVsAQ3gZmH6NSY3dlxfVpWNRj4j
	 zTMHkJ40iGbbcu7bWlHyVWp9+MbiIwxRH8UaxRhpqemY/JqOKDT+mb57U7Gj+XliHXhJl
	 BB+Mde1Maz/ewhal5Frhz+vbpUt9zlMe/UH6sKR/iPt5kmUW41/iCMGd8XsV4Z1PHNxFy
	 +QsODP5vOVEPspYpFcsLGKj4NPse/S/xnv51VI/XMhPRsIpx1XiV1NTSNIuhZgXaELtv+
	 CNS2HEi9L5NDhj6YAxCSDXvp2oLr9S6P306iwNen83RGhVl0xv9N7rmS3o6sL+9cjGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0jw/L12W";
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03F9606A32F
	for <damon@lists.linux.dev>; Sat,  5 Dec 2026 17:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03F9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jw/L12W
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-cd66d7e32baso411965a12.0
        for <damon@lists.linux.dev>; Sat, 05 Dec 2026 09:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491044; x=1797095844; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
        b=0jw/L12WnCipIXxmtDRCxJaZklW8Abw6xtPQPsLUbop/ZXH2SjZO9mO4j9Mlkm+udO
         aPehjG9fSDzZFfUCPZmKAxpHyTEs+aOOduIjiDFm7pdRDuef5Kkjx0cRevH0hb9phN79
         b0XLeXqppl4NAw5bkkunFO7joeMXCq9UBiHwcTsWcNisSgWYVJ9zVm93DWU9y4eaFswz
         xxm0ZU4VlYoiMkFlzHngIJnVxv8qvIFF2KpoGP7ZqQBw2WkWbxrGs73KWCb3urGl+30H
         4IkLbl4oiOcNljqaePMIF9XDSWnEDS6N/mCYeDo2V1aWqEpgb+iwJZs1C7xRe8VW2VIL
         vn+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491044; x=1797095844;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
        b=KarWqm1f2b2HfzpvEUazIojR8z4kEItSZ3YTMh5zP3Tw13vS6dVkrcVdVhnne0SzXy
         KAt0OJkMlRhcoXGMyTpDhUDuUHEcwVifm+cswtIO7LKNS7wjACY3BdJOaM0TmGkdVdnD
         cfkvXG65W2QqbjEcPR9kZTBF+xRIllx5pPuwWX09nafaIng5pGWbY6jjk/QktVASiYov
         sYPL7E+gF3fUgpOJnpP2q4DpGs6TT7mlQn8vHHaq6WO8pMQBkmxt8EJJAg4Q3mv2bWUa
         D5qYQ4iipfkRFA2/xPnFrkqye1uP6KVpKpI75//jObsVTtNddZDIrtHQpH6ry9ikyyxg
         ZMcw==
X-Forwarded-Encrypted: i=1; AL+hErGt6XFL2qHhXAJ3hXqr8W7yObDnOhL46cX1fh3fOZPhUXIgQCtJutPxH6y1E5vfG6+rDJYOIw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGNWIf0bt9VBkKPy99Pz7uKI/wYEixgaNY7rWShQO+odQ+mLLWN
	qp2UNaFETgwl9EQZdsiVMSSSuK11bHHQuUPnIWju3dxJRjBNMfqiBWUA
X-Gm-Gg: AZFdTZfdDuZ5XKzacyZqHF6qT0qGjTFWC6slpmf5o/rso6gZ06lKHVQo3rcyOX3HLzo
	OU4ehZIUEYnCaIJrO1nAEMsuqH3RFyjHMXW6/y7I+U9PV5X/lx6BHl6Od/fYkY2ehXGZ0tdKkOD
	XnB8E2GbVbTWSXr6Y44qMlW06Ww3hpBKn6BEFIH1y36IZnDAxOMUOY7m6l5jMM2PJuakQnqV70g
	wzbcC8mWBQ15I4ZItIPub223X2Pt4uI9HFCXmo0h8N8HvWQ6wIut4dq1d9lgmXX+Q4dMdPxAXfd
	I73d3DM8rwPOvPOTPRqx62A31mI3haZgvQ4mSrjpw9kIaCPd4p61oC87Qr33T9lrCbpYFt3RDDp
	0beQiOlUn03T9u0ahdRpgbyDBMMAZvO+N1U5c+Ke4CZ87Rv4YzU+q/T2ruGulx0q2PacjSuazHs
	je9JLxjDephgGGA6e1x0R9xGWNBBJscTt+Tccu0FBbYayJi7fw/zTsb+i2YVswIAXXTy4ywMdqg
	I4wq3jcag1Wzq6C/cmJ4f0RzKBu9ZeFNXbmnU0JVEXAWm2APHTp2dORhh7gHAiymWStXGEZ9C9t
	icff6pg/Ji8/00KG4J2EM5HSay2EVwkfBriDk+hFu2r2gbunKzhhIj1JgrkQ4aP3wQHDokeI+il
	17jTXK3I1AcYTInYBTtvPFp9hfNOG47ZfeeAHkMSpVO1QQ2HlEw+c+iLvkprpFA==
X-Received: by 2002:a17:90b:3ccf:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b5e0697bf8mr4981781a91.40.1796491044132;
        Sat, 05 Dec 2026 09:17:24 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm9309464a91.16.2026.12.05.09.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:23 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] mm/damon/api: define DAMON_FILTER_TYPE_ACTIVE
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087800.104713.8569677960283294637.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-2-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:07 -0800 SJ Park wrote:

> It has no additional arguments and therefore no additional change in
> the core layer is needed.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
