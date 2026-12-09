Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810068;
	b=eSpPoppCbg+7cyfQXk7Mzdhvv+M+J5X0wyzkOQHOWaZGFROaMW7YgHp0sNBHTnzDAhDy
	 YxXdVZHtceza6canyDK7q2iYirnKhD54YCsqMxyOzJFu/lIsblt7FQ6I0GylZe09I449T
	 gCOd18CBMz1ucxTktKeY6JQQ+axbTE/XnsvhAbtCu/ZVtvT1p/OF7IKlsdXyiEdrqJlj6
	 CgTebgB7T3PA+wzSppdEnzX6JhtiEqaWaJ53VAAQ5n6f2Pnrr13zbYX9WyHr3GqGzTLJX
	 IreKulnpxK2BD3gyyj5nO4ZB0ftQiemshxatnl0LPx12zv4hLy7aV4uWNIndjZ5Lm+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
	b=zanpz2btHBjvc6paAsxpLXHYa/cPavj4TM9R5vq1OXfBX24BHS90n104wnatLEu/YAoE
	 gNEmZI+gb0uRuva47C8frSM2QVn+nGUxIvROdAu4DGiV0k5TNvULVQwmfHAuRSrbJ2YWU
	 SWjILWkTglQo9/qI/SPSMDXK78whH99zKflU30aWcWICGRYwalHbLhzftRxKwgOheKtZq
	 jv94wqrRHaVOQZ942AF6fDRU/lshEgp1RmWDzD8asIMglEj/QmEPuK+3hInBJk8Uwpan2
	 pNJOrFK1msF5eLespgiAQaOzCkNJGII51lXOZcJskc5OVgTQMlTYK1AXO9hF5SY39/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SfqavknB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1E6606A31D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 09:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SfqavknB
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa5103so326631f8f.2
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 01:54:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796810066; cv=none;
        d=google.com; s=arc-20260327;
        b=scRfeRH4C6f1YJPJgRLvElEGhGgKbLiAMMi34qDWpqlv2C/2lVycmgDkRnKvP0pYzM
         jfQtYWiqxJowmeohSKPIpYHnmzBr3GhOT1sBzzGxPJqz+mu1jGZNnXjdglayX4Go5/I0
         Gi/i4ueaTAcsjq2IXAvb7PdbPhXGS4EvgNW0z/H0RW+x4CmoGlvJRPtG6I2MSrfrsgWg
         02OEBI4ZqwIPw5fG6ax/Pg1Y9yvsw3ExVe4QvXoy0tL2u3QPz0d72dPTG/SYKeU9c68T
         vMFguUYZ8p2HkymufnIQdgOKAj5m/DZBuRvoMDaScXQ469tsUvkZlab0KPIIT0omXzs+
         uMwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        fh=pdIOqGTQmV3K04izxir9JDTPWirnO/KdpBpAigfKWBw=;
        b=eRajswDyPr7bgMayJjaMWjWoKrW454eJXuoS+xWhgLkJTjrLfvozp9HDeWop2oBYZ4
         zm9JG65foVQsicrMCS3jScYt2ooqVynyJnVcvVDTw+NHUS8BliYtxP3c0Q0JuLDGJ4+C
         j4m76/u/Bi3yhlEPd14GA2JJeMeYW/8Ng23+/+DKQujv214nn9BJjyqekyeDNibt5K/Q
         jJcHRHcdbHigUgCo1CjaolGxlSk+u5MBhS3SC4gmO7KleZw0i0hSJ9tw5FqKHZxdr0JL
         SALIANfapFchJIFvJlRZVc3liDNvAElyFKiudb058IdB50Tn2FmsDHkj0Qv8eVyzVbhH
         Fp0w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810066; x=1797414866; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        b=SfqavknBcD81DzGVtBFGzTAFQfULfNZpi5RjHeV/Xq/UtvuigBauhoty8NtwR44vfC
         N0rhp4A3jswdHzzprnLParyR2xyoCeOvPUYdHxZ/6OKaQSAh8R7w9FVdLjs3rEbNhAqg
         loMpkvlYw7bjvj/o1Xhiiem6hrUeV8kM7BcUWGmorNAJeLN/1/Gh0OjdFiSc0gKFrW26
         OdMsQTazD48hqmX8yyy1HachbUu4yMlOjOuvktSGbU63bqOjWcQCjq9KJQSNFUPiq8eH
         jqIuoIiVdzdQ2CDgoj7aZDBR5K4/CvYqsbT6wJkPuT03diTGucEziw/k01D5kDrHpDFj
         SUFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810066; x=1797414866;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        b=Gy5PX7fWqzxCLxMjQTL3MYWUAeoqlRMyIwanM+WoKI/ax0Z91vjuwsySrga1+Ou0gc
         LGBoksiLJoTIh0ZvyR6jWjkPFEl4jjX+IpOCapS6RpQkh4gb4kmb0SqXJ498KlBm5IXe
         IEgKRYt02mQDgESgUvZXejY9iDgCnJxL2tbvCj4rD/bUqz0RSEHe+0g//i3hMbtL9bjz
         6GCQlhBE/kgDg1geW7g8l7rxyos73GKdmFFDif76PxvorQXgCvlShdl6BdlgHkhxtPb7
         yXt9hsHIz5LjQQ9RLBSAgMzKyX+9kc6bLBcpovCyQo3ixBIXL9YomB/lpmbW0sbYVa4K
         KiYg==
X-Forwarded-Encrypted: i=1; AL+hErFtQ8oq1+YZhu/7b+NmykBi4kLSMvaJhTQwtT/wOWt7dD+MA7JWukiZsVA3xdb0jz6ongGCag==@lists.linux.dev
X-Gm-Message-State: APuU4Z8sI7JHM8rMJCuCqz5kVY+rgUgbKakbeJbNSd4MUYiJCa8Vufi1
	ToZGm2qF85TQRjdDunJ8nt7n0iSRrhVTHlzJ+Ahn6XZTniYeWybNjpGT4MDTC9Z1wXg4MJkgjAK
	UNQIliUGqrcB6GtMS2BJHQXx09Ocz4HA=
X-Gm-Gg: AZFdTZcnPDNUhysfqg7CelmYvsnPeRvjInGHWAZocnC3bIfs2VXKIQeJO6rd6SlNle8
	iDHGD+5d+PRuPKV6+yoUxUWkL0syRez93ttJPe8XDOg0c1rE3i5pn6xn3HRMD+o/mC+Vk0YjMel
	IhuJQglTEjn23qCIgf/8HcBz7VEjecIXGDbUpXODu4mmg6Mwu8BWmaHfNbi/Qd349OuBgg34m2+
	QVrvrInHs1Dd3ArbrIG36cs4WX2faoZOhpIX9jnkyJVqL77xIuN8A/FA9IdJoXuQ3u/0K0Mm3X7
	++UNqmw9+aUtOjRo6OT1tripOTs5D8mXU/VjuLXpLPVY62xSvimwJp/baB/8XZ6cuHZQJnUJ0UG
	OW8vSpPNDld6D/+GtacxdlGZl2xcTMdwjMzJXaQO5CCS8G1HiT0hO1jhvKUQ8goByGRU6KEhF+Z
	QmNINGGcir9eSR4ww9vFLOZ9IsExnCNIlm58sOwq1QTjQMjfR7vyt+b5q1BJiv5ak7VXvoHbs2w
	3Q=
X-Received: by 2002:a05:600c:4f84:b0:4bb:e287:f4ca with SMTP id
 5b1f17b1804b1-4bc0ed28f5dmr40162625e9.19.1796810064949; Wed, 09 Dec 2026
 01:54:24 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 9 Dec 2026 17:54:13 +0800
X-Gm-Features: Aa3M54qO1tKO1WJzFHv7by6ePqUpZ5NebZ5VdDwPv2Eq-i5FXFt6OXbBAsJo6eU
Message-ID: <CAN_Opa9EU4tOSqZQU-d5RmCfgb1TgytvEXoVMNu9v2GHpW40tg@mail.gmail.com>
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>, David Rientjes <rientjes@google.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, Fan Ni <nifan.cxl@gmail.com>, 
	Frank van der Linden <fvdl@google.com>, Gregory Price <gourry@gourry.net>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Raghavendra K T <rkodsara@amd.com>, 
	Bharata B Rao <bharata@amd.com>, Wei Xu <weixugc@google.com>, 
	Xuezheng Chu <xuezhengchu@huawei.com>, Yiannis Nikolakopoulos <yiannis@zptcorp.com>, Zi Yan <ziy@nvidia.com>, 
	Lian Wang <lianux.mm@gmail.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:28=E2=80=AFPM SJ Park <sj@kernel.org> wrote:
>
> Hi Ravi,
>
> On Tue,  8 Dec 2026 21:49:44 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail=
.com> wrote:
>
> [...]
> > - SJ: your plan leaves AMD IBS, Intel PEBS and ARM SPE to milestone
> >   3 [5]. The user-report series [7] has now landed in mm-unstable.
> >   Your guidance would help us plan: should the hardware sampler
> >   work (CHMU, IBS, PEBS and SPE) wait for milestone 1 to land, or
> >   continue in parallel?
>
> Thank you for giving me a chance to clarify this, Ravi.
>
> For people who might not familiar with the ongoing roadmap, let me briefl=
y
> summarize the roadmap plan and the status first.  We plan to extend DAMON=
 for
> primitives other than page table Accessed-bits, such as AMD IBS, with thr=
ee
> milestones.
>
> The first two milestones are for developing an infrastructure that we can
> commonly use for non Accessed-bit features based extension.  In addition =
to the
> infrastructure, it will also provide an example of non-accessed bit based
> extension.  I'm working on the implementation of the first two milestones=
.  The
> community is providing feedback and reviews of the patches.
>
> We already completed the milestone 1, and I'm currently working on the
> milestone 2 implementation.  User-report series that Ravi has mentioned a=
bove
> is a part of milestone 2.  I'd call it milestone 1.5.  As also Ravi menti=
oned,
> it is already in mm.git, so I consider milestone 1.5 is nearly done.  I'm
> doing the remaining milestone 2 implementation.  Once it is done (ETA:
> LSFMMBPF'27), we can start milestone 3.
>
> Milestone 3 is for continued and parallel work for the extensions.  We pu=
t it
> after the milestone 2 because we believe the milestone 2 will deliver a c=
ommon
> infrastructure for the extensions, with an example of its usage.
>
> So I'd suggest you to continue prototyping and RFC implementations of the
> extensions for you, without waiting for milestone 2, as needed.  Nonethel=
ess
> I'd suggest to develope non-RFC versions after milestone 2, on top of the
> infrastructure that will be delivered by the milestone 2.
>
> Of course plans and schedules can always be adapted as needed.
>
> Please feel free to ask questions and add comments.
>

Thanks, Ravi, SJ, and everyone working on this.

Lian and I are moving the perf AUX kernel-consumer API forward.
I'm reworking the buffer ownership design based on the review
feedback and preparing the next version.
The DAMON ARM SPE backend is one consumer of that API.

Thanks,
Kunwu

> >
> > Thanks,
> > Ravi
> >
> > [1] https://lore.kernel.org/linux-cxl/20241121101845.1815660-1-Jonathan=
.Cameron@huawei.com/
> > [2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-=
v4-0-b03452e137f3@gmail.com/
> > [3] https://lore.kernel.org/linux-perf-users/20261009160010.1829642-1-k=
unwu.chan@gmail.com/
> > [4] https://github.com/ravis-opensrc/CXL-CHMU
> > [5] https://lore.kernel.org/20261115205305.99823-1-sj@kernel.org/
> > [6] https://lore.kernel.org/damon/20260816142222.689624-1-kunwu.chan@li=
nux.dev/
> > [7] https://lore.kernel.org/20261124153636.91854-1-sj@kernel.org/
>
>
> Thanks,
> SJ
