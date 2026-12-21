Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871038;
	b=q48HYW5cyhcU1zyo2/v4O8CBlEKGEFKTT5l20bX2QcWE5G2PTjTLFWbgChjTBaNz6PoS
	 sC4AQw4Vhydv9v3wMnF/i6CUO8LTb8LKpfJ5WdKPAKCxDQCYxd/CTZqEHWlQ7TpGWagGY
	 6k90AzJPZlvcGmJDZg4KamgEefdgxN06YR34NjR/nqJJv7jTmqrtm+VI7EUvytCEmE5Lz
	 e9QdfQ69avumL/xga6Okfr6URWZW4OEk/FdX9aq9ow7fGNsxS3CcwtEIdEECSdYIbi6f2
	 EY0AyObkB5Lp350ZsQdyNV6Xr0gtKJhW/9xKawpTf9dlVcJ27BohLOpzVqWInl7I2bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5EiMKPiWEFBFYq61U7lgB2NfFrzemsFZQnLZqbYbMdE=;
	b=ji4SYdovvj6o0fWz+D2bo9c3duo0Gho0m7nnD4vzYE92eucmmWX14KcYG6HQe0a23u6I
	 /hTeyMCBGn1tzNWVV/3/TYfe/Wtlxfb6haaYQGIJ7U68YZDylRFu4DQOb2YCHRvv+jCHi
	 25N5LhRJXXpbGcCYHL6j0I8yGey9XS+gJ5wjOmVHiEDLRhWBxCcVVVfBQg+RhKvelhc0n
	 K2auprBJTIIo1zQjVBXwMsqFqm8B0uSYelE8jXR2Jf/egara5+KqsQTTG/pF55ew1aC6u
	 Rt1KqRUGor4J47P+Jnwr/ZiklvRJJpfMAxgGQXPxOesm2vQSs5XMjd4czj1dl5WN/RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzpMuCst;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7792606A31A
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 16:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7792606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzpMuCst
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9543c361cb3so112826785a.3
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 08:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871037; x=1798475837; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5EiMKPiWEFBFYq61U7lgB2NfFrzemsFZQnLZqbYbMdE=;
        b=CzpMuCstNQ93O6wnTS80CwXQCHKjiFJ9ixXlARL7tCnLRR0br2IK8JHOUs8NoREo9r
         X+JWMJwxx7i3nux/G5MQpbL41CCP0R7OxLW4o1gLVgU4jHV2cQNmpU3EJPTmtcR88eUa
         veVEYgXz2L9pesz2S/jc5gCQfY2ylVsWOTowchTjz0Wic/HiL9FFbNAVa1ZxWi+7cICB
         w+eQA/WcPnmh+g7BrTquqjTpdHDHh9CTgRinTt3JDi6Czp3oXQCfvC/tw2KiRcAhHsug
         IJBIZ4PYj7d3ldiilH5iD1IwdqYEOZbI1rlBPROG0Of/j3QXyFnWjbwuE+8eJQqIzkYO
         lWzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871037; x=1798475837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5EiMKPiWEFBFYq61U7lgB2NfFrzemsFZQnLZqbYbMdE=;
        b=1N8QKtGyzNiCHXbHeWcoY6F+vO4aBXEeDquvRTRZ3s5DLtR6wKgEKgznZsiSB2JmjQ
         nhP5uXrxsznQByY8NZn27/TQYgUpAn4D3TLwzJKLRfMrLECJATeuWu9AccTsbmwcxwYx
         SgLrCMliRo+KKfWmk/XF6SMpUvwYo4NR9idtwPdRxZ4r1Hb75DeKZwvBL+kCfIzJCctA
         tPnk8rohrU19nKzu0ZAgJiMRbOmcm8emdUKf7XLXWn5Stwjjma/p47AuOiyVNkiI4EjT
         7k9dyJp2gUKhYTNL39f9kxfzfzPBF5KD/zLUyHWxIZAXgJ5SPGoTQizvKX1x/NOs17sp
         w2Hw==
X-Forwarded-Encrypted: i=1; AL+hErEAr8hBiUib8QflIG9r7GSZVrFE0Fs9AMJ5hxaGCgQTcTEKvuhYxbmDxSZQAYzeycgLbrMAzA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFCq178QVbpH+BwW8AKKlOdX0z4W3Jr+LD3wW6hLDtXZoseW27P
	LNmZvXweaOOf0epbtpvtAnOYQRU66DwMubQmsOHR2r6EB14hDxIB89oK
X-Gm-Gg: AZFdTZeW4y7EU2Y/C0QQ3LbwtBc64vou1JSvqNuI9PXid8Iz/Cq4DeKgBACmClEtkmY
	7HwnyYr5l1oF9qY1WVeD3fGp2wEHBmpwIF4Qg558FOUJuar8ttVsC0SxachHn0vqOYwNRx8kbwg
	YcMM4SptERZxfF6g/SCcb4p9mAh4Feyus5mC4HxYAAaBqaTawGEMiMIYDLZPJrwOOnyFbJPH1hj
	FFDAIpCydG8G/xX1Yo5lqJox4LK39rRk90JLmSr/itc86E3Atwyf1KN0qLz8d8I780TKqb7gQUA
	CfaXpygR2BkXFdJg1/7B6bD+xs8bZWqoU2B2N5cAEWmSNpXkKjhKwGoBEXHq6ZdMwtFN7aEXHo9
	A9xe0BHEAwGIBSlSUH8fYL1Ks1tmGzfofsmsu7HD7angxeAE6u3+SGTcjHNhYF/udK2F0jNm4tP
	ns+TxD/GCzgKDW6BN5jXDhdi0dAdquRZY1GeTUpLOqgwGEFVGYjoFBqqx4K8DE0xRKxKgASW3CM
	MVDhC6SeSDIr11dccjnpKmnYCpb/L90ysom2uM0g/pHsbgC8DghXKEA6VOyCxUPXIoxw/ceWBJL
	riIRDOryJGvDayTlxzoHNgrS5guS66+CvVTtph3TKTTY+KmHktofOcP9QNd9USREVjLdKw4RMVZ
	SA9cT+br1ZInbqTeZN/lC4SojAzc=
X-Received: by 2002:a05:620a:28c7:b0:94c:9c7b:914 with SMTP id af79cd13be357-951dd4c0f95mr1499650685a.13.1797871036718;
        Mon, 21 Dec 2026 08:37:16 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm166569185a.0.2026.12.21.08.37.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 08:37:16 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/2] iommufd: Fix dirty tracking across DMABUF areas
Date: Tue, 22 Dec 2026 00:37:00 +0800
Message-Id: <20261221163702.61407-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

IOMMUFD dirty tracking can race with DMABUF revocation and read a
freed page-table page. Skip active and revoked DMABUF areas while
tracking adjacent RAM and checking for holes.

Patch 1 targets for-rc and stands alone for stable (v6.19 through
v7.4). Patch 2 adds a sequential regression test. It can follow
patch 1 in for-rc or wait until for-next contains the fix.

On next-20261217 (4ec6bc80cce1) under QEMU/KVM, the new test failed
without patch 1 and passed with it in all three mock domain variants;
the no-domain variant skips as expected. With both patches, iommufd
had 244 passes, 6 skips, and 0 failures, and all 8 iommufd_fail_nth
tests passed. Physical VFIO PCI devices and Arm IOMMUs were not
tested.

I found this race during AI-assisted review of IOMMUFD dirty
tracking and used AI tools including Codex to draft and review the
fix, the selftest, and the patch descriptions.

I will send the concurrent verification test and KASAN logs privately.

Jingbo Fan (2):
  iommufd: Skip DMABUF areas during dirty tracking
  iommufd/selftest: Test dirty tracking for DMABUF areas

 drivers/iommu/iommufd/io_pagetable.c    |  16 ++-
 tools/testing/selftests/iommu/iommufd.c | 166 ++++++++++++++++++++++++
 2 files changed, 180 insertions(+), 2 deletions(-)


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.53.0

