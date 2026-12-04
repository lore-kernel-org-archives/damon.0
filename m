Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398288;
	b=nrfy3MMqjRG9ce9BGMIVFhx6rIq76TTphewxNjytT8PuzLaYf5kQ2YL0PdmdIeXYKAi6
	 oioiTk2KkkpF4swpShNy4la9rNQA1b2wFdaMImxBlOicv/XL8uXZcgMFgRIbl4iOwwEr6
	 /krSYoy438uj1mx8z3y0YyBglBFOYl/OmtC1cWsPdT1nT2yLiHylXl1JLbv2f838VagGI
	 mo5AmBS1Z3yOAMCS0qeqsJs4y/ccu2nb6l4+9XfTMk8CHVVWwmwXLQe7iGqx2zoVMbxlt
	 gESXIPkfvrcQy7mWywLgVCyr9psmuGjgrrJ7TVNuPfPdjEK2asETkO85yWo9pxoP9vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T63TRVkZWjIwIqzuGyfhpGqBTPjQlYzzbZlQUOZ1P+Y=;
	b=vcy87WYxAvziWShTrZ2kxxDj0IRj4jRIPyISU1YgOkKCIuFbSxAet+0w6B3Gspj262b9
	 IeCLgC/42tY1rcSTZtnzV3GCjj5W+h+kBkHxe4wH0w0IlMsWOLvk7iaNnIC2CdpQHrIhh
	 FD8RxAq9L0LiC+6i38Y57rKjZhtHK51+ZLmw+wsf45NhR3HktPNy8TAb+YPl1JXR7ei4d
	 x29tCxUqv1p+UOGCMdmyoC/m8voEpzmehXOZAtjpdwJLH3fYJVw0NjgNYm+eaCSLOh5Jc
	 LKFJcLgW4cbbhp41m/Y0FagIXkNl5GTj47ckRNAG6gobf8ADuJmP6lU0Va3diBhut6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtDJWcWE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC33606A333
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 15:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtDJWcWE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86F4F1F000C2;
	Fri,  4 Dec 2026 15:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398287;
	bh=T63TRVkZWjIwIqzuGyfhpGqBTPjQlYzzbZlQUOZ1P+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CtDJWcWEP3IwqyqYTlVTXIcI96hrzJcwGb3i6yWzIRrT0yaMr8L0b9Hmhr3lJE8nU
	 OJWm+2SEopCrtQWXSgOxuR7ydp5bDjOTu60sHEGn1xekqSJqu7hk1Aw2zYW1m8w1Hu
	 12igd5Ieds1Uc8CsPjDL7NZpILaWSjO8FiV5WLwB50iShvdNgsHXZmcsK/BGDoaT6j
	 vmejUYbid/QpZ08oiuvY1M3gGxHMLoC/jVQzx9qajh1zwQfGvj+D3BUcyjIbG/ldmr
	 kqMUleinXm7cMEiR7WGL1gRBWZmlXhYEIgzeCFzUcnXTFj15F6IEJ24TKV4ZPaXCmv
	 /AizMN1rFBjKA==
From: SJ Park <sj@kernel.org>
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] selftests/damon/sysfs.sh: fix typos in test messages
Date: Fri,  4 Dec 2026 07:31:20 -0800
Message-ID: <20261204153120.583277-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CADE88ABCCD135D3+20261204080240.374858-1-zhaozhengzhuo@uniontech.com>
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

On Fri,  4 Dec 2026 16:02:39 +0800 zhaozhengzhuo <zhaozhengzhuo@uniontech.com> wrote:

> Fix typos in the DAMON sysfs selftest failure messages:
> 
>   "invlid"   -> "invalid"
>   "uinvalid" -> "invalid"
> 
> These strings are only printed when a test fails, but they are
> user-visible, and the same function already uses "invalid input"
> for the producer_state test.
> 
> No functional change.
> 
> Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports")

checkpatch warns here:

"""
WARNING: Please use correct Fixes: style 'Fixes: <12+ chars of sha1> ("<title line>")' - ie: 'Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports/")'
#18:
Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports")
"""

> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

Other than the above,

Reviewed-by: SJ Park <sj@kernel.org>

I fixed the above Fixes: line and applied this patch to damon/next [1] tree.  I
will repost it soon (~1 week) as an mm.git merge request.  So, no action from
your side is needed for now.

[1] https://origin.kernel.org/doc/html/latest/mm/damon/maintainer-profile.html#scm-trees


Thanks,
SJ

[...]
