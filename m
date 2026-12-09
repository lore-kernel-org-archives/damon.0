Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.222.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830764;
	b=OAaKJ1/yqBP9RoF8kO7pQj9IM1ZFxwe8XHgXElkrtLGrill6jlkiTEN5HxCP7aBSERAM
	 IrQm4DKIESBQ3JoF0aAW8JB07xZv1ezBYjYn58Bd9Z43MkU2efM+KA3ELp8x4jfJyOBTY
	 v7jcHCNIoNStw0BadW099YBiLMxPrlaHkNLu3Pln2I4mMIDe+rMrY1MSk3ooP7egTRzAu
	 1fTxw3vXYIursdP/7fd0haGEgG4A7NtD02YnpIH4fFE3m0Phn1IDBP4BhbrC/DenpfEHw
	 lXdilDP8NzGhhInwLJ0PSIbwpTjZR8xUZyOQoduhNIH0e1esI3GBQSP18xh1OhZPhHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830764;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Duck-Squirrel:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=7dsCm563CJsvW1D3SZ0yjQGLEUcmHVeTe1EiZUwPEnc=;
	b=Zm9UEJjpAWz0CP0aPOLrELjUz3l65QOmwOvd0TTo66CCI9LiTQ4LpoM01+Pe2ZtiSQZ7
	 eha41OoR7w0AEKD1dMZkrFKOF6cm6hs/wN3PBLr2AbRKPSPktAt4L+ckIxZ34Jk2Xh8dI
	 erZq9Z/6jfW5rTY4YZiRk5NjKAnC2/rP2PbdgDFSpgCVxKN1lS5AZvObuSy9dXnM8qKE9
	 MAdjiVl52ZL5tWaulIMfd3JYP95cHTOLb46HOlonWLFBvXsxtQiob8zVQydsBoduJUlu1
	 lElQf3W7hiZnXOqDx+4g5ThVAYNb7pKhWnaCaJSte69Ohsvqu5Fc4k7o5BjkHEPs9GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=boER4Yan;
	arc=none smtp.remote-ip=23.83.222.34
Received: from cheetah.ash.relay.mailchannels.net (cheetah.ash.relay.mailchannels.net [23.83.222.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91439606A32F
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 15:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91439606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=boER4Yan
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 558D462C51;
	Wed, 09 Dec 2026 15:39:16 +0000 (UTC)
Received: from pdx1-sub0-mail-a250.dreamhost.com (100-96-10-35.trex-nlb.outbound.svc.cluster.local [100.96.10.35])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id C00CC62AC6;
	Wed, 09 Dec 2026 15:39:15 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Duck-Squirrel: 67b7738350117a78_1796830756053_798875340
X-MC-Loop-Signature: 1796830756053:867202123
X-MC-Ingress-Time: 1796830756053
Received: from pdx1-sub0-mail-a250.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.10.35 (trex/8.0.2);
	Wed, 09 Dec 2026 15:39:16 +0000
Received: from offworld (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a250.dreamhost.com (Postfix) with ESMTPSA id 4jl0PZ3WYYz105H;
	Wed,  9 Dec 2026 07:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796830755;
	bh=7dsCm563CJsvW1D3SZ0yjQGLEUcmHVeTe1EiZUwPEnc=;
	h=Date:From:To:Cc:Subject:Content-Type;
	b=boER4YancOoiIxx4gYQOjU0TcaRz+5kswNCGlPZp+zJH8+VLYs+2j2cQ92yYAfSId
	 u+lXOw+6C6Bsa1MCSAmptLw6VqwojVA65GSh7vwnuc0hLuWzN8mnTrWq2R2+QHuRWu
	 iUUfbEKX0W1/o6fNtBU3ALmUQ2p0lJiN8LeIjnzQIVX7ZSH5jXhmsd35L7Uwdxip+0
	 30eD4q5L2Uf7HsoQgpEwsIgje62Q/jpi0eZH1qkuZfWsdbUyuQz/dHLfrwCfaHXzQX
	 SGBDcsasGg4reI3rJRgOMK3+OicVRFphzO9Mivk5QbxYocI98F4HzqwtNM5Txbb5QZ
	 ZHCrxXjIdLC+g==
Date: Wed, 9 Dec 2026 07:39:11 -0800
From: Davidlohr Bueso <dave@stgolabs.net>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: David Rientjes <rientjes@google.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>, SJ Park <sj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>, Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>, Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>, Lian Wang <lianux.mm@gmail.com>,
	linux-mm@kvack.org, linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org, damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Message-ID: <20261209153911.ri6bt5hhdmnetwu3@offworld>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
 <20261209054944.88433-1-ravis.opensrc@gmail.com>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261209054944.88433-1-ravis.opensrc@gmail.com>
User-Agent: NeoMutt/20220429

On Tue, 08 Dec 2026, Ravi Jonnalagadda wrote:

>On Fri, 4 Dec 2026 16:11:12 -0800, David Rientjes wrote:
>> Davidlohr provided an update on integrating the CHMU driver with
>> DAMON, noting that the CXL portion is complete.
>
>Hi all,
>
>Two questions before the next meeting, so hardware-sampler work
>converges on one shape rather than branches.
>
>- Davidlohr, Jonathan: in the CHMU driver you plan to post, does it
>  still deliver its records through a perf AUX buffer, as Jonathan's
>  driver does [1], or does it move to a different interface? With a
>  port of [1], Kunwu and Lian's perf AUX API [3] and Kunwu's DAMON
>  AUX backend [6] on top of my DAMON series [2], the reference in
>  [4] already delivers CHMU records to DAMON through perf AUX.
>  [4] combines those pieces in one kernel tree with QEMU CHMU
>  emulation, as a reference the two shapes can be compared against.

Thank you for sharing the links, I have been working on top of [7],
but extending it accordingly for chmu (ie weight/count factor). I did
not know of the existance of [3] (and I see the appeal of one path for IBS,
PEBS, SPE and CHMU).

So for the CHMU integration I'm working on, both. Userspace keeps getting
the records through the perf AUX buffer, same as Jonathan's approach.
What changes in my approach is is underneath the hardware control (config,
enable, hotlist read, interrupt) is split out of the PMU into a small
per-instance core, and the PMU becomes one user of it. Then other kind of
user is an in-kernel client, which gets the hot units as HPA ranges with
the count the device reported for each.
      
The DAMON side is such a client. Instead of using perf, it reads the
hotlist from a kworker, at the interrupt or by polling for devices
without one, and pushes each range into SJ's report queue with
damon_submit_report(), with a count added to the report. A DAMOS filter
then lets a migrate_hot scheme act on what was reported, and under a quota
that cannot take everything it takes the higher counts first. There are
no perf core changes.

The reasons I went that way for CHMU:
   
    - The device already did the aggregation. I want the count and the
      unit's range to reach the policy, because that is what a CHMU has
      that a sampler does not.

    - Interleaved regions. A unit of one device is not one HPA range
      once the region is interleaved, a 2M unit on a 2-way region is
      hundreds of ranges, and each has to be found per record. Your last
      commit says interleaved regions are not handled and the records 
      keep the DPA, which the backend then drops. My series has a DPA
      range to HPA ranges helper in cxl/region that does this in process
      context; it would fit on the drain side of your path as well afaict.
      
    - When the consumer cannot keep up I want the reader to slow down and
      the backlog to stay in the device, tied to the scheme's quota, not
      to a buffer size.

I hope to post my series in the next few days - but getting real testing
on a device with CHMU like I did for the pghot experiments might take longer.

Thanks,
Davidlohr
