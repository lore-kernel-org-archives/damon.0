Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272727;
	b=eutL922w5R5QKP35THVww042JCU12cXZf46F9Ojus7rGyYuyLepPESwsY2O9L11CN4u3
	 R7k+fYQjpLIk4KD4GmiBIPfX04rcf2J0k7w01+WQSMIg7KEQ9I9Sv8kG57xDpBda1A5bh
	 hQ0XCOt+aiSaUMKWLvzusq8b7LRN8byIR5ZqfAsZEt8V7TSwErdrKeKvtOAjDE6KRGwKW
	 TuNop3964kBNuB2ip2sxCZT/e3sxEHSicdj4kel1ikoaiJ7aiDnvYn5Ta8k1RXcUMxz6s
	 1/sH7qw9gmuK9RxpvW3y2rc3OHoJk+Va6iP5jiwXBZMWBUWC4UcwMSVkN4OEETfVGHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
	b=Fkp6oD0123Z63A8v3R1YzjBHqmEhznZ8xAWHtcc1cEEu7OZYC2BuBDdRpWBebw7RQiER
	 S039KtA66R9BoqKccZhpXe7uebXQilrV+DxpmUmvGe0Ewf/N2drfoYBC8XhrphiMx5Hjp
	 kKE155GYYOg7JPDKeyxkUO07EsXhHqICCmkCpreDwRpDPELiIuRoD4taNWTc8TQBmsand
	 jsu8EWcFM1rITeKgka5hDkOvZA2af6FqzXs7L+gN2g9MEY9FhRam4PDA8OGG90W+BaPOI
	 xJeQivNrkgmISNO0NrsPUZgMzVF8zFAyqbEx9cysnvJ8e7xyAKQ3J2tVsLg5JxrlB+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFRGrblp;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85161606A31F
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85161606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFRGrblp
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1a8a56f40so522866a12.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272726; x=1797877526; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=OFRGrblphkcWNQQhHFiyGsPOFZUsIMJUAG+6dRy+h1ieXpScjXpEYEDAy/Ahhy66rw
         OGP5wICWy2NnWguIJUhZQBgGw4X+5eIZdiFuSiiYp+FZb8c0yICC3vXBz1eycVN7MCbm
         rqPOKGYY3ozVvM+KnLr7DlIY91MxBd1ybyw9ECr7NQ5TGPSd+ecqrab7ijfs0qfNZG+7
         JFulZ4PsvP29ijSXvMWkhubTEDGAksfw82ViyKIZcY39W8sOuDlRKsPENh1rCzqT9vu8
         LuXdKzsEpvZxUNmZpt4Dp+42VDNkUvOne9MkDohqtAtgXHq3KC5p6ioE5uQK76baTjDO
         FsTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272726; x=1797877526;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=L4mVk1xWJlDR+izpjRQUrs5bebmdlbE99KmRGk8/Z1tXvoDh1H4EghFZDm7IsLVoT1
         t9D+r6K3XWIOr3CxhMQXNWQzFlAF03O8LTSoIRND26nYv0VjwDDOFWBqJ4QRCDFeyllR
         0n4tqeUd8dXY9DKhSm0bhj972xAY15I+WgahZ7h9+hrWtTwAUfWCVP35/w8lH/ywQyhs
         paJ9W1y4eKZfzgWUdP01xA8ZOlVny5NZjS/jYIsK9/IDTQtQ/9HPhEN+faz5fSg2sJrS
         X1oeetvoOkB6yF9JC6enR3qsj8NEDWjghhontfNfTbVhXKQty+t7oBgD+7nMTTdZKubZ
         blow==
X-Forwarded-Encrypted: i=1; AL+hErFtujPFyLdqMxX/Vl7uNW7HyU7MHMh8iahJ+Rt4hqJmzDzDHnCAcNkZ7oiryoww2nX3aqXC9Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+WD3bawANtkKORYvO+uqRIDgklIFuotdmX1X7fGHqIYyJl7Re4
	Xnn1ge4h5Oe1F7z7Q2qm94pmnG3vrgUZNN1ZgeFGP5Ox0apoQJ+j8lxm
X-Gm-Gg: AZFdTZeBWRHLbE2w3DqIziqpnas0JnPtjKGLUPwnArnSiO0jIqxoxCoAcUyNxELzniS
	zvleI6pPO2ZfkH63UBEPZaRBqxJLywV1yvnP43aSTBXChdG1AALJyPbEP6i2DRw+mDKFB5G/fAR
	kmLBtbMvWRG7IRZz6AOwJcomRP5eO5+hK42lenr4uTmn99+6G52kb6SPXQhjkihrMlBBlc4HlJv
	09/7nePWigh98XKSTs5e96CvA1fTmNjE3SNphdZVq747edrA8ahGpR4bOMlEUSM1DnEjQy4b4PE
	a7lp6SlujUkTLQIIgcgjezjSGMbniXbqGh6tzrM8t6HLQxg68CcKkBhqF6+kBwt7r3G2uUoHxDk
	wVAF5WhxNgjHz24u/0vta1oyZRRMrlcwTQm4fs4vRYi6l7j0GYTwvcjDzQZli/wBeJ7Kyf6g5O1
	S9s8XLkDjngllYKsn9IF6hHeQ2knxxaQy/Z5jkjSqYzzDl4Uoux44MqwJgxo9mWHYeAcBxepMC8
	abZNBr0IXg6gC9PiNdSNC2HEkxDMpiMOUO7NbYkUi8TtLbh5ogUU9fHLWFEJhGjTdfjeoSOqfmE
	DuTR67uRt/WIMCazrOoEoQbFvnnOnygMixaJBl+nx6gAHKxagtCXI8qcc7K0LCh9Y3yY9UcNoMj
	Ao+ZOEW+CL/SnrI43CvESsxkxFIMa4weXRJR99X5oRNgJgaVF2Qte5vyVH77ymw==
X-Received: by 2002:a05:6a21:2d98:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-42341815de5mr6873212637.43.1797272725864;
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v2 34/43] mm/damon/lru_sort: Initialise the stub
 access pattern at boot
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156668.65.8932680672245043091.b4-reply@b4>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Ard Biesheuvel <ardb@kernel.org>, 
 bpf@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 Eric Curtin <eric.curtin@docker.com>, 
 Greg Marsden <greg.marsden@oracle.com>, Guo Ren <guoren@kernel.org>, 
 Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-riscv@lists.infradead.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Miroslav Benes <mbenes@suse.cz>, Matthias Brugger <mbrugger@suse.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
 Ryan Roberts <ryan.roberts@arm.com>, SJ Park <sj@kernel.org>, 
 Vlastimil Babka <vbabka@suse.cz>, Will Deacon <will@kernel.org>
In-Reply-To: <20261201015240.1017259-35-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-35-ericcurtin17@gmail.com>
X-Mailer: b4 0.16.0

Hi Eric and Ryan,

On Tue, 01 Dec 2026 01:52:06 +0000 Eric Curtin wrote:

> Define the pattern with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps the
> plain initialiser for a fixed page size and otherwise fills it in once
> the page size is known at boot.

The DAMON change looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
