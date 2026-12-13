Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128097;
	b=mE+iLY1OMbJwFuqsdTt4j9bKMw9LcQp9dRkZ2CMxMJESBLdDMMS3nsqtkP0/GueW/RfR
	 Roa0jq5outecrMaR7CXDT1w83HhmRvkoWiu5pcSBODUAcaGlFcraIAswe1RY/COvhSaXD
	 7Bncz+Dy/YEFN0TFCzq/ZVZiOUYTKd6HX97iSQhPi3aQnG3Q405K1fi9a0n/ScB4fGl2E
	 tbVAn3i2RC0AGB5NSy00B2W9si3ULgHgELHnA2T/CnHq0151+bIb+GHVS3dSDnPvHfKIf
	 PE0UWhXMCril5Hs9/Y38wITfJtKLB7VdkPOcV9xyp8k6kXD80dZXjl4RteVv9VVZ8og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=s4bOwRl/s4KPnG22RUvvynrCledqpkPVqhwR64l5cfI=;
	b=wQsHF8y7Y/zhAsilzjLV1STfruwTz0GIi/+NmiMG6Ir/VmMI8UAjbWKmryg7oH49/KAh
	 PquUxpENr96K/G9L81GXNjmVrOT/Vjhzp1/EEUhjdCohqSfTVcNPyG4z/3Ate1gs502yj
	 8GB1rTShqR62ADoegoyo5G4YVp/2VqghuQDPcw+Mzd52Uj81qTAsp7wU9x6wPH10TVYvY
	 aNbAXEqniu/nJhHTYi7Jm2WYkAfjJZjqlLnc7ZnS9FmqG9UByPZj9o5K7JT8hpyVWK7jp
	 q2Nk45wT4vv/149vIhj+vetGxpzzSJA9dsjDm4T2f6mXgekHim7HjeLrvB0KG7ZZJqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M5VgN/AZ";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E551606A325
	for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 02:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E551606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M5VgN/AZ
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce14f644f55so868515a12.3
        for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 18:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128097; x=1797732897; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s4bOwRl/s4KPnG22RUvvynrCledqpkPVqhwR64l5cfI=;
        b=M5VgN/AZiBh2j9m1CnzQL2CATkW7nCi6fBlIrLSQSuJ/WpZs0T5DPzvj+HAezrFvmo
         7rUMLWIPc16HUlny0VgQ7VxeTDRS2TFvdMe3s958BlF501BmGLqGFlHDYmE+oll6+h73
         0cBahoC5eUIjFbvtfJD9NlEdsYaJJ3X3QW7ZSjaPcbgRhP7TKczAPK8fjErcaTrsPxY3
         zr0VfliZT2shdfpjDdAu80x9VaNDStilUrFCoV5AmIZxUPYg2O1ymdg3r4SfMKJbnwJ3
         cVx8u1QgnCf4UyyVGrC9xlsmdZG0P9qItvs6wZCnZYcqgvoRsQJSPf1LhuJnIBMfwNNx
         QGkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128097; x=1797732897;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4bOwRl/s4KPnG22RUvvynrCledqpkPVqhwR64l5cfI=;
        b=kXdIXvoQRCU5z3RrV18oy6M/xQ16S8V7lH1lq9Vu3Od79XN6xiKHiBB7hrkwt59NZt
         qOwFonGZVm+qm5x2EHR5s+AEfd1H1y6zkvMRmwGxPgzCvA5sYQDItiCLXVltJL5giWeI
         QDODoecxWMEhb5imi9WTpCunMdOSqSe8yF9Q9VdeqCgyJf1ppot9Yv9ljSJiGkWpQleX
         R+9bSiGhIVGRPr2+HmOcnZC5XYDBJPTpb0T6UWCoI09YrQuoM0KN9KYvlRYC8idFUWrT
         3XeQMYtNPISMqJDD1yY7Fq4V+Xf1cv0xwCXFFlrhG/M1D+7J1TFQzg62GVyvHmLy0REN
         wx1w==
X-Forwarded-Encrypted: i=1; AL+hErH8QrczwSZSDA7vr4ahL71jhc6HcP1YidTi9ZupWsB29YjNS6WGAdH0s/EinTXUMhY4WK2IbQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8CwXBKVbO164IV4CgQ3R+w/UsY/JXlJ0roitjGmFzFB8mNx2uh
	jp28J6Z32wuNa6Wozmm/M8ytCxYDILuzVLxHUM2SLqrksxNsPJV9zlONGCdXMQ==
X-Gm-Gg: AZFdTZce/8D+s3Hg0Z6vCE3P0Lrg1jlmhSt1FXtdk0yp64KKD5M76hauyrcCL6A21UV
	XcLb34p/fOy93mrKKnkZ3E7ClOBEMexLHc0vX3NYtR8HzQceuYAp/HgfUUO2KOEKjUEN9pxGVVh
	bI0wUThTbEPtqlHaFhjT29jQR/1Wg7UAPtWJWGCTZczUPTOXkBYA/L5GpaxrZiMh48T0cLFulr3
	qEF/vYHzOtbhE430bygv5E0ujGRStEvfudh8zMvxxbodW+pC8DJXk1LDNymgcoCz+jrYpu5+URH
	8RYWENY+VuZYt4pvp5dW/DJ1yTjcDSUoAggBRFDnny0gSSwRRtb4gnMme9v7ZGdp9GPmVeatdIn
	SscTn28HZaanDSaupktSTUCXbqBexq3I4o8lkIgdOZOf55dUKxnwqLPEvOeKYFEVo+bSYX+hQsW
	3FoLR3rjV/DSwP69/5Y/HzkGTN9ztXo+wwsZbVHJt25CDyH0scfLiARdkq9GU/jJqfUeE4jh2kA
	w/AdiaCwNfKK7j2yk97crtmJtO56ARe9d6Y3T7sM2Qw0T4PEKxZ3KrurzzPjc/w2aE32mMnlySt
	UhCj1/Md1c+5MKg1U37QqE06LVeCY7uXb/GcPdP25Txk8GpNIg3dBHhu+MEKLYgq+UyQ+f6YVPF
	M7WNoPT5/cwY97H9KDltTQ8Ny/P/gd+4eRhY=
X-Received: by 2002:a05:6a20:244a:b0:3fa:2a08:8fb3 with SMTP id adf61e73a8af0-42340b2aademr1841712637.17.1797128096526;
        Sat, 12 Dec 2026 18:14:56 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbb6e8fasm239380a12.1.2026.12.12.18.14.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 18:14:56 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 02:14:55 +0000
Message-Id: <DNJ8QPPJOSD4.JM1R6AHPUH9W@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch> <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com> <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch>
Content-Transfer-Encoding: 8bit
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 12, 2026 at 08:36 AM Andrew Lunn <andrew@lunn.ch> wrote:
> Without statistics about the bugs, you cannot say you are addressing
> the problem areas. I also don't have statistics, but i do review a
> number of bug fixes, and my gut tells me, they are not in the packet
> path, but everything else.

ok. I crunched the numbers.
You're correct, that 1/6 bugs in the packet path,
and the largest group is setup and teardown.

The point is that bpf_nic covers that too!

A rough split of the same two years, with lockups counted as crashes:

  area                                 fixes  crashes  in this series
  -----------------------------------  -----  -------  ----------------
  probe, open, close, reset, firmware   ~730     ~145  in bpf_nic
  tc, switchdev, IPsec, SR-IOV          ~490     ~100  not yet
  packet path, XDP                      ~350      ~60  bpf_nic except XDP
  ethtool, statistics, debugfs          ~190      ~40  not yet, prototype ready
  PTP                                   ~170      ~30  no plans
  link, PHY, pause                      ~140      ~10  no plans

Obviously bpf_nic by itself cannot prevent logic bugs.
rust-bpf with Verus might be able to.
As I said earlier I'm going to implement drivers with rust-bpf
keeping bpf_nic shim in C as you see it in this set.
Then Verus is a trivial step on top.
And it will reduce logic bugs a lot.

> I do expect phylink to stay in C, but can you provide a good interface
> to it which reduces the number of bugs in the glue code?

I think so, but I'm not an expert in that area and I would need help.
We'll iterate on the design together. What gives me confidence is that existing
layering is clean.
Long ago when we introduced bpf struct-ops for the first time we did
it for TCP congestion control. Why? Because it had clean layering and
established api. bpf_tcp_cc just plugged in.
sched_ext was much harder to do, since layering wasn't well established
and kernel resisted pluggable schedulers.
Here the NIC driver API is rock solid and was there for 20 years or so.
So bpf_nic wasn't hard to do at all. The struct_ops API is no brainer imo.
What I know about phy fits this model. Adding phy struct-ops should be
straight forward too for a person who understand 80% phylink API and 20% of bpf.

> What about the NIC statistics via ethtool? Are there bugs in that
> code? Can your solution avoid them? And the other ethtool calls.

Ok. I did the digging. Few examples:
mlx5 (9a24799e219b), iavf (fecacfc95f19) and macb (72d96e4e24bb)
crash the kernel while dealing with stats.
The last 2 wrote past the end of the ethtool -S buffer.

Once I add struct_ops for ethtool in bpf_nic the driver won't
be able to crrash.

> No, ksetting_set, set_pauseparam. The MAC driver needs to implement
> these cases. And in general, those MAC which use firmware are more
> likely to get it wrong than those which have Linux driving the
> hardware.

I see where you're going. Right, bpf_nic doesn't catch these bugs.
With firmware, a bpf_nic driver can get them wrong just like C driver.

> Also, most MACs don't actually use firmware to drive the hardware,
> Linux does. You happened to pick two which do, but that is not a
> representative set. Maybe get a LAN78xxx based USB-Ethernet dongle,
> and something using stmmac. That will give you a wider range of

Agree that the set is narrow. The goal is to improve security
of NICs that are facing the internet or facing the untrusted workloads.
bpf_nic may or may nor help security of usb-ethernet things.
I didn't investigate.

