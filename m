Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797698;
	b=DDxfOKegJY7Lzdu599wwSsyFL3t0puW/r5NcI8ArWz9Ua+PCUumyoRENL27bJf8mB7ao
	 EX41ehyi2wKnLGW7mHCyZU7ykngluCXwTtWYDcAkYTTAe1v2h2iLYq7N1ti2JaWGTUwnI
	 SZD6pJp6AahleYPt83OYOCVJzc0bfQ6VQlvxUfwwfsW/8lS1ggT99Sl4b6lUSBm+oNBrU
	 Gg9iyMrvV9GzjqEtfskkwO0RQcOcvu8qqPUId6q8mUjbtUpedYHf/kq9qB/KFGkQG15t9
	 9x5uC/dCLKhvzoltRqkdaj22h5exIXDXTpqLGiU7jbQhIaAqetzQug5c2uWlFcaIs5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797698;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6W7GIvT4YPw6fTa3YYh90lURv3teONnLKUPcMkaJrxo=;
	b=l1h2rtTN8WDm2nabOFobE6QR7JK1yjP+bWX20VvPjJGpFinD/2gEJanxf66OvrPaAxEL
	 SkTVfxQASgpi3arSqtI7Qf8lYBTLUox+X4JXKx6mg1Bx5y18VZP/m1CcM35XGQp5zB9vv
	 q1gV7I9q7aUmYvUzHyQp4z1NAe6WVxscfJiAffUQQXxJeVwGatmEETEHCCc3dV9ut34Tw
	 ECcQ5e1HDdkPJmEB3sXbTtYSqEaLLCBdHmPguIbNefLPRigFc4G8s924Tcf8uQDK7PKRn
	 rTQ4xqXqTOYCfKSpcT6JjJIUGSNBl0Mw1SkD80epvdZJgwRTEuJDsvrs/dqhBmfZPGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRnkRAnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2B2606A31D;
	Wed,  9 Dec 2026 06:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRnkRAnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94AED1F00936;
	Wed,  9 Dec 2026 06:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797698;
	bh=6W7GIvT4YPw6fTa3YYh90lURv3teONnLKUPcMkaJrxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FRnkRAnHtpd1kZfgs2xcFDVBQqgnBdRHKEf/qDmuuLuKgnpCpqIlJEDa6yak9vIgJ
	 PDod6YwWd24CBiEv7VZZvPX4Yt26XQh7sNMXznbSKOiMFcCkjIwUdOON1DYSgnfwro
	 jXZPtNgtiVVnvDeZntveT60Tzrg09J2121F05oy1p0/jfXmdPMnFB6duO+RxbbJEfm
	 fMaYbWrMfcj9Gc6WEUyfyftEE7WtcWWhikxydlz12QSahoSHTe3TWJuUCH8huI/0MM
	 czQ9kbf5BVF96njJSSA67zW8Zk45fP5JkZZ2nB2uh2FlburykIgG15AquBf6p2CoaV
	 4UNJ9wbWJsU2w==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Tue,  8 Dec 2026 22:28:04 -0800
Message-ID: <20261209062805.92250-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209054944.88433-1-ravis.opensrc@gmail.com>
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

Hi Ravi,

On Tue,  8 Dec 2026 21:49:44 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

[...]
> - SJ: your plan leaves AMD IBS, Intel PEBS and ARM SPE to milestone
>   3 [5]. The user-report series [7] has now landed in mm-unstable.
>   Your guidance would help us plan: should the hardware sampler
>   work (CHMU, IBS, PEBS and SPE) wait for milestone 1 to land, or
>   continue in parallel?

Thank you for giving me a chance to clarify this, Ravi.

For people who might not familiar with the ongoing roadmap, let me briefly
summarize the roadmap plan and the status first.  We plan to extend DAMON for
primitives other than page table Accessed-bits, such as AMD IBS, with three
milestones.

The first two milestones are for developing an infrastructure that we can
commonly use for non Accessed-bit features based extension.  In addition to the
infrastructure, it will also provide an example of non-accessed bit based
extension.  I'm working on the implementation of the first two milestones.  The
community is providing feedback and reviews of the patches.

We already completed the milestone 1, and I'm currently working on the
milestone 2 implementation.  User-report series that Ravi has mentioned above
is a part of milestone 2.  I'd call it milestone 1.5.  As also Ravi mentioned,
it is already in mm.git, so I consider milestone 1.5 is nearly done.  I'm
doing the remaining milestone 2 implementation.  Once it is done (ETA:
LSFMMBPF'27), we can start milestone 3.

Milestone 3 is for continued and parallel work for the extensions.  We put it
after the milestone 2 because we believe the milestone 2 will deliver a common
infrastructure for the extensions, with an example of its usage.

So I'd suggest you to continue prototyping and RFC implementations of the
extensions for you, without waiting for milestone 2, as needed.  Nonetheless
I'd suggest to develope non-RFC versions after milestone 2, on top of the
infrastructure that will be delivered by the milestone 2.

Of course plans and schedules can always be adapted as needed.

Please feel free to ask questions and add comments.

> 
> Thanks,
> Ravi
> 
> [1] https://lore.kernel.org/linux-cxl/20241121101845.1815660-1-Jonathan.Cameron@huawei.com/
> [2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/
> [3] https://lore.kernel.org/linux-perf-users/20261009160010.1829642-1-kunwu.chan@gmail.com/
> [4] https://github.com/ravis-opensrc/CXL-CHMU
> [5] https://lore.kernel.org/20261115205305.99823-1-sj@kernel.org/
> [6] https://lore.kernel.org/damon/20260816142222.689624-1-kunwu.chan@linux.dev/
> [7] https://lore.kernel.org/20261124153636.91854-1-sj@kernel.org/


Thanks,
SJ
