Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143908;
	b=k4qSYlVYMYlSTaitCUlWHeAWRdrfe9ei1GQ2lE2mwVpPfW87l8B0pDskpbCt1KGW4902
	 HuHVNNFIKmof5O7p2GlyVU0MUpTwXI/fK+A6SAKoftitOFb6JZ0QU80C3bRfV70f0Lupr
	 iAg7OtU+qQOnzHdtgqCCe9oN6bPlI7K4SjGznTMNvz1SKJSR0TKp8VN4eygZxPvj8Ld4k
	 1Y6szR2Xy+yeWcLGhO4jUAmRecxQojtVZvjELWWWoR2TmYO+lxnZT1mJ9FkPzH0HrZZru
	 sc4bKHltvZL9e3GhrE/PIdYtyu5jiNVJaUfPA5i0BJ/8r/ycq3MYxxLe5zy69bGdHrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FMJdhkon3cVSCXLxwQztfFzJosVFrzRf12RJCchMWQg=;
	b=vXZ1gKmsHEqbaUd6XoVjtefFyKoeV5k2Ipe8Yy9ul5/KmRy1gF59mOcsKytvTnvD80Yy
	 r1OVZLBiC+0lhlSP7pzx4L51c9usZXfBMkpiX3ppLCIv1mZ5VinNnVG5ELamJXbzLPgVm
	 k9d8WmRe8Mkq8qMzHz/Q6OsiJZ2dCR7+jlgQJ6WUpIX4VojRn+NQCNhWR7wyfAZpd0lB0
	 3J5XHq1O6oPhmzgNOr1OhEDqOeryeA1F0ym7tCdOGWzHkOb2es1rBv4v5ekNCPtvnZtnc
	 7XpfdqGOHFEzlMJY3DK8IWjdGl9wgd3TBLq1Po97ZZ3QFaEjkjYWkAwhpsaBrUzTjlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+E5ONuB;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2594606A31D
	for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 06:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2594606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+E5ONuB
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8451a619da7so1476242a34.1
        for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 22:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143907; x=1797748707; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FMJdhkon3cVSCXLxwQztfFzJosVFrzRf12RJCchMWQg=;
        b=m+E5ONuB2kL1PPUwodNnqtM4PDX3mP+YUCrGmJDlRC+KbCP9wqfodTtOzq97krz9rF
         L2jbO6fSWUgZBjgaYF2X4pg4Ha7NlgjntpLGkpoKvt1SS5ds0Ld7K6yZYXkF91GZXiXk
         gXzrZyxIz+e1kaci9TWyWP+lPVYd8RGLDAlaN8rbPy8WjjxyKqoN0EoaiqmQY/KGgChm
         09mXF2Nn8dzielNQIuXkjJm8wlHkFFkyw1xIf1cTihZVP1MNcTgkDE8RF/GdKVjwKVV2
         AG0iI9fxhCuNkP0zWrt4mxfFapWMYmtIi9m2sH3Prkn5Ic+GXhJwEcr3WhGrLSq0U0g+
         EWAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143907; x=1797748707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FMJdhkon3cVSCXLxwQztfFzJosVFrzRf12RJCchMWQg=;
        b=uftFAfXSUrwfmTH49AvhVUl3qCokbANWgcvBgt9+/I7KXQPsARK4Kn9uWaaAM38k1F
         9Qv38k8rPYNvfgyWrblwrBK2n5DX7AeOmZByT+aCAjwQ/a16EMENT3POvBGySNCwkcVu
         ewvyZ7wbKQYTxOFcN0NGSNzW68zL4mq0osccN1fCVz2KtWoPP4bShpNJgeu3VdsIvC2W
         23tr1Ah/7UqwluMPYSNuk/G52ShhVzmAZXTqwXaaFt8cATiBImezRanABFa+YDXwyRDz
         ZrOHhIp1Msr5s4yJ6ZDTrwM+vym5WuUGkXC2kx301jCV273IHBwussUOILGIR36LKN1D
         w0MA==
X-Forwarded-Encrypted: i=1; AL+hErEFJNfHZh58tsx76zh8LJS2LpmLPVBo5k+r86mNxD4NxW1rYAt2Oh+v9bNLvLm7QD/M8KhwpQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/WZRfatqfxMCIKwbcA6CRvECo4qbN/PebQ9HVUbv5KfeFJbQ8D
	629rBfboOZ82579E4f3Rowyc8eCfTLohAxxJusv7+5iK1DL9S5sOAHOkSzodfg==
X-Gm-Gg: AZFdTZftwFAZ34X2MVGLdpP3bbIlNWuv04jYBBTbC3K1hkVkGN3SAvdA/x0s8La/+xr
	r1ralHq/1BiXpyuBpHVzy2ydKXIB7wDma4qGE2ehIbcEKWxDPb0yK03c1hPfsCD9biMz1dkwq35
	aEx6oU7YeX9tqtakEY2gAUTfb19Me+OgQcvBNFVprRDWXbLazjVhAhKA+d0t69Z0c4IlVZRm4U9
	HK87ohhbBk5Jr6U1ttXNtt6t70vHX2tNvVijclJnrcc96ggsAmDBYrVUtfCXZ355NrqyiVlXKE3
	gw5rCX6TAdJKsRqhCdfaUO/Xika4IbnWXhQ2rXENd0NeHkWkcC1IfaxF3Uy7JzFurRZHHH6dS1d
	DM8rla3m+mWNNbHx4d4oSEjZ3efxXl4hXy1lc7nWjlR11IMdpPG0gwBE0+vSHW6D/wo9Qn+USi0
	BN5Y3obb+W6WtIYuDOi+9w7JCpUtctPdTKst7MLtLsdqA1innXAMzIY3e+a43J2sMaqBaEAS/Oh
	JoB7u5jLFZWIhcFPDNQUqapDCQkAuqbolYYz0uJV2bXUMZdEbX3xY5A2VMYQf+Hds+MUPUZRe+x
	X0Qb61T/Rvw6V4F0AEgN4vnngDCVNMgyTlmEtLJuJy+RYzAohzSXTkVeFQ2i/yjDsMxd/VtUUn9
	C8PiusD6W7C7S8Cl2yGW+Y9JiLEL6fTf6ug0bguTIKy3VYGpWqDE1vTUJqHGZserVsfk=
X-Received: by 2002:a05:6820:1505:b0:71b:3f6d:6149 with SMTP id 006d021491bc7-71c623d1914mr2614435eaf.62.1797143906847;
        Sat, 12 Dec 2026 22:38:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3963301eaf.3.2026.12.12.22.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:38:26 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jean-Philippe Brucker <jpb@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	virtualization@lists.linux.dev,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] iommu/virtio: Set vdev->priv before filling the event queue
Date: Sun, 13 Dec 2026 06:38:22 +0000
Message-ID: <20261213063823.1524567-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

viommu_probe() posts the event buffers after DRIVER_OK, but sets
vdev->priv only after iommu_device_sysfs_add().  If the device reports a
fault in between, viommu_event_handler() gets a NULL viommu from
vdev->priv and dereferences it.

Set vdev->priv before the device is made ready.

Fixes: edcd69ab9a32 ("iommu: Add virtio-iommu driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM q35 guest
with virtio-iommu-pci. A test-only QEMU change reports one fault as soon
as event buffers are available, and a test-only 100 ms delay right after
viommu_fill_evtq() widens the window. Without this patch (3/3):

  KASAN: null-ptr-deref in range [0x0000000000000038-0x000000000000003f]
  RIP: 0010:viommu_event_handler+0x2bc/0x440
   vring_interrupt+0x204/0x560
   vp_vring_interrupt+0x83/0xf0

With it, the guest logs "unknown fault from EP 0" and boots (3/3).
Without the delay, the fault came after vdev->priv was set in 3 of 3
runs, so the real window is narrow.

 drivers/iommu/virtio-iommu.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index 7fde3ddf231a..d8883316cc51 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -1221,6 +1221,7 @@ static int viommu_probe(struct virtio_device *vdev)
 		viommu->first_domain++;
 	}
 
+	vdev->priv = viommu;
 	virtio_device_ready(vdev);
 
 	/* Populate the event queue with buffers */
@@ -1233,8 +1234,6 @@ static int viommu_probe(struct virtio_device *vdev)
 	if (ret)
 		goto err_reset_vdev;
 
-	vdev->priv = viommu;
-
 	iommu_device_register(&viommu->iommu, &viommu_ops, parent_dev);
 
 	dev_info(dev, "input address: %u bits\n",

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
prerequisite-patch-id: 016f14204e4b6b3f4aaa0d3f4085e271ad7c133d
prerequisite-patch-id: 139db41572727219f1a4125ee6e454da0865b04a
prerequisite-patch-id: 065a07a3e95732911c550f9ab6c82c5311d70c59
-- 
2.56.1

