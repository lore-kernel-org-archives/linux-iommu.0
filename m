Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796553868;
	b=uFpet8TxuU/EYAe9QyUlsLr/aHbspHB+5+u5tOxeoXaXw0QlQ+JT+t6qIqdbLb//yefq
	 0NkUGT+oPpZjL3Izq6+OnUXPiJs3x0dElKU+L9F7MmvDNcuxK/iBDDC7NBOJDpOWju/x8
	 2k9zhRMzDxKdrFGFeqoXEQ8MEp/C89C+Kqlm3r+h8KaG1R1QKGlUly7ZiH+KLuSDTRCn3
	 90c1sbvb2TrYTBywd1DaDj90mSPnxuRS88nFaZ7FoV1hrWn/jud1lHFfQZgaa8NTiwYel
	 SV281oi9O30bvZE3FasB/ih/s9VRXj+Ub4JYr3hf32BuUDP49lPELzWHmExBRWBv0kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553868;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/Qu8PW8CXxnxLSl4OoxbynCXg6EZ018BQmYQlzkaHfA=;
	b=ao4FJ5LeBmpfBH10ULrpxyzXyi5pVTNAWNlpPUtZFnb6Jh+XpWrYqNpVZBCm4jkt8S0W
	 S2ejHFmn4Rn00SkcCRKSJ0zGJncIV9f5pRIit9dfDzQCHyJH624PUPQHs4eN4tIeUpyxd
	 3hI4y5PPCrFBtOYOS97DILLng+rrxnofSkRZSy4nUcAQv64w8iSbwUeaHgXpdx62ejoKL
	 chrKkAVpbgydkcY17CHq2KFGteKMWCVqKSO0TGIMlSAdK+QncwgYgrxRlnu+QMdIQODzL
	 u0efI+uaswobU4bbbU/GCNkmWffDhgW0ov1i2frT3BufQHZjuBNMStPfvEN6IysQGUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mSmVgN5T;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A604C606A31F
	for <iommu@lists.linux.dev>; Sun,  6 Dec 2026 10:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A604C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mSmVgN5T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/Q
	u8PW8CXxnxLSl4OoxbynCXg6EZ018BQmYQlzkaHfA=; b=mSmVgN5TJ1qKwB5WZj
	T9exyiSrvAgeJcyQahjbHNjn8vmYaPlA0c2uXaNhKVytH7po02zKQMZmiqvoR6Of
	aZUWkn7FgCabwaYycs7QYrkk0/i71hHnt8Lm9d8X5i/+Pt+EToPcFTFmz7r8EYC2
	6bFvc40+GieGeDzyZwMVPjKks=
Received: from CATOIPAN-MC2.tencent.com (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDHHBwYPBVrLjN_Jg--.45673S2;
	Sun, 06 Dec 2026 18:42:33 +0800 (CST)
From: catoipan <catoipan@163.com>
To: baolu.lu@linux.intel.com
Cc: catoipan <catoipan@163.com>,
	David Woodhouse <dwmw2@infradead.org>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev
Subject: Re: [PATCH] iommu/vt-d: Add refcount for context entry
Date: Sun,  6 Dec 2026 18:42:12 +0800
Message-ID: <20261206104214.72811-1-catoipan@163.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <f9b1b764-8276-4022-9fcf-93e4d2fb8ac4@linux.intel.com>
References: 
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-CM-TRANSID:PSgvCgDHHBwYPBVrLjN_Jg--.45673S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrtF1DJw4fXF4Duw4ruF1Utrb_yoW8JrWfpF
	1UKF1jkr4vg3WfAF1xJayDtFyUKw4rZa9rCrnxWry7ArnxXryrGFW8Grn8u342vr1kAFyI
	vr4Y9r12kr1UZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR1SoLUUUUU=
X-CM-SenderInfo: 5fdw0xxsdqqiywtou0bp/xtbC8Rk1S2sVPBnpPwAA3b

On 2026/12/5 16:57, Baolu Lu wrote:=0D
> Did you encounter this on real hardware, or is this the result of code=0D
> inspection/static analysis?=0D
=0D
We don't encounter this in real hardware but encounter this on cloud vm, to=
 =0D
check whether this will happen in the newest qemu version, we compiled QEMU=
=0D
11.1.4 and test by unpluggin a virtio device below the PCIe-to-PCI-brdige. =
=0D
And the guest dmesg shows:=0D
=0D
DMAR: [DMA Read NO_PASID] Request device [0000:05:00.0] fault addr 0x100100=
0=0D
      [fault reason 0x02] Present bit in context entry is clear=0D
DMAR: root entry: 0x0000000101bb2001=0D
DMAR: context entry: hi 0x0000000000000000, low 0x0000000000000000=0D
DMAR: legacy mode page table is not present=0D
=0D
The critical xml in libvirt is =0D
<iommu model=3D"intel">=0D
  <driver intremap=3D"on" eim=3D"on" caching_mode=3D"on" iotlb=3D"on"/>=0D
</iommu>=0D
the dma_translation is enabled by default.=0D
=0D
To resolve this question temporarily, we config iommu xml with dma_translat=
ion=3D"off"=0D
to disable dma remapping, but it still leaves a risk: we don't know whether=
 user need=0D
dma remapping in the guest, such as dpdk.=0D
=0D
As for what you mentioned "checking the alias device type", the attach/deta=
ch vfio=0D
in same vfio group follow the same way. So it's difficult to check by alias=
 device type.=0D

