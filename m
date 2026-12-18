Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571592;
	b=KYYGcBtxxCYDNPNLzPHTI2vQ/w3FlB8mLP/2vVph3NFV1Mgv4z1ji6iNijw1r+mKTKPi
	 i6kj9YccQ0sQj6yQI5SKbhYXKtgKrw0q8irFUMgyQ+R1q4G6NTDW7V0G+dWcpmicwNfJk
	 KvUWos8r0ufaeR3qxmQKslF38k+PfxnPUTUMrHVGO6r4KAL+hom5eI9UDISAL9lczu5M5
	 c/R1zdDNm9Fl1WhrdHCx/CHhf6kfgr0CYK6mkwHUpgc41fchKkRrCeQng/w0j4gUNV4AA
	 0HfZmP7Apg/Q5oXF9oYp12f4gxaDLVL1MT7tswN/LGs5jVF8xeMR609nDAX8VDZ2oWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571592;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lUgJRAYVRFzz89FKjFQ224JtRYdwERg6Oc2k6XoJbKo=;
	b=VyvfkX1eFnaA8LoAUXnHNIzmez6s7UCefynn+8eO31sefSnHt17INSFnNFIOuDa/m9AE
	 g/xJKbF8QpWUdEiTV6e19BcSsquQN1ALvSw2SQprPTe9ANA8wiWGCcnG0ZraCCLdfY1AR
	 CoZ5nvXJBFO7rT2ZoxFB6kL6KbkSCzOVypqq/ytH6cg4SL/CmsZK2plgS4GSzR6R7KyxN
	 28yzdZwRIy/W68YYO0c68qO2KSgwDDrjmxiwX1TLAGXTPCAXsoKGXJ11S4JG7VcB3l8JI
	 BMBhJUR2grolhCAFivYGKxuuPs8NA0+++VrlbVWTZ8ZC+rVdflEwcShEYMv514bmpiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXwFCXsG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C37F606A31D;
	Fri, 18 Dec 2026 05:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXwFCXsG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928751F000DA;
	Fri, 18 Dec 2026 05:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797571591;
	bh=lUgJRAYVRFzz89FKjFQ224JtRYdwERg6Oc2k6XoJbKo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bXwFCXsGMEVEMW1qLO+cAjnyumI5eFbintg1vqEmueZknIh9zLsnRImY0rF73jWkt
	 haN2cBhtKOvDerOmrITsUNzaOSK20Np8UCcOc9Tn7SvjTk1xUDke18+RYqkitSWfMx
	 ynzfOdICpnNR4oT77OlHbVs0pHz0P+vUtJFFBcpBIUF+E9drLrmaFFXcsMgdf0k9xX
	 lJbKiNMpWiIogoKYujYDjY8rrm0VMen7l0DYFvD5l9Np/RSyecqvaNdw9jFASo2sZs
	 fj3QMykQGSMirKrCsNH/yWboaRqpIkcUnE4dR0SpV32LnmOaT0gI4Wz79I3Eb8hbFy
	 wHh1R+WLZO1Eg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Date: Thu, 17 Dec 2026 21:26:24 -0800
Message-ID: <20261218052624.184380-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205838.42752-1-ravis.opensrc@gmail.com>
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

On Thu, 17 Dec 2026 12:58:38 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> With the temporal goal tuner, the effective size quota only tells
> whether a quota goal is met.  It does not tell how close the goal's
> current value is to its target value.  User-space tools that adjust
> goals at runtime need that to know whether a change has settled, and the
> current value of a DAMON-measured metric such as node_eligible_mem_bp is
> not exposed by any other interface.

The problem description makes sense to me.

> 
> Add a tracepoint emitted for each quota-goal evaluation, carrying
> context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), the goal's
> metric, target_value and current_value, the node id for node metrics,
> and the memcg id for memcg metrics.

But, do we really need to provide metric, target value, node id, and memcg id?
The user already knows those except memcg id since they set those values on
their own.  They can know those for the given trace, based on the traced
context/scheme/goal indices.

They ain't know memcg id, but they know for what memcg the goal is, since they
set it via the memcg path.  So, I think that is also not really needed to be
traced.

So, can we drop the unnecessary trace values?  I guess that will make the
tracing slightly lighter, and more stable.  I believe it makes it more stable
because we don't need to worry about future extension of goal structure for
additional fields.

> The current value is the one used
> for the score, after complement handling.  The node id is NUMA_NO_NODE
> and the memcg id is zero for metrics that do not use them.  context_idx
> is zero, as for the other DAMOS tracepoints.
> 
> Suggested-by: SeongJae Park <sj@kernel.org>

The name should be updated.

[...]
> --- a/include/trace/events/damon.h
> +++ b/include/trace/events/damon.h
> @@ -74,6 +74,43 @@ TRACE_EVENT(damos_esz,
>  			__entry->esz)
>  );
>  
> +/* Per quota-goal evaluation. */

Do we really need the above comment?  If not, let's drop.

[...]
> +	    TP_printk("ctx_idx=%u scheme_idx=%u goal_idx=%u metric=%u nid=%d memcg_id=%llu target_value=%lu current_value=%lu",

Please wrap the string for 80 characters limit.  I know it is fine to exceed
80 characters for strings.  But because we already did such wrapping for
damos_stat_after_apply_interval, let's make it consistent.

[...]
> +	trace_damos_quota_goal(cidx, sidx, goal_idx, goal->metric, nid,
> +			       memcg_id, goal->target_value,
> +			       goal->current_value);

As Steven suggested, let's use trace_call__damos_quota_goal().


Thanks,
SJ

[...]
