Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094885;
	b=BVDd3dgE3OGiqE2SGY62M23d1aCxgRBjhPtQPJ4pOBMHy5G/TmLgZ/JIfLQ7j/BDdENr
	 enrF/vzY87krLDPeSkvp+tVxkDQx0tnSzrUx9clcCGLOuwOoQ2RZ4lZWvR7VehUjkMjsA
	 DaaO9595CJLegeYKnbGAuGmT6gEgI2YutqIHi4o/uTBIHCGiddpBoCDX1D0RvFTfP36yD
	 strtMmKaJeYi2ZK8ZcKGA7ozT5tVlBHK4N99jKo51wAJrJZ43iiF7Pcm/WJF9q9o+82Qv
	 fMbcXW/7LVmZMysYXRnYOdfUXMU7CsVkJZsT+oVMhxJdErOsSmWkRTa2VC+rzpP5OWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094885;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hthAnx7M2NowGEh7gpmasxRG3PwAhSiQPVS0pIahEJQ=;
	b=lbErxO+h/02pvONb2RN1LLsGIGmVjdKMBe4zSzHqTEfY7+EXFl1bOWW3mNLN2FzXuj+u
	 J3dELfdg6LleXiSCZ89EksQssrrXUaM44EYlZZc4Mp2HUbT13oHki9EkK4Cr5ORvuh983
	 j4VPU35kPZnAhTxa+mm/b+PXeVodlbs9rjhYDwLnoLvRzDl0MSnxwrlU+zOYwDym5mDHI
	 qfHKx8B2KQeBpaZk6fZhdzBBqwEdgurIfH21vc7QHp8w7y9+ccim8qNYvNJzBKq53PlO/
	 FSy6/ksv/opA4mct67zRwxuX0xz1DL138Ro3f1lvx3PYsK9VLZgPW24eNlPFSvpsyDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRi1fhFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD0C606A32C;
	Sat, 12 Dec 2026 17:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRi1fhFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28CA91F01566;
	Sat, 12 Dec 2026 17:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094885;
	bh=hthAnx7M2NowGEh7gpmasxRG3PwAhSiQPVS0pIahEJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lRi1fhFDF6T2J21R+JX/PT8MPHYg5C5SlMKC53peUa2rH2SzDNsrE+IA6KHlvVWB7
	 3XjqQz1LRv/v28++6eHNUlKiF7wFJb6Nr4qNee0uLSih98oBDa3aMSry+LJdAXBX7B
	 EBK0qrm37aO5kvg4WnxrlSQGc/MHwPNXGOwr2YkRdFGi0pDiy7+mWcNVRSpxzzB0B8
	 Q6QA0cJ83f695mXnEVeXYfO2QmLKM6NtnfnaFcAXc5LhRAdjjQugD4DjmAj3VW/HeF
	 anh5d8tB+iv4h4weQUbtCDbl6zh3MUtaMkdrkR4gMnSQnQ8SILbUD+ulZmrToovYoc
	 9FGHI7mkwneVA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/damon: support 32-bit systems for access pattern age
Date: Sat, 12 Dec 2026 09:01:17 -0800
Message-ID: <20261212170118.159346-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212083126.596414-3-lienze@kylinos.cn>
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

On Sat, 12 Dec 2026 16:31:26 +0800 Enze Li <lienze@kylinos.cn> wrote:

> sysfs_update_schemes_tried_regions_wss_estimation.py, damos_quota.py
> and damos_apply_interval.py set the age maximum to 2**64 - 1, which hits
> the same -ERANGE from kstrtoul() on 32-bit systems.

Good catch, thank you for sharing this, Enze.

> 
> Use _damon_sysfs.native_bit_width for the age maximum, as done for the
> size maximum.
> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
>  tools/testing/selftests/damon/damos_apply_interval.py       | 6 ++++--
>  tools/testing/selftests/damon/damos_quota.py                | 3 ++-
>  .../sysfs_update_schemes_tried_regions_wss_estimation.py    | 3 ++-
>  3 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
> index 0ad110be0fb9..b8f0c065abb2 100755
> --- a/tools/testing/selftests/damon/damos_apply_interval.py
> +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> @@ -23,14 +23,16 @@ def main():
>                      _damon_sysfs.Damos(
>                          access_pattern=_damon_sysfs.DamosAccessPattern(
>                              # >= 25% access rate, >= 200ms age
> -                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
> +                            nr_accesses=[5, 20],
> +                            age=[2, 2**_damon_sysfs.native_bit_width - 1]),

What we need is ULONG_MAX.  Could we define ulong_max as
ctypes.c_ulong(-1).value in _damon_sysfs and reuse it here?

Same comment for other changes below.

FYI, damos_access_pattern->max_age_region is 'unsigned int'.  So technically
speaking, we should set this as UINT_MAX.  But the sysfs file do receive
'unsigned long'.  If we set it ULONG_MAX, ->max_age_region will simply casted
and be UINT_MAX.  Hence, this is fine in my opinion.


Thanks,
SJ

[...]
