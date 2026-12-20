Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797803072;
	b=qLjUXjh04TwTNoRoypu6LK9AnrMB0iDBAwzOG5nXpOqXz+mUgYn6Mv4m7Btm8wU79k9A
	 3QbP7BcknKLOinCX5PchIy3O00jja8sbb9B08mSt1r99VB5c/c5yBZfubT4dG4r+IxOgw
	 QHYdOB9ZYOSHbHuBb016x+B1Mtvw29cKxmY2HtFKTevfTYk2/cnGi4t193Y7UqbTceVzW
	 uodCEgtZitij7qFbYfxBLOGfUh57QYY0nU+gBHfxk1S5CCCsyOFGtdF8IJxBeyoNmx0nf
	 Vc73UCaFBeGpKeDe4QQqG0pYy2ixHB19Tnea2ZcNhsBnzuGz6InOybavJIX6Bzy+VgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797803072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nxR9g2KTq326tHIYtWFb+G+qhyJvGe7qtLQLoCar/+k=;
	b=fmPhxCcajKwQl6BnrX3uEH2zuZM5ksirwlxvPDM210lwo3+9A6jAXk0p3OLWdeFgt27r
	 7CJ2tVKI+8Bjf5gnp9QOUdiupwOJFVxXpff350cZWQoq25IUAT2rYG1zCXSXnlbcD/lFa
	 /zlupQbHnLpcJP0NcdDbsJalwvK46cKiXJQ6E0KXPiAzjc6qwOEDdbsYo6ume15vvMaPz
	 oRZf0vk500dwcfyDVFVBVujtJe6pQVejQ5NA1AV2elB/0BZePGlvl6cTBEnPZiTRTecHC
	 CY1MuDBvlW6hLsYlyNpFf1vl8ViTDOuTRPKOrlvZHvhhWtkagLtPlIohOXgDmwxRPCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi4IJp4u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA64606A31A;
	Sun, 20 Dec 2026 21:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi4IJp4u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE19B1F000D9;
	Sun, 20 Dec 2026 21:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797803072;
	bh=nxR9g2KTq326tHIYtWFb+G+qhyJvGe7qtLQLoCar/+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fi4IJp4uCyjWdduk6BQQoxakVY4X94x48aXIdAl2miLi1uBoKkOi2gWmGBRA2SUDF
	 qNPeKk+YoG6yNfQmlGXN46oas9LVmZvsMuOYejcDttwjLUXBxHiiDzup06fnb1TwZ+
	 dmmGhHnrDByCyqrJNsLN4DbvYUkegb27lMLIgSRhHasLnFW/kqG+0ahhpemSWLwPy0
	 pEMUKiKhviX5AsMChZwLw/lSYCqploYgnlDl/YiGmkjZjDNDW91gofg6SxvnEA/Zec
	 QhcZFgQKS4R2t04Lrr2pOwEIMbSRdOl/x+ZZ0RJ5I0sviedBi5DD1cDh4BZtL5fDE/
	 PMjhjUVoKJyKg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
Date: Sun, 20 Dec 2026 13:44:24 -0800
Message-ID: <20261220214424.111042-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193709.65224-1-ravis.opensrc@gmail.com>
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

Hello Ravi,

On Sun, 20 Dec 2026 11:37:09 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> With the temporal goal tuner, the effective size quota only tells
> whether a quota goal is met.  It does not tell how close the goal's
> current value is to its target value.  User-space tools that adjust
> goals at runtime need that to know whether a change has settled, and
> the live current value of a DAMON-measured metric such as
> node_eligible_mem_bp is not read back through sysfs;
> goals/<G>/current_value only stages user_input values.
> 
> Add a tracepoint emitted for each quota-goal evaluation, carrying
> context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), and the
> goal's current_value.  The current value is the one used for the score,
> after complement handling.  context_idx is zero, as for the other DAMOS
> tracepoints.  The indices let user-space tools associate the value with
> the goal configuration they supplied.
> 
> Document the tracepoint in the usage guide,
> including its fields and current_value units.
> 
> Suggested-by: SJ Park <sj@kernel.org>
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
> Changes from v2:
> - Drop metric, target_value, nid and memcg_id. Keep the
>   context, scheme and goal indices and current_value; users
>   know the dropped values from their settings.
> - Use trace_call__damos_quota_goal() under the enabled check,
>   as Steven Rostedt suggested.
> - Drop the redundant comment and wrap TP_printk.

Thank you for continuing the revisioning.

From the next time, please do following though.

- Post a new version as a new thread, instead of a reply to the previous
  version thread.
- Take time (~1 day) before posting a new version after the last message on the
  previous version thread.
- Add full changelog for whole versions.

>  Documentation/admin-guide/mm/damon/usage.rst | 37 +++++++++++++++++---
>  include/trace/events/damon.h                 | 26 ++++++++++++++
>  mm/damon/core.c                              | 19 ++++++++++
>  3 files changed, 77 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation/admin-guide/mm/damon/usage.rst
> index 3258139dc1a9..7a906c3d28b5 100644
> --- a/Documentation/admin-guide/mm/damon/usage.rst
> +++ b/Documentation/admin-guide/mm/damon/usage.rst
> @@ -1077,8 +1077,9 @@ Tracepoints for Monitoring Results
>  Users can get the monitoring results via the :ref:`tried_regions
>  <sysfs_schemes_tried_regions>`.  The interface is useful for getting a
>  snapshot, but it could be inefficient for fully recording all the monitoring
> -results.  For the purpose, two trace points, namely ``damon:damon_aggregated``
> -and ``damon:damos_before_apply``, are provided.  ``damon:damon_aggregated``
> +results.  For the purpose, trace points such as
> +``damon:damon_aggregated`` and ``damon:damos_before_apply`` are
> +provided.  ``damon:damon_aggregated``
>  provides the whole monitoring results, while ``damon:damos_before_apply``
>  provides the monitoring results for regions that each DAMON-based Operation
>  Scheme (:ref:`DAMOS <damon_design_damos>`) is gonna be applied.  Hence,
> @@ -1091,9 +1092,7 @@ While the monitoring is turned on, you could record the tracepoint events and
>  show results using tracepoint supporting tools like ``perf``.  For example::
>  
>      # echo on > kdamonds/0/state
> -    # perf record -e damon:damon_aggregated &
> -    # sleep 5
> -    # kill -9 $(pidof perf)
> +    # perf record -a -e damon:damon_aggregated -- sleep 5
>      # echo off > kdamonds/0/state
>      # perf script
>      kdamond.0 46568 [027] 79357.842179: damon:damon_aggregated: target_id=0 nr_regions=11 122509119488-135708762112: 0 864

Looks like the above changes are not really needed?

> @@ -1123,3 +1122,31 @@ fields are as usual.  It shows the index of the DAMON context (``ctx_idx=X``)
>  of the scheme in the list of the contexts of the context's kdamond, the index
>  of the scheme (``scheme_idx=X``) in the list of the schemes of the context, in
>  addition to the output of ``damon_aggregated`` tracepoint.
> +
> +Another tracepoint, ``damon:damos_quota_goal``, reports quota
> +goal evaluation for schemes with automatic quota tuning
> +goals. It is emitted once per goal each time the scheme's
> +quota score is evaluated, for example::
> +
> +    # perf record -a -e damon:damos_quota_goal -- sleep 5
> +    # perf script
> +    kdamond.0 46568 [027] 79357.842179: damon:damos_quota_goal: ctx_idx=0 scheme_idx=0 goal_idx=0 current_value=5731
> +    [...]
> +
> +``ctx_idx`` is the index of the DAMON context (currently
> +always 0), ``scheme_idx`` is the index of the scheme in the
> +context, and

ctx_idx and scheme_idx are explained on damos_before_apply tracepoint
documentation.  I think we can simply say those are same to those of
damos_before_apply.

> ``goal_idx`` is the index of the goal in the
> +scheme, matching the ``goals/<G>`` sysfs directory the goal
> +was configured through. ``current_value`` is the goal's
> +current value as used for the score, after complement
> +handling, in the units of the goal's metric: basis points
> +for the ``*_bp`` metrics, microseconds for
> +``some_mem_psi_us``, and the user-supplied unit for
> +``user_input``. Comparing ``current_value`` with the
> +goal's configured ``target_value`` over time shows how
> +close the goal is to its target and whether a runtime
> +change to the goal has settled, which the effective quota
> +alone does not show. In particular, the live current value
> +of a DAMON-measured metric such as ``node_eligible_mem_bp``
> +is not read back through sysfs; ``goals/<G>/current_value``
> +only stages ``user_input`` values.

It feels like too much details, and sentences are bit long.  What about
something like below?

    ``ctx_idx`` and `scheme_idx`` are same to those for the
    ``damos_before_apply``.  ``goal_idx`` is the index of the goal.
    ``current_value`` is the goal's current metric value.

Remaining parts look good to me.


Thanks,
SJ

[...]
