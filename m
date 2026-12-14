Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272902;
	b=1H0xEUjkZ5AMGrCTAa7SWEuezpaS7zwisPSy17vPqDwm4UFdwnaYukyzhrZ3Quxq8qHd
	 NMWqQg3b3KKOMMZ98V9L3B9IJXV/Cr+swmHMaWOYvcT3TQbGPrwl1bVAhy1StEfV9T3pO
	 DbT65aZK900scbr5i6XeTm50VfRckO9fl09dvzynA7HgRQ7xSy3ccBGg3nuQQ6gW/e5S0
	 ew91vorIcH6XocwdeS4S1JEmjHOTbRwJtuJSHQbn9xhYYkcpjrio1Va4WzSSZA5ZI3hpm
	 kqsKNW08yfh4ih5bNVvQ1tmVxYmW5ZrxUItX12NEwgW6dRz9NJQC05jTp1Jn2XlIzRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
	b=X8BjBePMQVeX0YunNWrUJZhrkHvBZslzvqHIG3TcJWYOr/L5IAp6cB6fIjZ2bWIbi/yn
	 4EAL/w0objJDsOVE5h+7STngD5YELR2yBR10rPtu4njZYnDdycWKEdA/OJMmVDAp38AaL
	 05ILWO1xeTn8aO0QJncZA/iwmt0JT6DB6CdHkSh1S970kwyUI/ckfC3SzFIYXs/2STzmt
	 YPrSPt9vc6cDOJW5n3FJ7aZLD/GkQRxFD569FMqSYNts425fZ9SqJ7wrIlm2JpY0CdVGz
	 IcWotqGuQmQ+nBARwPO8j3fpP9X+A/KYeJg0j5ImbilBQRxTBIPg6+eqNtjMRXms8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=greAqft1;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41095606A322
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41095606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=greAqft1
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1bc87b94aso208251a12.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272901; x=1797877701; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
        b=greAqft1xXTGtm5ZVwfl8dEQxs91cKW9kxZwbqlrGAmSouBHKKpMblKlC+CMWTrTrz
         WPDW4J1RQQ6SDJV0N/UGBM31FrABsalBBNnkyk3MAgpHPLHwLTvbs/uwF8aQBU06cG+z
         6Z3onmy37xVvuEw/1uoJOkmoO+763dnk1B8+q99rs3q4oragDFEno/Q2ztUeiGrKGS+3
         9+qbIhxW33IQZSlAr4JxCeFJKM4mVj/hqFo8O3D9hgrnUFX1r2Pu5xLnA3Zl85s3/hG5
         r/mcKNM4SOrtqbCdk7dfqyAVr1P1BFhN0gLJqiNOV0/WelNKi1Sox/mIMMq8SpCGQzZC
         VRBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272901; x=1797877701;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
        b=psXRlD7+Z/x/H5y7APA0BnSI+At8v3Ytor53udeZvUfMBNOLWnIMDCkcM3c31MFHk1
         jSEyAnAd7j2mpy4jcuHLBIcVsYbDiLidq3IkDyQ0AKKkLcBC0owbjS5IyQ+6lYfWeR6h
         PJHvasx9IgT04gQiVsO5ohWn1xb5j378sKUw/NPE/+5V0zCxdymFkF5Lh8kIlwtyd9p9
         UiHMq22E8e4Oe9gvhBHfM3XgAbgE0s4J/GHpDHQ4ug6OCpfnkrf1l9G2hqt9hGHtcQbS
         Vv6P98O1Rrn+jlamuuewRqpjEiBCg8MjA5Fasatf/SIiI6WPPxJnx4uaxOe1srr54zFs
         1HhA==
X-Forwarded-Encrypted: i=1; AL+hErFpkkNzeNPhe6H7NC3OtTXHy5B/xS9WfcXLrtnhG9tU6M562eHA5OKkt03/FIfJoyjcxnJjMw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/rabC7PAK248CEnlt4TGxNjAQAWgerJlqJkQu0o2SosAKG4oCI
	98k3AXrRdWyZvC+IieISltJ2S4hbbbAtAITh6RWwKCVI/wbQYjxaVt1N
X-Gm-Gg: AZFdTZdbQjItjmQP2429LZc2XLyMfGYvGlHO4CrEM9Y8mNn2qoBdZxT2FS0IQvnIwwb
	CQcpIaRJ5wqnhvljRG5N32Vx8ie7U/fExPagUK1kkhEaGiVhyA+yL4WhZiZnkI0709gKEwK/3DU
	p3AWSP1FU91WpHgX6EIdM+6s9B/y48sMR2oqttAXqRJSO8VMx0Yz84aapXbR0FgoLXdxFm84Pkr
	eZG7iPuwzJuv//AJlUQu3AKVZQWrCt/FMZ1CytKHWQZM5S0cU+QBQsHYBUzwRcXdRSirbnOKEQv
	URZVa2AbA7fzN132VhvqZDVYfroE+pi5uwB7y0Z0yJgmmlQBUcGyDXccrdYrzpiStsyG1GUpCbh
	NnU1Mfk17QXsvpuVBapkD4+77UrTIIBe7jccfqXtq0ZZPeGhBhljjBb9RIrIIEWeKJaoHIzAhKr
	smZR5hZH1LqaG1u1R0383v9r0KBauUK8w/3tv+C44iJe3W6D1669r11OvcfW171t1qsyGSgm4a7
	JNhcQ+chA+fGOvvqNKUgqxDztrErWGL2gmyzjjvCztQv6V+H4rhTfIVhGybAdChRdEkgVask29t
	bbH1oKGKH/oKMcWLWGRJ3yAcdvXa5mDQKLAtoD9Bjs6jb1BwwzJBxlmEa95DC6ER8WWase1GwVj
	Ie8MbUBRGmLELUQzEj1OPdK78DJbxdmSqswPT9ZgyTu7TIWmmYOkSdTwVkiSDjw==
X-Received: by 2002:a05:6a20:c915:b0:3e0:c955:cd5a with SMTP id adf61e73a8af0-4234241134cmr6598342637.68.1797272900495;
        Mon, 14 Dec 2026 10:28:20 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:20 -0800 (PST)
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
Subject: Re: [PATCH v4 1/4] mm/damon/paddr: prevent address wrap in pageout
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157047.117.7813381870772802393.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-2-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:45 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
