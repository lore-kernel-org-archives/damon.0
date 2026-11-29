Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943689;
	b=l59T0bgNls66o+ub/p7CgwV2xucsYsefcq5sDOhjOur3RDbmjRFZvgHKntofbwvvpcb8
	 NtOWrnaoKNNqQ07CsD4/t8GLgVyXAAYQjg0MA6JJBAW5nIVW5yD4lPYPe5cqnbk60TrIC
	 K6geoFZWEwNQqF+nKNbUPR480uSOPv2BozfKrkLboybEvXNGy/xNHeK5okuiJN1vguU0e
	 vD2nKMptR5ly0FxmgNpiamOt8mj8lK9IJD7d/gt+/ZLEuZbJsZqznYnjzrdzIsdRzsPWt
	 DzYge85qPeBjDBQPbGPF9iTZ+K09Nn7yBYUi5feb2sq0FLRgYLkGZOwnht5TW7kyV7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:X-Clacks-Overhead:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=It8B+x80W/Q4h45QFehD6P0NALbSAyr5/GjV43PIxGs=;
	b=VrZXGcTJ439i4UaFooGO0WfoDCMbsQFrlr4K+fG2UoqLqj5Hs8ZdS0T5nyI6kxvW2UNw
	 ++3y6R6TGQiyCS9mvG2ppwml6+6iaIR4kQHqPqvthquHDsEBAkaZ8gAaLLMW+JA+EtDWY
	 FmX7n1L+6MoGDPMTiqFJxVl71I9JQsnw88Q/GPWDpQrvXw2A56c4KdrKHWaNRAeYD9rDO
	 E2FCKNb5HqrQ5GZwCqPkV3WWGzJUtCbbhQ3YDNLILw4AKdwYjp9TfA5K6L+PanDz4yCh3
	 1W0ttciF8CXcc5EUUeP4bTqwXwLMbpOY4NgOC4rfMqIB3/VbaLBBDBqALh9SQiemGsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ingeniumdigital.com;
	spf=pass smtp.mailfrom=ingeniumdigital.com;
	dkim=pass header.d=ingeniumdigital.com header.i=@ingeniumdigital.com header.a=rsa-sha256 header.s=google header.b=ZEHJLBxU;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99581606A335
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 09:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99581606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ingeniumdigital.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ingeniumdigital.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ingeniumdigital.com header.i=@ingeniumdigital.com header.a=rsa-sha256 header.s=google header.b=ZEHJLBxU
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so6844125b3a.2
        for <damon@lists.linux.dev>; Sun, 29 Nov 2026 01:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ingeniumdigital.com; s=google; t=1795943687; x=1796548487; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=It8B+x80W/Q4h45QFehD6P0NALbSAyr5/GjV43PIxGs=;
        b=ZEHJLBxU+WCBeVRAiUja4SpgwpASqp9xXqPLHme0Oun4J0keZ438V3j1BFsDYrPdK8
         tV8IBXSmCts1FPi0iq4mNSK9yXnLNuhbVD7P1O3pWb6oLUkrMzc8l2S6s04gqEkHmEPl
         9WZyNP25ohBPGEhrOcorAyVLgpg6qEtAmClVYAKRo8Pk5EJ7S/0eru/XWB+S7OfPZUMx
         4kXZDq/Z2qX3+8ai52nCqJxvfn/ozmYrnmBZHjHNgDiTArTckefBydRts4mLfIgqJjR0
         FeBz7Us8QX0GJAdTXWX1dQ0xU5mlLqkTJWkgWWE60l+ipEqfmRlj61zSUXmEUTWJDwQg
         kgGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943687; x=1796548487;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=It8B+x80W/Q4h45QFehD6P0NALbSAyr5/GjV43PIxGs=;
        b=2Fo8gVseH4XEzHtUwflLAQfSgLMtmqJYIjNS5dOumuH5emnnuxMtKOM/LtrGgsDjPS
         Y9m0I6cZwnjwXvsmboPwF+r/zvwmbjwqPXbfeh2IDancRhmT/rV94qgUP6ITXiHx+j6d
         MvNoz8D/6CMUpJaQEE/8thSi79lt+XaZk48CC7r2oWla0nfQ3rGRmQtsvP8TeGKoirT1
         wa+gqYKPx12l+kc9C4R16t3AgKwFYSqS68fhpVF4QeCeRk7DnH0MaAhzIbStResKVJ46
         I9mvrI8Kp0SbZTPXanhec7+taxXeAi/jT8pJX/x9bJdPwoGrCANBVOu8tbR0HEU772bg
         oL6g==
X-Forwarded-Encrypted: i=1; AL+hErG2La8cM2WveO8BPsRLT3gvR21TnujVVItD9WdhzCEe6bMX2Ng1+zYXDFNA/IZZPOUuXCdjSw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9dOd9bWaCWdGUSaDSbrbeo8d/P3nEpeGV9gxWPck8mpxrtFOQ7
	p3YHkRjZsvcoK5xd2MjQo50FkLxz2kPHnPF+2vLxaUkLt7bLfKso33Aw/3eEtpi/pA==
X-Gm-Gg: AZFdTZddguk9avrmHh36YUAbxFYVMQba0oblHde7e0MrFNMFnIPLwo3bpazcXI02TKb
	ayZWAasOQ9nQuun+oM0DLcmGjM0KQCLFtg9MaW+CLueqO+UMn85spFGMksmGRDskPvr73AYuWmc
	Sc7Pg5qvVBykqRA0oW753Lq5HhlP6glJA858eYaqUe/kp2PkZeSAE2gkKem5Gp2pOZDBWcTZMw8
	0w3/lbY7TrNHtBYMPk8lQY9KSKuNdhZSCksvpUEvnZyzFyWTs/6J8lc494KspV32P90r2TGXJd6
	u2KxyQUwM0/fof6LsSLrfbnhVNGiHbQMS3JXixjaxwN+cuWBPOY06A4WNcgdCTu1RACZlC6OiLy
	/eZrxfBUSO7qMT4X34+XUJFeVfojhj1Ao6yvT8Wu/au23uw8lKIGEr5XduYYcOFVEEeHS7A8u75
	oaZo9tX3FGJv2iT3hW8zUhFmG2U0pFZuMOD9/W3F4WsJLkTydJC8JFmP3EmLJZ0T8pSbgRFmIur
	42SYtbTMXciZSLInF9bzJqq/wyR6rAXk4aQv4ow1v9FEK31A9+c4mmPF6e1CMO0/LQxl5QSxPI8
	kFre6CVFXmZ+rDkpR33ITM4wb9cCwI5NP1pYm0rohYW1sNq5
X-Received: by 2002:a05:6a00:2e11:b0:892:e080:4edb with SMTP id d2e1a72fcca58-8c87d51d38amr30257363b3a.60.1795943686573;
        Sun, 29 Nov 2026 01:14:46 -0800 (PST)
Received: from ?IPV6:2001:8003:8802:7000::9c4? ([2001:8003:8802:7000::9c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f11da2sm15054348b3a.55.2026.11.29.01.14.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:14:46 -0800 (PST)
Message-ID: <ea921655-5095-4be3-a734-5e18fb085466@ingeniumdigital.com>
Date: Sun, 29 Nov 2026 17:14:40 +0800
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/2] mm/damon/Kconfig: clarify kunit scope of kunit
 configs
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Brendan Higgins <brendan.higgins@linux.dev>,
 David Gow <davidgow@davidgow.net>, damon@lists.linux.dev,
 kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org
References: <20261128230153.590355-1-sj@kernel.org>
 <20261128230153.590355-3-sj@kernel.org>
From: David Gow <david@ingeniumdigital.com>
Content-Language: fr
X-Clacks-Overhead: GNU Terry Pratchett
In-Reply-To: <20261128230153.590355-3-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 29/11/2026 à 7:01 AM, 'SJ Park' via KUnit Development a écrit :
> The prompts for DAMON kunit configs are not clearly saying it is for
> kunit tests.  DAMON_KUNIT_TEST is only for the core layer, but the help
> message is not clarifying that.  Clarify those.
> 
> Signed-off-by: SJ Park <sj@kernel.org>
> ---

Acked-by: David Gow <david@davidgow.net>

Cheers,
-- David

>  mm/damon/Kconfig | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
> index 651b4fd1a844..7054fc8f3196 100644
> --- a/mm/damon/Kconfig
> +++ b/mm/damon/Kconfig
> @@ -23,11 +23,11 @@ config DAMON_DEBUG_SANITY
>  	  If unsure, say N.
>  
>  config DAMON_KUNIT_TEST
> -	bool "Test for damon" if !KUNIT_ALL_TESTS
> +	bool "Kunit tests for DAMON core" if !KUNIT_ALL_TESTS
>  	depends on DAMON && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help
> -	  This builds the DAMON Kunit test suite.
> +	  This builds the DAMON Kunit test suite for DAMON core.
>  
>  	  For more information on KUnit and unit tests in general, please refer
>  	  to the KUnit documentation.
> @@ -53,7 +53,7 @@ config DAMON_PADDR
>  	  physical address space.
>  
>  config DAMON_VADDR_KUNIT_TEST
> -	bool "Test for DAMON operations" if !KUNIT_ALL_TESTS
> +	bool "KUnit tests for DAMON virtual address operations" if !KUNIT_ALL_TESTS
>  	depends on DAMON_VADDR && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help
> @@ -65,7 +65,7 @@ config DAMON_VADDR_KUNIT_TEST
>  	  If unsure, say N.
>  
>  config DAMON_PADDR_KUNIT_TEST
> -	bool "Tets for DAMON physical address operations" if !KUNIT_ALL_TESTS
> +	bool "KUnit tests for DAMON physical address operations" if !KUNIT_ALL_TESTS
>  	depends on DAMON_PADDR && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help
> @@ -85,7 +85,7 @@ config DAMON_SYSFS
>  	  the interface for data access/attribute monitoring and operations.
>  
>  config DAMON_SYSFS_KUNIT_TEST
> -	bool "Test for damon sysfs interface" if !KUNIT_ALL_TESTS
> +	bool "KUnit tests for DAMON sysfs interface" if !KUNIT_ALL_TESTS
>  	depends on DAMON_SYSFS && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help

