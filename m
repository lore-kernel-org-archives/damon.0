Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583176;
	b=qKoQcj98nyXgSC8ncRAZ9/qu9m58s7xRiPcDtv8C8XRShgNyMlpBVop6D8VDWEXKYUko
	 ornqEWqq4D+h0USZg2gAFNqePdoQ7c3L2oM+lMJZnNTWyCouaME5zEzqtm1xIkaqtLhRY
	 +pUH25zXMnkZbs58VfOuQuenBbGNqJBzF4ryJbVMgYSsB84q8VhvjkRxGLNo71X7BX1hI
	 cBXqL+YQfz+JYisedTfLknyLQ5NC7s22NsmVQrMPO7E4f6n3ZedGAmXkzne5GOvTQzbCz
	 OH40mOvK14TJccVTLLwSZ/q85vZVtHiY2WaCn4b5AFwnrWn9yOBvSFr4St9+vmBB9PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WPcP6GOtQEk/P2/wXIMoMXqgTn8jEDwXSnhOiWnJChg=;
	b=GgaUja/umaDcaUQtR3GUNOte35UnhCVS7qW8TDFhY6t03rPU1LVK1EqVThMkXkOyhTQ2
	 K5ydh8hNiTD3UxPppxysXgIwydEtIsaw3Xisg+l/dUxuq9g97MU3lpfLaYf5vny4ZfJhI
	 sm7aCkL8jPpQuemU7MwlwMErkEM3ZgZQMHzRI5BNlxjGX1/jdnjrwlXuM5NVkaJImTDOK
	 wY4ExuY4Fh2c1iGFTdc7uab9jGUfkBTNM4+0WvZLQbHdKVOeJtmBW9vn8YquGXOV+aEQO
	 QCYYV2lIldDSiSs+xj/LgtrbfmW6Lfki5OEYborlA205mXvK5zVo0GGHFRSFxu+L27Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrcvLk1u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B4C606A324;
	Sun,  6 Dec 2026 18:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrcvLk1u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A4D21F0092B;
	Sun,  6 Dec 2026 18:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583175;
	bh=WPcP6GOtQEk/P2/wXIMoMXqgTn8jEDwXSnhOiWnJChg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GrcvLk1uBg1yt5SP6PCQ0c9DM7M9kiChUbQ6a2EoL30iVKzlUn7Ir3WHPsC1YQHCh
	 TOFI2KPOPPjDHFfHJU17nSsLyU6zu04AV+pLbgu5KWTnYzpdre2Xb4RGTrHS2fdniy
	 1WUexeuTXS8oSZ144YUg16fLLD8qPPesH+NgYym1rZeYYuCMYw7bawPO+85QNw450E
	 h0XbrLnKEJX3OxReQDofqNc7jXxDrfCoMF7F3TCM/u7vLQJ1/64ftPFZbrRu03sRXP
	 Ugg7zjiKvc/1E/65PLm9cQDD+0XgpvNXpGmfNyNv3ZRC5TbqgzHVtpK+sucYqZOSDP
	 5JJCQiQkZSojg==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Sun,  6 Dec 2026 10:52:48 -0800
Message-ID: <20261206185248.86941-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206095226.310682-2-lienze@kylinos.cn>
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

On Sun,  6 Dec 2026 17:52:25 +0800 Enze Li <lienze@kylinos.cn> wrote:

> If access_memory exits immediately, wss_collected is empty and the
> percentile check at the end crashes with:
> 
>     IndexError: list index out of range

Crashing is bad.  Thank you for finding and sharing this issue.

> 
> Check proc.poll() after the loop and fail with the child's return code
> instead.

I think it should skip, instead of fail.  Also, even though the access_memory
exit early, enough amount of snapshots might already be collected.  Failing or
skipping without checking how much snapshots are really collected makes no
sense to me.  Why don't you check length of the collected snapshots instead?

Maybe we can skip if len(wss_collected) < 40.

> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Should we add Fixes: and Cc: stable@ ?

> ---
>  .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
> index 36e7ae5f826d..4d81d4245b0c 100755
> --- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
> +++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
> @@ -39,6 +39,14 @@ def pass_wss_estimation(sz_region):
>  
>          wss_collected.append(
>                  kdamonds.kdamonds[0].contexts[0].schemes[0].tried_bytes)
> +
> +    if proc.poll() is not None:
> +        print('access_memory terminated early: %d' % proc.returncode)
> +        err = kdamonds.kdamonds[0].stop()

You could use kdamonds.stop() instead.


Thanks,
SJ

[...]
