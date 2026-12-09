Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827782;
	b=MHhs+OQ3GbSd9muxoU4/Jhp8RK1TqbrlSXro5YwkIuteXA7s9R/9YLr5rr27CGQp+33t
	 oWEnbwi//8TWIyvXqUtEFB89pvqFXlALn4XwPt5cCj2IankKxIky8nd9lMf3Pod8516w/
	 IQ6D5efL4URwJuWxAHNAQlW0dmSNl6uz6PS+D/moYNJzrnjXfyWGp8ZcA0STtrQX62t1h
	 AkippNoCI7x0bahbMQbY9H/yJ/8oVeNLjKm+A/ATp0TfxCBDRZuA2KINg0APnJuII+0O2
	 2i1sgcAjOrYT2OocH8KgiMD0+2UYYPd4iclMGL/A2LtR/6uDm6hbWUi/4sProoXZ9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V2cnjaWcxYm6KG2QlZT7fFHWDO/aT1cW6tBqZ9dqrC4=;
	b=WXr9nN0+TPff/HCPrzCVZiR2PB8B75Mz7k4XdPXBihrJRcoRXnHi4Lk2SlBSqBROg+aO
	 7KNpgTEpcrJt76xjfNI0j2Dh7y8ufBSDeu0/RgesYKdtAizPcQ9ZhYJAhrYZpBS4AuZTi
	 rJ6KV40Dz+V62TZKA9vUvkdxID/hOFA2JftHBijyB3sShyiMjGCuVo+4ZmFhLv5zLKX9j
	 luex/5xUF2tpnWWmmBdw+Hngtz/MhM0MPvT54iR7yO1I5WT3sK/iAmLT8HBTS7QGckohu
	 YFw4IiSD9DP0WKtkemYRTg0h+/E6+bjyf1nLlUAOin2RFpE0og5wPGWDsTF6J4qt85A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ZxT+GUbG;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D71B606A32D
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 14:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D71B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ZxT+GUbG
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55d3563e50eso10899511cf.0
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 06:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796827781; x=1797432581; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2cnjaWcxYm6KG2QlZT7fFHWDO/aT1cW6tBqZ9dqrC4=;
        b=ZxT+GUbGWisZ0UlqmwWOiDG8dugtmdS1i2nLUj4Dmvlvxf+b+dTl2zxsO9zHgqpVbN
         ET/lEoMXVQ5x3PG6Ph/jDhSYoL7fZpAAfFHIpMFUGWBQbrNWR110WeOBpe3EospB0KvX
         Dc+av+Teokqr8ZleBEtEbfesLY3YgGTjBJq28ezanlVgPOZK8i/+fWvNhDKx1LCDpM+z
         Hn5/JX8PqFsF1w72I5/Fv0qFNsNfGVmeb6MxipatIrJNQJRxJvEr68DnWEJaMslapWAi
         dxkc8HmR+IVkQx4XpPrhZEhsAOLnevT5P2shHAOIIz5JJzX2AtTdA0DId8mx/BJmXSfY
         K45A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827781; x=1797432581;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2cnjaWcxYm6KG2QlZT7fFHWDO/aT1cW6tBqZ9dqrC4=;
        b=Vv4ZMHUIWytMxL5WM6fDvmbF2OiK3uagnSPhn0OirK6R1ZxanSov7F8xlK5mXSId5J
         qTKbHc0zdHbpA4CDaXmXxGhB7kMCPnjoo+cGn7WpyxtWdxqO3Jr7m/JcZNIUefy3ikRX
         LNH8D+wSg4kFekJ+inO3yJakanecX6W7bpXRsnmSVRwEaM7LzZijNECKHsnv9Qe29vgr
         eK3ylL6O/ZySeoqKT8J8J0fUnvsJOBDIVkSoIcFK9ZE51bWV4zY+neyW0L5YBOsMZjXk
         tul1nGOsuWL0gx2rGKdljLBtt3+Jw7rkbHt0SFFiDHiIVARxAIgDXhzXYwuZOaOgpPce
         8cIQ==
X-Forwarded-Encrypted: i=1; AL+hErGhiOYqCXQJ/YScrJcTHgoVHPxzWODWpKk+s4i2UpljfJI82ac2UufeXdkcGLq0CQ7YI4vp3A==@lists.linux.dev
X-Gm-Message-State: APuU4Z9+3a0yxecXhWS0Un1hWpOYe5Fzr0w2K0+Bry1cjLg8Zasq0yxZ
	CcPhUvLpz3yeBrXS8jh0k2Ecwvyy7BDfKHKLT03WIEPohCCa4tKiCP+Cl6Am6luxAXM=
X-Gm-Gg: AZFdTZfVxpDOuY3PJMaMST5/CoH1oo/tUzpLyCFvN5R/wFAIDjwKH2Z6b/3bmhjA6Fx
	vaDfzmswZOL8Qk9jCTRTgcUi2QAyWW3ed4RdzGd15/xJDJQO5tz1G+RAngwL0uZ21QHCFpy3hq5
	0mvKY4GCke4vj4qcL3kr6AwMQi4Ddxh0QqAD+a2pvpiCjEzVl66pIQeD8j6DcoKGoumPXRTygqc
	UTRc4gEStk08dRdwCwwYYpa1+T0reMPtXAykq/Nj45sD8WU8gAaZogGcjl1Muk3I5CwhRj6ArZJ
	CLmPXJVQZq02smYoQZCzUOV+mLnks9ClqCkU/nuoZSt8Y2A+79R5NrZ6nb9UkbaUvPvCnxUgpQi
	mQRjfhGyy+1DPeLVRJgpfXN5dfCJdqClaSisqMFxo94QmSnHVosm2n1cAenw9pTLSkpCSRKaa/O
	BWv7E2tEodJI1+qjBWQ6Xv9ykzEl0d6az1wdAoCO57hHIFPBLMs5WyX94uyKjWOoEfZLdvrzazo
	11GUB5Q4FxPLgYUkKhC6lvF8co+ngUhMQyDlsxhH49d8MEUsO6tYaDSPkcZKXiHzXVJNSGdG+zC
	736muS4nnTHkaaZPWQ749JSjHDK2gDLCys8q//9TM6Ivr2Qtr+dVvQ9OO+oWhHvTXrnWhRoprBy
	snqsFPcrq
X-Received: by 2002:ac8:5d4d:0:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e7d93f207mr40535451cf.10.1796827780990;
        Wed, 09 Dec 2026 06:49:40 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4a1a34sm22899731cf.24.2026.12.09.06.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:49:40 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbIzD-000000074Sd-20Yf;
	Wed, 09 Dec 2026 10:49:39 -0400
Date: Wed, 9 Dec 2026 10:49:39 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Pranjal Shrivastava <praan@google.com>
Cc: Mostafa Saleh <smostafa@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Daniel Mentz <danielmentz@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Logan Odell <loganodell@google.com>, iommu@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/5] iommupt: Introduce IO page table shrinker
Message-ID: <20261209144939.GD1074888@ziepe.ca>
References: <20261001230219.818128-1-praan@google.com>
 <20261002150844.GC3481470@ziepe.ca>
 <asMuigioXmHZmjO2@google.com>
 <avG97sxE2NFZFtvE@google.com>
 <20261109145250.GO663069@ziepe.ca>
 <aw2Xw-YHULUaP3Iy@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2Xw-YHULUaP3Iy@google.com>

On Mon, Nov 30, 2026 at 03:35:31PM +0000, Pranjal Shrivastava wrote:
> On Mon, Nov 09, 2026 at 10:52:50AM -0400, Jason Gunthorpe wrote:
> > On Mon, Nov 09, 2026 at 12:34:54PM +0000, Mostafa Saleh wrote:
> > 
> > > I believe there is a value in supporting other users beyond IOMMUFD/VFIO
> > > (eg. DMA domains) or even outside of iommupt, I haven't investigated this,
> > > but it's worth looking into either integrating the "iommupt clean(gap)"
> > > idea in the IOVA allocator or more generally rely on refcounting +
> > > shrinker (or other method).
> > 
> > The main point is to avoid the refcounting because that is going to be a
> > perf negative for everyone..
> > 
> 
> IIUC, we are also wanting to avoid refcounting for observability, right?

Yes, I think we can lock and count just fine for that purpose. A new
iommufd ioctl to query what is under an IOVA range would be
appropriate.

We don't need to maintain live counters, IMHO.

Jason
