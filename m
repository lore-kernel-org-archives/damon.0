Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872356;
	b=jdSZHrdUh0DfcRfdFQlVHJOTU+sUVuEpt0bSF0ISnTzUqbgsSBJWr+zGuZ1oAc3I0uDv
	 NA0b6qpPwsocma8wjDnlEN3j/hMbfEaTOGUsX6eXbTh6pbMmwU3VRv/z6D+dhItQaVuuW
	 m4EQEBm9svqBq0DkODxfaB1/fTRiEsr+rvJoSgSLguebWACPbOMGh0JwmKFTdXQNq2vuE
	 FVxzSjC19v+kLYUTQNsWiu/dyEhQi9wQ5Qw0wsFbzdPCuS8Q8wa7Zlb+GKmGHpQ6fHlkT
	 i9x3msPQxNSbgp9fB9daaX6aEKw10noMdly6YE/s5nhGcyUA83TkFeXaAJm0BKh/Xnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FyZlhAEuRIMhWm8bvVo0CnEYIuUulpIHFMO6V3gszQA=;
	b=KJDnqIkbwT3vem7g+5kRoQf925rk+Oe7fvBDzKfmIgl3ay7nM6nxiPiZ+JTTtG9G2iMS
	 qyxXl5dqPCyJrYRmZY5x/Wu7EUN14XJmftSx6vQU0Xt9IxT3tnV4YePaqgHWyC2s6mmmu
	 RjjP+JTfP82piLRAt4HMJc7yuVijGKck90YqmIbxM6bUkgXiHElbD4J8Ogbs3zGkky2Oz
	 iWH2/nofGnwQM0d4MS2oqTlY3wEMe/IRDUho9oq7xkbn8L+sdN/SRsrcv6RuEhRclIrYW
	 ke5IZq/zmuDLzCXrXW92Lw1yjyUGhZ44QlAIm13+C7kwVj5FUUL4vvt0eHw532k6/hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9Hp3xbb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A92C606A31A;
	Thu, 10 Dec 2026 03:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9Hp3xbb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CCD81F0092B;
	Thu, 10 Dec 2026 03:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872356;
	bh=FyZlhAEuRIMhWm8bvVo0CnEYIuUulpIHFMO6V3gszQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S9Hp3xbb1KQGQ/M69dWfVL1MoSI+QPjRUOq/pmJmjm63pAEnHb24Fuc8soOpy97mj
	 Jtaj3qZt2rz9OhOl76+rmHJT0NlgI06MYnrOMnV9xyJ0C257oQk4jBKS6A2XBvQSz+
	 OZHnSCbexU8IvYMjXmWjRWPI6Uz+ZBzKdLKpOm/UKZ3IjOTPRS8X15SutUF5vhyJV9
	 ao+rhCUQ0jKsSYT9++TNUA89GTmWXRMzO+hoQH3usAqXVoUn7XdNC3dU0i77W2+nqz
	 RUcCWQCN5pul9TB18qfhd001xIy9x6zXPcDEuhZC4Bv7BRosJxb1sEb5geMFS0wB4z
	 vpIGhHjoa5how==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Wed,  9 Dec 2026 19:12:28 -0800
Message-ID: <20261210031229.95212-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210021206.112209-2-lienze@kylinos.cn>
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

On Thu, 10 Dec 2026 10:12:05 +0800 Enze Li <lienze@kylinos.cn> wrote:

> If access_memory exits immediately, wss_collected is empty and the
> percentile check at the end crashes with:
> 
>     IndexError: list index out of range
> 
> Skip instead of fail when fewer than 40 snapshots were collected, since
> an early exit of access_memory in repeat mode is most likely an
> environment issue such as an OOM kill, not a DAMON failure.

Looks good to me.

> 
> Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_tried_regions sysfs command")
> Cc: stable@vger.kernel.org
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
