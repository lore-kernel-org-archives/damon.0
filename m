Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560188;
	b=Y91b2C83m7NETF/rKW3e0VHfdn5Hm/dGucU8DnK+5AvYVAPwG9PeqbhHSc5qjB0HDzts
	 nBJsKoqEY5misNTw8ikyu8IQ/+CGEyqpRgBaUewTFuwdePPNx47lLb4B8+3C1B9CQ60fA
	 sIscOcJTYsBvXtsX01DnQ89L+T8xshq6gwEim8aGZ53FjP8ax6pWxNRMWlmSumi7WytFw
	 AnwVzVe0F/ZHKK/bW7fBvoWKNTmwYwZPEuYvWKbY8ngAQIvn42MuncCpoqRJmB6l+NWTZ
	 nmV7nTxBovKJT+tVSagM2RR2Fo86tAaCSsG2cU/jcLxuMRXHZHkNBLjeqfortNmEsSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560188;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zIlAJ0YOQHQzd4AaNqWvbYaYB99+eocWRyZzIy8kQ5g=;
	b=rNG3RfGYJnpOwRCI3jyY7WzZFPyvu55QxQ1GGfOFg2omQj7GVh7hmt85dJjiPTJUNSx2
	 IpYPpMpe3Tap0DZ0NDpWaFNrlWyvYeBQQ5ajec8Iss2JO50qLbtJpZcsMI6Nta9Qd+vwe
	 P4FAna9DPl8Z+m/SDnrA0vAsZKPLxg2s5x+Z6HeRo6tOJiwZhn3H4RLswfCnh8Ojkw5iu
	 eCVJrlPi84akOnxkX88jVcLLuRtqItDaM36IHc0gCdb2WSHJg6heBkj0cLseGxYbhCw7a
	 wgm1HzbnuI3LM5pfYS3jU3SzlMnqSWKrRCTmBw+VONNSHQjV5T3//AGi6f7IgHsAcfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZjk7t90;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179F6606A31D;
	Fri, 18 Dec 2026 02:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZjk7t90
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F41C1F000D9;
	Fri, 18 Dec 2026 02:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560187;
	bh=zIlAJ0YOQHQzd4AaNqWvbYaYB99+eocWRyZzIy8kQ5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EZjk7t90XcyAyNR0k1WuWudoxzJC38M+XEKi3s2lEKLbz2o5mahZ3mTGKNltYL4wu
	 olIZiV/x2R6trAWS/JlmlI1cpNX6u63KzlnpPHj2ZkByXoF0glygBwl7r312BX+kYd
	 JcCK/RurmrxGqDo97cB1DSzYj8jmr+ULlddseaqKPE3pibf1/2qIq+6bya2YXErQp9
	 0U76K7mEjp5yEcHQMLHkMyNZ+VxAvI6zw7EgO75VybNfGvs/ACg1WExMyn4JsjPAjC
	 K2smOhmeV2NzoH8sNrSL64Kew9UVVyOvxMfhZYnPQo0kWd8iv4H4/E6w74LCA8gzW6
	 b7qc3lNBOw5Gg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/damon: reject empty and inverted report ranges
Date: Thu, 17 Dec 2026 18:16:20 -0800
Message-ID: <20261218021620.182725-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205845.42772-3-ravis.opensrc@gmail.com>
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


Thank you for this patch.

On Thu, 17 Dec 2026 12:58:43 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> Report submission accepts ranges whose end is not greater than their
> start.  These do not describe a nonempty interval, yet consume queue
> entries.  The manual sysfs producer does not validate their ordering.

But, I find it is hard to think about what real problem it can cause.

Sane users ain't pass such inputs after all.  Even they do that, DAMON will
serve those as requested, without a problem.

> 
> Reject such reports with -EINVAL before stamping their time or taking
> the queue lock.  A range starting at zero with a greater end remains
> valid; this check does not validate physical address resolution.
> 
> Update the DAMON sysfs selftest so submitting from an untouched [0, 0)
> producer, an equal [start, start) range, or an inverted range is
> expected to fail, and verify submission succeeds once addr_start <
> addr_end is set.

I believe this is nice for the user experience.  But for users having sysfs
write permission, that level of user experience is not really needed in my
humble opinion.  Meanwhile, once we add this kind of behavior, we will need to
keep supporting it for long time.  I'm in favor of keeping the current behavior
as-is, for code simplicity.

Please enlighten me know if I'm missing something.


Thanks,
SJ

[...]
