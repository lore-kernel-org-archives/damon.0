Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866144;
	b=Dh5FDruHGTVUEQoS288Nq8qUr/4T0Hd+2oh4hb1YVSfOQ9z34Y19N+39N37wJqzd+WhQ
	 KLDIlRyMyPkq4Crrxw+PjKFhiMJuqycQSQyw0DqBfaNCDEpKAIOSwqB1hupJceQaN05Y+
	 LsdSJtx5aJIq1gQCuaAgE4QL8JGMK2n5iNb9lb9ZEy7zJL4H63kkStW4o02kguumWQejC
	 CCtN7hzRGvI4B4aEGGzn0r/BnhzgsxoCbEZF6Fn3Prie0zG3lGIObGWLiHijipshZR2CW
	 SW0LOLLAd1skazNsgalQ5JvbkoucxzwS9xjPk/8p3KEY2TOV+6/2ED3QRZdJf2zmLyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
	b=SPvQEeZurQREbs7p5tmeFcQgPov0U5DeCwjyq1WaHEWN8eAnpy4B3SwHLkpUmn8juozi
	 tdx9CEEmK0BGX8f7qkmgMCNHScsMpzw8vY39/nckXCi2zLzFU769TNjZWlWkC6rDfJtf0
	 kDF48lV/XHboWTcAANPj3R2rY1CXcYPVR2cPTUIKeO7AhHBrHtcDSHlxh3HUKWfhgyun/
	 +m2algritsKfoiXXHUAtWds7GlbOzEYbRgrXm6UoySvesU4N7+ZEhszHa3bPO+FhBGt21
	 ku6fhpRLq2HosABzLa4vzxmg9eRxkfGp3mJ1XwpzU1HYlUnXnI9IXAzccIrjWhjbeZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvIAJvba;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F317E606A336
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 15:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F317E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvIAJvba
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso2750695e9.0
        for <damon@lists.linux.dev>; Mon, 21 Dec 2026 07:15:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797866141; cv=none;
        d=google.com; s=arc-20260327;
        b=GyLy35sVuHzvhWlPTnAhQosFWzIAHQ1StYvQLifEEBOdvKD6/cEaOcy5TNwTQpHHwR
         PRH53S+8N0Pa6e4pANnTFD0bQYDTiwEmVCSE1WWTqMlch92AWMzit73BAcifgkUFx3z6
         IwXyfnH4SXAKQ1CwNcqc15AdS6/Z8Axjm83dYugpI/ekWCOGLYwn6aHWpoxCWHsrWJU2
         wtyQSPSsOs8aP+hG/cvUMTT5C9twaDDnKcjumvq0wjaKzZN53+xuWZ07Hb8StV2nLJhl
         t6IuO6moBcYXDpTklOBdGHHlYwEY8TlkvyXf3xWD9ZET0X2pIjsDJJQarnxAGphqln1G
         ip2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
        fh=kIcq/3hxNZX7UbIkhGy87MFhhm+Y4IqKEZi0b7gcdWk=;
        b=sASV/SuDu7tcEP/52qvOlfMQHPj+6pF3stC+/UpzMYv5DD/GVkO5C08VN4+5aXHNz+
         Pp9EhrGxjL83sBounTBq7cVb7yEZs1LoL866TMOBpMPQKDnXVYp1N7R9gDdYr7dzAWM2
         l0rv6a03fi6b/AfpUxlhzWffiMlBwpSyBgXFqTp8DZo1tc5mD1k+GV3z2BC7WJaYMP3z
         TmNbbVKn0WJoQ8W1plIBJtgQG5VABzMVj9oaoyAj6RzcDJpNVMuzFhzYi5O+vOQfzVGq
         USgsvRf6uISPpCD4UUMo84O86A0s4GCVo5o9GiNMNpU3sX8gyyYxzz2o7eCK7Fi0VnvB
         AMbA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797866141; x=1798470941; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
        b=cvIAJvbacYu2hN78n18nEl97hoKAqLy8kNHysL7Vc24yddewT5XGXEHiB9Khv+YOmR
         cR5Rwqmo3hnpgXvpSot+jn+MYTv0CMZff/e73/PK81GNah512fLWf8SvoTRhod4q8fdC
         tCf5ADciI2AoeOj5Om/TO7Mz1qiNjtmkSwvDREIz4PaVQFNdlY+kJG25q4bw5f1KmaAa
         GoIIRswJvKda+3QHw9rWSWU/4AGXmh5lUD1dCQ766dH94yXIeMpEGeIMLcdoeuXUtrRT
         vG7ZWx0P7DA+B55tERD7JBPxJ1Q0ZOkupLCOpk4twUqDlLZkZfqRtf+TG9aBuPtyoiAM
         FoBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866141; x=1798470941;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
        b=f8PaLzANhiITXgbmWwub1POSGgikRbaJ1KRUtLVerrbzbRt4mBahTi4FLFxpwSWnZh
         zRMFeXXg2m6SdxK4C95t5W9IJ2ADLkIjUlRjP1gMnPWWZW2uEsLQQODTUPNMMIqCGGcn
         /xFn3KjKbD4IeWdwiJ1A0p6uLaxtYo9qg+HWZbhwQfVRGER5BbcEP6vFo6m3ZpOy6Dsv
         0WuQSi/HFvSafTcMEg8VCz3Rqx2EKjK0sghfq55Ee1xJhVZlDZT0ZLvsx9RCa1oMaDZb
         dEhzasdGA7uRA80Dvhp6Fb0mWn5WND5XeA5eR84iLeh0JZ+mtMzfeKQzGDWse/y8RRQc
         +uKw==
X-Forwarded-Encrypted: i=1; AL+hErH59903b/5qCuR73O64iku9aSM/6RuMhShxKhPB0ADoLEIT2uB53TIX4aMMGMrHfZ0nwOLoyA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEM4pbseU1WscATQfzy/YowxWmF2ZWCeJfyYOyaksAQRxoImwyE
	XbVdRc80KIxibo38Po+U+PpikqcXep69O4G6JaeWX1G+v6G1T6zYML7GP5tEH28BtERqLum4+PS
	JgDoIlzqLgGzVnV1k6Xy+suD7rVxByPQ=
X-Gm-Gg: AZFdTZcwODzIGD1LDYmt7kduiX8kkHuacv5Y2DauMiDWR0k5GNkSizOqN4yROdEjk/Y
	T84dHIP/AhzgUwd3dbV7yEPOP27Z5FB04BYKG+zT4zY2qjnEqScaCQXUYHMJ4lZTNKk4PkN4yKy
	uWLG12o4wHBH6gqLt8YtCf5yFWVmAd9aqMU8ZeV6CZ/by+Zf3UlWm1J7gxkmAAgEIG1R00M91qW
	OW/6cMnyB4yptkpNod2iTSFbPuMWBQrQTv2KLdfsMEEqS+Enaxj9nLPm/Biyf166Ybz9Vnw/CrB
	RlwpYfsf94R2jPQssbnoq9f/k2WxwhSh/Z0JNvd6k7kW4KPemIuZnAEf/wspNOBAH8cPASLne46
	Gm+yMwh4s8GbToeI0g65EIVp0+NFK4GRFP9g75ucTF2sKqaP31fV44IVOJ8OyiiaGNIdQMk8pSe
	WlRQ+zFJvqwiKnuj+sBePNIGMc4xnAjg/mTebYbH6Ao6Qhapujq6QO0o8ejjl1rOIrHVCNMm7Rd
	Jg/upvxO2e9PxNjhLfW0GRwLw==
X-Received: by 2002:a05:600c:4ed1:b0:4bd:c706:71c6 with SMTP id
 5b1f17b1804b1-4bdcce28fa0mr5660985e9.7.1797866141067; Mon, 21 Dec 2026
 07:15:41 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217205838.42752-1-ravis.opensrc@gmail.com> <20261220193709.65224-1-ravis.opensrc@gmail.com>
In-Reply-To: <20261220193709.65224-1-ravis.opensrc@gmail.com>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Mon, 21 Dec 2026 23:15:00 +0800
X-Gm-Features: Aa3M54pVEVyjFWNPfjMtfIO9bD_ANQjzLd8AXGTk9DNQSh_B_VWtctjsfGPvn-E
Message-ID: <CAN_Opa8Xy7GbqTttUfL70C2-gTRFAONNTP5ShFUx=+SHVj29pQ@mail.gmail.com>
Subject: Re: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 3:37=E2=80=AFAM Ravi Jonnalagadda
<ravis.opensrc@gmail.com> wrote:
>
> With the temporal goal tuner, the effective size quota only tells
> whether a quota goal is met.  It does not tell how close the goal's
> current value is to its target value.  User-space tools that adjust
> goals at runtime need that to know whether a change has settled, and
> the live current value of a DAMON-measured metric such as
> node_eligible_mem_bp is not read back through sysfs;
> goals/<G>/current_value only stages user_input values.
>

Hi Ravi,

> Add a tracepoint emitted for each quota-goal evaluation, carrying
> context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), and the
> goal's current_value.  The current value is the one used for the score,
> after complement handling.  context_idx is zero, as for the other DAMOS
> tracepoints.  The indices let user-space tools associate the value with
> the goal configuration they supplied.
>

Keeping this consistent with damos_esz and damos_before_apply
makes sense to me. Thanks for addressing my comments on v1.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>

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
>  Documentation/admin-guide/mm/damon/usage.rst | 37 +++++++++++++++++---
>  include/trace/events/damon.h                 | 26 ++++++++++++++
>  mm/damon/core.c                              | 19 ++++++++++
>  3 files changed, 77 insertions(+), 5 deletions(-)
>
> diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation=
/admin-guide/mm/damon/usage.rst
> index 3258139dc1a9..7a906c3d28b5 100644
> --- a/Documentation/admin-guide/mm/damon/usage.rst
> +++ b/Documentation/admin-guide/mm/damon/usage.rst
> @@ -1077,8 +1077,9 @@ Tracepoints for Monitoring Results
>  Users can get the monitoring results via the :ref:`tried_regions
>  <sysfs_schemes_tried_regions>`.  The interface is useful for getting a
>  snapshot, but it could be inefficient for fully recording all the monito=
ring
> -results.  For the purpose, two trace points, namely ``damon:damon_aggreg=
ated``
> -and ``damon:damos_before_apply``, are provided.  ``damon:damon_aggregate=
d``
> +results.  For the purpose, trace points such as
> +``damon:damon_aggregated`` and ``damon:damos_before_apply`` are
> +provided.  ``damon:damon_aggregated``
>  provides the whole monitoring results, while ``damon:damos_before_apply`=
`
>  provides the monitoring results for regions that each DAMON-based Operat=
ion
>  Scheme (:ref:`DAMOS <damon_design_damos>`) is gonna be applied.  Hence,
> @@ -1091,9 +1092,7 @@ While the monitoring is turned on, you could record=
 the tracepoint events and
>  show results using tracepoint supporting tools like ``perf``.  For examp=
le::
>
>      # echo on > kdamonds/0/state
> -    # perf record -e damon:damon_aggregated &
> -    # sleep 5
> -    # kill -9 $(pidof perf)
> +    # perf record -a -e damon:damon_aggregated -- sleep 5
>      # echo off > kdamonds/0/state
>      # perf script
>      kdamond.0 46568 [027] 79357.842179: damon:damon_aggregated: target_i=
d=3D0 nr_regions=3D11 122509119488-135708762112: 0 864
> @@ -1123,3 +1122,31 @@ fields are as usual.  It shows the index of the DA=
MON context (``ctx_idx=3DX``)
>  of the scheme in the list of the contexts of the context's kdamond, the =
index
>  of the scheme (``scheme_idx=3DX``) in the list of the schemes of the con=
text, in
>  addition to the output of ``damon_aggregated`` tracepoint.
> +
> +Another tracepoint, ``damon:damos_quota_goal``, reports quota
> +goal evaluation for schemes with automatic quota tuning
> +goals. It is emitted once per goal each time the scheme's
> +quota score is evaluated, for example::
> +
> +    # perf record -a -e damon:damos_quota_goal -- sleep 5
> +    # perf script
> +    kdamond.0 46568 [027] 79357.842179: damon:damos_quota_goal: ctx_idx=
=3D0 scheme_idx=3D0 goal_idx=3D0 current_value=3D5731
> +    [...]
> +
> +``ctx_idx`` is the index of the DAMON context (currently
> +always 0), ``scheme_idx`` is the index of the scheme in the
> +context, and ``goal_idx`` is the index of the goal in the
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
> diff --git a/include/trace/events/damon.h b/include/trace/events/damon.h
> index 4dfc9467ea4b..adaea64f647c 100644
> --- a/include/trace/events/damon.h
> +++ b/include/trace/events/damon.h
> @@ -74,6 +74,32 @@ TRACE_EVENT(damos_esz,
>                         __entry->esz)
>  );
>
> +TRACE_EVENT(damos_quota_goal,
> +
> +       TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
> +               unsigned int goal_idx, unsigned long current_value),
> +
> +       TP_ARGS(context_idx, scheme_idx, goal_idx, current_value),
> +
> +       TP_STRUCT__entry(
> +               __field(unsigned int, context_idx)
> +               __field(unsigned int, scheme_idx)
> +               __field(unsigned int, goal_idx)
> +               __field(unsigned long, current_value)
> +       ),
> +
> +       TP_fast_assign(
> +               __entry->context_idx =3D context_idx;
> +               __entry->scheme_idx =3D scheme_idx;
> +               __entry->goal_idx =3D goal_idx;
> +               __entry->current_value =3D current_value;
> +       ),
> +
> +       TP_printk("ctx_idx=3D%u scheme_idx=3D%u goal_idx=3D%u current_val=
ue=3D%lu",
> +                       __entry->context_idx, __entry->scheme_idx,
> +                       __entry->goal_idx, __entry->current_value)
> +);
> +
>  TRACE_EVENT_CONDITION(damos_before_apply,
>
>         TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 5077eaf32a34..120a91fda46f 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -3906,19 +3906,38 @@ static void damos_set_quota_goal_current_value(st=
ruct damon_ctx *c,
>                 goal->current_value =3D 0;
>  }
>
> +static void damos_trace_quota_goal(struct damon_ctx *c, struct damos *s,
> +               unsigned int goal_idx, struct damos_quota_goal *goal)
> +{
> +       unsigned int cidx =3D 0, sidx =3D 0;
> +       struct damos *siter;
> +
> +       damon_for_each_scheme(siter, c) {
> +               if (siter =3D=3D s)
> +                       break;
> +               sidx++;
> +       }
> +       trace_call__damos_quota_goal(cidx, sidx, goal_idx,
> +                       goal->current_value);
> +}
> +
>  /* Return the highest score since it makes schemes least aggressive */
>  static unsigned long damos_quota_score(struct damon_ctx *c, struct damos=
 *s)
>  {
>         struct damos_quota_goal *goal;
>         struct damos_quota *quota =3D &s->quota;
>         unsigned long highest_score =3D 0;
> +       unsigned int goal_idx =3D 0;
>
>         damos_for_each_quota_goal(goal, quota) {
>                 damos_set_quota_goal_current_value(c, s, goal);
> +               if (trace_damos_quota_goal_enabled())
> +                       damos_trace_quota_goal(c, s, goal_idx, goal);
>                 highest_score =3D max(highest_score,
>                                 damos_ratio_bp_uncapped(
>                                         goal->current_value,
>                                         goal->target_value));
> +               goal_idx++;
>         }
>
>         return highest_score;
