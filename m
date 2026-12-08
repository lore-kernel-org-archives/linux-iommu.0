Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697579;
	b=uWXQhMgNvZKwrn35DqllZFqoI03vPjtZq5U6PAKoFIcpHKa+fgp5aBvonC5AFu59JwNe
	 GD/0DaMrKbGCtfVm1EVGH5e5zPXmvzdCO3t4d0YvOSk7PdAGoGzZMui310a4Az9A86us6
	 JciR7NCMB2AnvzgCIYTwXZ/TnbiK6MLCKXJ1J2dJL51CuF25fATdMf1+XFcF9ygK63XDg
	 GtvDWjSg7pvKrnU3Q3MiaHu7DqDcPprmofahgCQYr1bB/MJXFT85ARSaN6vZ8XFn8NdAI
	 xvRGzgyvt/QFEsewTGxfWdLw74tOrSXN/MOiqd9f9e0wR/iqakn1dKBguZ5YmubGqbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
	b=eyePonZcxN1HcQElogSXyTj437RoecZcrUzfBBJqDQeI0wWY0i2APct+xrAkhD9r36VS
	 IxJqWLgAbW3MJzhWsxzX4heN1Sv3Jmvt0CVHsHBpoar9ZU6YHNnTfD4dKgxgeE7QP+axd
	 nMUuPgW/bFSEPOwTg3c1eNUxcQMB0fgdLBK62k4xCQXAkE5Ncr/4Vj147jGuQAOTpEEsS
	 BmaWzJQitCWht7+lsxbo6yQVYXV50akkkb82QOGQ0diZ8xrCuTFDBhEcywO6oDLPYXtPI
	 SFwnb+eG5qYcYXZA1Q7/8no8oboVE3jQufDA4EyPxtQqbaVizjBXhykNXJh2/5rTl3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVnEfZcm;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B778D606A31D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 02:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B778D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVnEfZcm
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f02f04a426so31674925ad.1
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 18:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796697578; x=1797302378; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
        b=fVnEfZcmwRBo5MGqP2Z9mJALRH8c7qDex0qvpQKImMw4eV6RhdQUeInCqKxKa3pehS
         FGtCR/y+5fsdFT9MRRlXhmTSCc5viWEMsYJTeoj0YhrJhgid5rOL8gPQb7/dWIs5omcH
         l4d2y+BVQxUPAh8x8FamKi1XyWomsbnfFOjXeSFFDBPYVgyZCYmKliafovl3qDHH3C8P
         6wAOlgcBraq5pOY7OXgIvGGtjP4QtUf51XLLwU3NCNWOu8TnUHjBOBpHNzN+tZ1nAcH0
         HUzzXSrq04qvdMn9SBbuIJp8qzPg4oD8XmcvJRbU7qzXEnkNGP4aOHiGu1lIPEAn2j2Q
         3g1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697578; x=1797302378;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
        b=ejljiyqLbGwiHk0PtDFdQ0O493Hf6NXhvKa1RINtcz2/2baThqoTHxzh1n7pNO4bVs
         4lPuclPlwn6yHNNZi0KCDFqozcFhrYCiO89XzKrYSAZ9Sp/FwmaLOsWzYzixVhUpSUL4
         N7Oe8u3KJxAi2b0oDhsVZJJLd9+aa9fn3+3BTNgmc1YhQD8aJtf9XFx4HbMi54wIuJ2z
         sm6i6dHUIfk+igjpD9WSoBhnS770OCPcGLnebcjDUlxTCQu5Op+9BEI/4AdasD+aGqgz
         M0PEHu40A7HMNP1MruaeODGuEPUe/wUSbEBJdwb/+6hMooPYXQdt6vP3rGUAW8tHi/dO
         VBCA==
X-Forwarded-Encrypted: i=1; AL+hErGLepEpWDScW5y/yFuEOTUjQOvGPLEXVD6C4oKw7BICOT6AF4iLp4RS7WWYqfrHpvDT00lz2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5MjijbeifaBP6Nxs87wofJ3cgUGKuMNXsUl7fQ37pDljD5msv
	SU7vtcaB0TSUqpUInd06KY+gvTKfRGdKvXMRb1l8gM6v7cMbXw+mraLH
X-Gm-Gg: AZFdTZcnDyr+eJHUMwqK1GO+vsfODokaIEC9AQ8djVJd3cWh9tkAst2Y6JglaxF7a0Z
	HHjXQoDnsj/0ltFuZeJ8Z6EVprwmyiPhbAkJMSwzvNHYBlBZylivTGW9JdOVKYUIXBuLk2dreYz
	gjUzGeAR00kFItJoInm9UgQz6rgKkNHFri+E0fbKF4laA/FyFbi0INUZMG3RIcL1wggMqftcGeu
	Lwb507UoQwRkm7NCfKefuEiY1fTSshVKHIg+qKcKbrwkMryAPYgnF8HpUfgRh+USZ2JRsg9QVKx
	W5TLiMtptw854Psv8XHNhPEXq1WF1XgqL7N2Sjr4mOqB9Xz1cgkcgGaETpCS8jRlYLTnpB9vrac
	rLg3bKkQKrJ2qyYy+Dluxp295SrzKig9CZV6MJXBf/zYwfN2M6ojAH7pWrUp5Z2JmnqMAzKumHh
	jGpobN2x6z+U6N+wlurz0CL+eMW/OZ3VBok3J1wHNB+EhPpewpnFzEo8v1rgEIM2JAu1/BAFy7O
	jioUPuX9HKPllgrD4eDAEj764goWTFlJQuuOOazoa0fh0y0NkzohPscAeo0GLya3/AAu+YwJQJo
	MQrcNuRS/BnvlYK9Ro3QH3hntFMRWRF7Qf1NxKbdU4f1UNDTX0FC5dL1zkczJpccRrH6Ra0X8GC
	LD8V8Hy6vmO5wPywjhjX5Q35rN6txiAsZo8M=
X-Received: by 2002:a17:90b:590f:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b5e06846a0mr11252156a91.39.1796697577991;
        Mon, 07 Dec 2026 18:39:37 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca88sm1772838a91.3.2026.12.07.18.39.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 18:39:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 02:39:36 +0000
Message-Id: <DNF04W61TCGH.P1DUPLYG91Y9@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <kuba@kernel.org>, <bhelgaas@google.com>,
 <robin.murphy@arm.com>, <saeedm@nvidia.com>, <leonro@nvidia.com>,
 <tariqt@nvidia.com>, <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 04/12] net: bpf_nic: Add the PCI driver
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Greg KH" <gregkh@linuxfoundation.org>
In-Reply-To: <2026120844-marlin-abroad-828f@gregkh>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-5-alexei.starovoitov@gmail.com> <2026120844-marlin-abroad-828f@gregkh>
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

On Mon, Dec 07, 2026 at 04:01 PM Greg KH <gregkh@linuxfoundation.org> wrote:
>> Add the PCI driver. It owns BAR 0 and the MSI-X vectors. It has no table
>> of devices, and binds through driver_override.
>
> Ugh, really?  We are trying to get rid of driver_override and want to
> taint when that happens.  Please use a real pci device table, that way
> you get all the proper functionality of autoloading and the like.

I cut autoloading out of v1 to minimize the diff.
I didn't realize driver_override is frowned upon.
Will drop and use real pci table.

Say, vmlinux ships with two drivers: mlx5_core and bpf-mlx5.
The question is which driver takes the card.
xe and i915 had the same problem, so I'm thinking to do what xe did:

  bpf_nic.force_probe=0000:01:00.0       this PCI function
  bpf_nic.force_probe=pci:15b3:a2dc      all devices with this ID
  bpf_nic.force_probe=*                  all devices in the table

It can be a comma separated list with kconfig default.
bpf_nic_probe() will be built into vmlinux and gets to probe the device first:
- if bpf_nic.force_probe -> load bpf_prog
- else -> ENODEV, mlx5_core takes the device

By default the list is empty and mlx5_core takes all devices.

> Otherwise you are attempting to do all of that in userspace and that's
> only going to cause problems in the long term (i.e. look at the mess
> that dpdk and virtio does with overrides...)

I don't quite get the dpdk concern. People used it forever and
will keep using it. The only way linux can compete is to be better:
more flexible, faster, etc.

I doubt bpf-nic will eat dpdk's lunch. There will be user space networking
anyway, but it will make it a lot less appealing.
The key advantage of dpdk is NIC in userpsace, so it doesn't crash the kernel.
That's what bpf_nic is aiming at: safe(r) NIC drivers.
They will be built into vmlinux as light skeleton,
so users get them out of the box and enable with bpf_nic.force_probe.

But the bugs will be found and we need to fix them in minutes without
affecting user space (1 second to replace the bpf_nic is imo amazing
result). This bpf_nic_mlx5 user space binary will do BPF_LINK_UPDATE
to replace bpf progs and won't touch PCI.

dpdk folks might be able to do such 'live NIC upgrade' too one day,
but they don't have it today and that's where good-ol-linux takes the edge.

