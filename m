Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919350;
	b=hbsB0r4xE011VBdH1W/1MOs7j1bSmzyFYirlaQ7OzYmd4q/ytnI3DBLNkN0tvzj+GhVH
	 RGnbT8Le/Oe/h/gcazfsPK7wA5vhLMsD1ptDitU8ljSW8F0U9jEwiJobYu1gvNcs6jB5o
	 baMMQkCNJQ783MqvIAmPdr/0Nbq/ovTpZqCRQWCs6YarFjtaDbfCNzZXALImVkVnuEpmT
	 0kfO+4abbN7nyC7cq2KYfiULKNMzk24WEXK45Zq/hnCOp5g4LcR3+oIuyiAj5UGM/CZPf
	 iMSOxrNDnUs7kfFNpKydFflbHqXSV9BFLel2/aeGPiBGrr/8MB7B+yTQTBcAsIYmyZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S0tOCsAfoo6PAnuPejTh1FX967ZkXsHkB1jSwwvDXBE=;
	b=SOr5Q1+n5T3CSXs6ATPe3iIX/qua8YxRcdg5F5udWbsdvhV5hVqLXi+VWcco2q+lmVXw
	 kv8tbs74xxVz6FUktiYUP87UGvafRtsghTbnv/vsBIE/FWgGy2LPQgVEgHc4UQ8LIbk+j
	 1VsFJbMI37BCUwh7xWk6JgrALYgWmbI0XOC+R8jL4jW305Zrka07W2zPjGrh2oWLn7cnx
	 Apxq/lnRZQTGz7hCD1f/whGRyTgFrRqHGkUECKc/MFaCDVLRU3AZs1qIWbbctuQAu1ZMc
	 2A4cRCPrZxNuCOK9w67oIESqedwq6nYn9/AmltfotGci5fMxG5yJ1DgNfZC7V4B029A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGpkZXiV;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB53D606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 16:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB53D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGpkZXiV
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so9792475e9.3
        for <damon@lists.linux.dev>; Thu, 10 Dec 2026 08:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919348; x=1797524148; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0tOCsAfoo6PAnuPejTh1FX967ZkXsHkB1jSwwvDXBE=;
        b=eGpkZXiV7fLbfDoLti1C0xvSi3h9Jjv7V0IxP04lnfyf+7mrWjkI5EhHoVrGMN2DB/
         q0GQMaNmmDIyV46jM6z2ycXXsC+nXGavCHB2mCYdnwzlsLwdIAumBlBPXvaNMDE3A50w
         Qd9j4EDPa9n7ayUl5HHQT6p/THXy4WYypNn4JPY8ef+WqK2aZUg3/D1UJIysCtadnlnZ
         EqSsMo0smXeRTOIOCat6nWr2JqymT3Fu5TkhgkQJ/J4E/RAi7aYsl/tapNfiEr4hH2Zu
         yp1wDEqRRdd6ZLprIs7APgyz9KB9q5TcexUUvNDoiPaMw4lGQeQ9JBeQOF3m6FMDQEAj
         Ee8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919348; x=1797524148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0tOCsAfoo6PAnuPejTh1FX967ZkXsHkB1jSwwvDXBE=;
        b=t3VXSRfZpPugLh8ey64XmljuZMQ9zO8e4XqwL2O7eoNmCYoxckTrrtnpzdiGs7KSIE
         9A+khbZ1TScdG+zVHyhfEK+7yQ0/XZX0uFzBNhVtLQhl2SaLGro5GVNlSQ0Gw+YupL/t
         L5+0HfT0BGJuXrRc1W8Hp+EyVmA3VMQul28fQ1Te+1pFu5ILp6LyUvcKWaYQDyq7uvBe
         rQE9aRrx5GpWXyER51toecrk3VLjqrTe89T76RrrESBrJOTAefBIt5pGih8KyQ7nXW1R
         c8J6A76IlUATWtF8W3HGT3W+ZIpCIQ96NPu5PE3UjLnxK2UP0R7WyncMCDfCTeq9qz6U
         7yoA==
X-Forwarded-Encrypted: i=1; AL+hErF9qR6TZ/OldcKhW8ePTjJ3U2qoM6HFIma0AqUnmHA1lD1GJKB6MMVy+rCUyP1QD97+l35SNA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/fd2CBoILTvR3HrIUq3kl5RTRTec9vvBCAp+uhLniA9UUSk147
	tmvyn4kJ1QSH3p2mzjhZV825zIJomf8v42Na4ylZlMcUwuSXwPacZFgA
X-Gm-Gg: AZFdTZcQH1pTRYg53d3s/owxCXICaQ0x3rYFHp1wengmFjNDQHVgIOj3Ki0BNE3WvP/
	peGx/8vwT2jnrI8zRvWSY4AOTc4hNUoJ67uSvyADwzidpQvevAcfGEFjRGFQgdOsIsVqfsVUZcO
	+c9gRhl064hynSXBC8tGjQgiY0McJ8vkNdk/r9MRuo4ZK58TLvg+DiGU9LIOrYUubSClXdF9uy/
	AkevrwDDBHYf/oh0WKZj/FmdWZHLWp8yOljkVinv8odqHe51orE5kHEUPKJ+WvbDa81gO7KFUH1
	JiSDFcuP7pYLZlt9Up3+ggAMOKSiwIXFdvTng+UH10h4Yx8T9vmnJPwzKUhYNoBNuEDch3nG93H
	MVLB6tNn1ygJFEoGvcKViQsk5UeqZGNRVSQrR+asUk32l2BAkvOp4BqwwCBB2ikWynTZEpyfd5Z
	N9mDTDzv6QuzCSN79hpO9Zu5upVi0P0m+l3Y7nvpZ5k7m8EXlV+Nd868fv5aCV0j+aPj2pgF8TR
	+k9hsPTF76cjOpPHBvAdUI2Reua7PzZOR8D9l4VdEhw1SQb5AVW6lriQMgk1pxfYr8uyLpBAWG9
	AYKwZlIbv4Egv2m64AciPe6OfZm15V9iyMf8ZpMXFHutsOvwgrXNOW/D8dv6sA==
X-Received: by 2002:a05:600c:3e14:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc0ed34192mr110464845e9.32.1796919347929;
        Thu, 10 Dec 2026 08:15:47 -0800 (PST)
Received: from barros-lenovo-ideapadloq.lan ([2001:818:ea89:7900:5e73:4c2e:6c44:5c72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc26e634a4sm504215e9.0.2026.12.10.08.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:47 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Thu, 10 Dec 2026 16:15:27 +0000
Message-ID: <20261210161528.13158-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210021341.94285-1-sj@kernel.org>
References: <20261209192616.314864-1-bxrrosbusiness@gmail.com> <20261210021341.94285-1-sj@kernel.org>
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

Hi SJ,

On Wed,  9 Dec 2026 18:13:40 -0800 SJ Park <sj@kernel.org> wrote:

[...]
> But DAMON show some access after the program access >=2GiB memory?

Yes.  With THP, 2, 4 and 8 GiB of hot memory give 18, 17 and 18 out
of 20, while 1 GiB gives 0/20.  The cut matches the STLB reach of
this CPU (1024 x 2 MiB = 2 GiB), and masim stairs keeps only ~10 MB
hot at a time.

[...]
> I'm planning to try both when I get some time later.

I saw DAMON_PREP_SET_FLUSH_PGIDLE in your damon/next tree, still
without an implementation.  Could I work on it, starting with vaddr?

Thanks,
Guilherme
