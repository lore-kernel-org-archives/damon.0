Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095188;
	b=pgOgO9ECEx9a0JZ6WKPi6f05uwZa+MeKDmqv6gOtgY0ynaZVYZd1wiqBcxQ/5d0HLULy
	 6E4eQC4Hi1lwa8P4gqZcT63CkV9GhtMnVR5VaLYyeT7H4ienzZJF8jwHml7b81ZrxWY3Y
	 unc6LY9bgPZfHsz2eIseu4bhiH1aWnSGMEaJ1NgKA9lh1mGJReXIBklAQcgE/mbgxhr+l
	 2cMPQMvvVUSldm66Kws18dtdU6r917/yGoo8WS4iT1bki93Wma+4AHdUNNWs1CFk5QmCW
	 YvWzD3pt76kYCTIl2voxEOw1FILAIxaXweGyCsdiAVhmiB4KS6fOROkAc/0udMRdMdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095188;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bXMjnw4OEdBnfh3YZ9I2MESHXFM8/ki1xF0X0XRaTiY=;
	b=RYDvBtZCg7VeUao9HVjzpfQZlG1B6jKQk6SICf40mZrQ5ghS472V/wfIHtpAQ+S4NNZ3
	 xCcIGAXv5M+CRTEB/42MRQSrMuw2mXEqbHTH/OcqeB51v1FoD1Z707S7BRhi1qO4qmQ8I
	 FxwrwwUOkT3uHt0PjJ6XqrziZE075XADZR+dMhlwxAMrWdbZg+isAnrOSqDco2M+urq7l
	 UQPPa+0saDqPJ0rgkbcx18aB06Y1ZeCBWcxjOmLsB3PaQZQEEEoy81KKHGmbXnqAK6jhr
	 ebVP1MeNDerBiU8lkhm4F1+dfKMjEfqIFuc4bUr8HmbXCpqNz+AjVsFQ96ZHi//u94g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7406CGx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1E9606A31A;
	Sat, 12 Dec 2026 17:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7406CGx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CAC71F01562;
	Sat, 12 Dec 2026 17:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797095187;
	bh=bXMjnw4OEdBnfh3YZ9I2MESHXFM8/ki1xF0X0XRaTiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W7406CGxRH4XjuZ5ZmtlUweX7vjPwiqIDzHO5Ow0qPrhVVm1QNsHadKyb6tYG62vX
	 oxdJI4WIbAczDkTLFD9vI1syNm9AYU0F3ijNO9/ux7OGh9B5vDzaHIHzUfYoIWUdF+
	 6bJj8sxtZBR1/Y8H5v0U2gcHcc2Fd/SuhULYFHiYKRZm/OFc6gvs9iIYx2fCPqT5hd
	 1NjJ0pBL6C8Ops8GzjTBJjGYA5gpaMWp47GBoCJXz3goR7PPlSbKRkSMs0iThliOUY
	 2Mkyl24eJreQBf0W400CzUD+3A0zhMWdT25xIfSv3bFbMV8FxIba2Wm3Jv+x3yOr7p
	 e4vDsotenAIkA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] selftests/damon: add support for 32-bit systems
Date: Sat, 12 Dec 2026 09:06:20 -0800
Message-ID: <20261212170620.159667-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212083126.596414-1-lienze@kylinos.cn>
References: 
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

Hello Enze,

On Sat, 12 Dec 2026 16:31:24 +0800 Enze Li <lienze@kylinos.cn> wrote:

> The 32-bit overflow fix series [1] needs to be validated on a 32-bit
> system.  While reviewing that series and preparing the DAMON selftests
> for that run, I found the tests fail to start at all on 32-bit systems:
> the size and age maximums are written to sysfs as 2**64 - 1, which
> kstrtoul() rejects with -ERANGE.  kdamonds fails to start and the tests
> exit.

Thank you for finding and fixing the issues.

> 
> Make the selftests work on 32-bit systems.  Patch 1 derives the default
> size maximum from the native pointer width in _damon_sysfs.py; patch 2
> uses the same helper for the age maximum in three callers.
> 
> [1] https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/
> 
> Enze Li (2):
>   selftests/damon/_damon_sysfs: support 32-bit systems for size range
>   selftests/damon: support 32-bit systems for access pattern age

Looks good overall but I left a few comments for minor things.  Please address
those.


Thanks,
SJ

[...]
