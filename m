Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126875;
	b=p68zBT6J6CDAshe0OBKKrgln0EsIYLpqpAO7eP898nM577QnbOaRG+VvyQ3S9Wbqragh
	 CDf+YgHCoeFva6w28OdSvvfPA7AyynsGMELhoROs3p+XKPDtgQ5hOFotIcU3Qdu0cYoB/
	 YWz0LklB+vkDoT5xlPqdMPh0oU12lRhHHxX412h9FqSYwQwMuh+kQMCUAIa+6hNoO4cU+
	 JIpl2I3DGzGUobKZqZWZRTiAh4sbSY9uRc8sqJMcnOVyU+p8Tb3fR3mGJDRE9HH7SaMPe
	 ZeGwWSgQlLVumLT4ID80w8LMbcUSwYQKIQruIzbDYDKXGP6Zskbwy6QMFpqnwcK5ivw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
	b=HNW80Ax7lAvE16gIGR547hmkN8KxFq/7IaEGVrN5iy4RrYbzdtM9jecAQM6bu9J9UtGc
	 aroNFbYTaEV/Bp2QiK+8haRoqiwzMdpzufUHAPpS/osWnrlpu6Q605umRLfM6dxBsfsOw
	 jqhdDsHVXumh1SaquJuekB9jUEBQES+E/hixpUu33nlhHnVHCgJz0CYwRmKyjk9BwC7qD
	 gfSW/bhOHiiZ2qI3GlWgzlVTU2iBKRaHn+nfC700rJfFN/KSl/USvcOaVBaFJ1KObytQc
	 Ux3Cv9ZOpL15AAqX4/uaUQ9cPs2wL/spBbhWe0q5N0nFXYxuajVhF37RpWLaEAe80pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+FQ7D+J;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D8F606A684
	for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 01:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D8F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+FQ7D+J
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1194314a91.3
        for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 17:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126874; x=1797731674; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
        b=w+FQ7D+JSvaZOoUz3PZXG/35TzdtYAvq9Th3qGwS8HUdPa1+WF+gKPVfF1FgHjEhRf
         dfXjdQfE6SW0Wdn9ahnjEjUnMCPpa09iGqVj3bhfnlJDsS07imvS1JvEODZoz6YoFQc0
         amDqK4vr03DabfgtZUve+8BvFCAwFW28Xi6ujbv8M5foJDbs7UzejDeJCDVMVRS/iuUD
         2rsUB2fw/XNSjtj/fenB0nnWq97p15KEwIBOUSqlv93F4i5TuVNxEMKWddZxzQpeDzEQ
         96WMF/s1+CnTV54CF/OmMkH34TqRN82H2/giJZDqyfjZc7pVmtR8yb9F/TT81YUxAa7E
         BnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126874; x=1797731674;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
        b=zPj6tTPyHzVJmZLirv7w/qaV6Jba7ydnhysOIpWgPBWWz+1wXFGal4jTuq5f8ref5o
         dilgQkrWCpuGLtujEsd+LyBd/B9Q/tJ6+pB1EOP6hh7Kchnbfw8zWfeQTJ3gQ15CaarN
         Ma2599hGC7ctkQHZrOKBbzC2zw2EVePu6dIvtupplcs/uRa3gT9vkRoMTtEX6QH+tK4e
         mzUD65LXTiBU0s1D75c2nZvQ7m83x3U9JTU0cxzmUSmBJVPsC67hVr64OkyWEpVam+oy
         LjCNoOmg+imG9xvQns6QYyk52iHjVVaun7mU+dcdaHqYw+FrnFsznDajNRhPSqCIffak
         C8FA==
X-Forwarded-Encrypted: i=1; AL+hErHx+8r8pFgfn22vbTzgHBMCpcVBFhiOUcUgZcndkVmXJgY2sJtHE+ISr4gWIlDpBOB0mRgiTg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGwVowbz4UXhgjHmP9iMD4rFDMRn1Xv6fPgUBIO/y2XlrN45oIO
	umooiV7CRdhBynjUDceEBep2Qvyqq9R5GSB5LDbPYvss1/enpV4/wb6K
X-Gm-Gg: AZFdTZfuZCKjzBO2sO1gtMqAUcXc3EtRDz1v01vCrmuwJJJ0mKiBVqzXG58TXLF5txm
	BU58jG7Xb3EJy5tFGWD5b6T1rNE8LV/u4DShiNX/UAtaIqWhIHwnjwNqRqbmGpAj3yQKgJryani
	hfSif+86awucl4AbrypLGnPFY4IBc988D49xVA9dnolLHaopsvHgZ3HrMe6GGBdaoibEihruRzv
	U3rZBCNF+gHR4TP+q//52+RLynU/c65xqGOvbltk+cIOO+eqZBHX4jRdUDqezxl1cBS1GIwkVaf
	tyUIyzY+udA7DDnD1wF2dE0LQfSXD1bpNS8/MBgBfVY4/QafoOsmDlRMWMWDmMjVN/D3wxY+Ieh
	D9mZCra1/HkJHJyOfmp79LWWiIgyf+u2RG9G7V2HBya2xrsToF00o+MeyuheW+Jl4w1HhuHi8Q3
	F9lebwNSnHlxQI4nsNwnf1cpu+tZ61/bPvSMaoP+Alz7Lij1bDJ6JKLzmnlGUygNFyY60te57yr
	TOyQdDmJHdj3P1tCdQkSh3kzwOnfbldCZqrwqjq+eajCikyZtreaaeIpP+xRd28AbYzKgzpGTqj
	NUUG9M1LLMEZOubmhBu+nUA5EDyFV9w7R515hdXOpmX2VwOxK8rsUzOHeqQIIXhYkhRVjiy8Mqg
	tMiWp1a5SwjtATIYp1CRMMAJN+er/i7jjLg==
X-Received: by 2002:a17:90b:3f10:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b8e9d2c08emr1854160a91.2.1797126874104;
        Sat, 12 Dec 2026 17:54:34 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4897a2sm9833947a91.7.2026.12.12.17.54.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 17:54:33 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 01:54:33 +0000
Message-Id: <DNJ8B44JLISI.1RNTU4W4IHU2K@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>, "Jakub
 Kicinski" <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 "Saeed Mahameed" <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch"
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com> <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com> <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch> <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com> <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch>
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

On Sat, Dec 12, 2026 at 08:45 AM Andrew Lunn <andrew@lunn.ch> wrote:
> Which is an interesting area to explore. Are you trading one set of
> bugs for another, or are there less bugs overall? From the users
> perspective, the kernel cancelling a bpf_nic op is a bug, even if it
> does not cause a crash. The MAC stops working.

MAC stops working _for_a_second_, the hosts stays up and TCP conncetions
surive. That's a big difference.
If the bug fires after every restart then yeah,
the MAC is down until a fixed driver is loaded.
A driver in bpf_nic doesn't mean that you can be sloppy in writing drivers.
It prevents attacks on the drivers that developers didn't think about.

> You will need a fuller coverage of the API calls in the MAC driver
> before you can answer that, one that allows you to reconfigure the
> rings, change the MTU, etc, which then gets you into the territory
> where you can see an ENOMEM and need to do a role back.

MTU change is already there. It doesn't reallocate anything,
since rx buffers fit max_mtu.

Ring resize is not in this series to make things minimal as I explained
in the previous email, but since you brought up it again...
I found an example to what I was saying earlier: "It's hard to test"....
i40e allocates the new rings first, as netdev driver philosophy demands...
year for nine years its ENOMEM rollback could free the live tx rings and
panic the kernel. 
Commit 4957f668681a fixed that last month.
And i40e as bpf_nic would have prevented the crash. See?

