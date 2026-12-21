Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894902;
	b=bp023N9Rvbxau8lnQeS8Aq2RnHctixraxe9Domx5Y71UMJe1JQMynjulwkpOeGWp85W9
	 ETxtOu6TB/cgsYz7cKm+Xkgg3raqYAE2UXRkqHsR3WWFD+xT0Cx0+1B0lB5kkuMQys6yW
	 0oFzVXBtaL6Rr2pxkXV4BKrQy3Y5ipjNKM3fHoO6g5Rs6cRp5cibiqIO9DLabkCqGedFC
	 gPG2itGBA6Fgff74ik0asYUCnPeeYanQyFJ3bxLsBcYqQ27osQxyCz7DEeSCyt3Xtd+SL
	 M5d6tXmfKHhyTCtPq8D7D4mTOYpxMkQGQHxSEG0sN0KtzKFAL7L5r/fF8y8LP1sSFzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bVmqHVApmfBikJkY1TBCoHuwMLDdPz8uNRTo0a7/BK0=;
	b=DPLwt90j/JZ6ktN0ke4C6q99HBYQBuNDFxNMzmfp0Q1g92COhhYA8yikLXZ50vbm/6xt
	 nrJ/E2+uovwhZZvhegmUJAaT36vO84CBuYbJyOw13CStHP4/+Ai0dokfkQM1vPrTcsw3K
	 lCWEev5mHr1+5DqdTo2il0Ux9vJMIGi5/Ds144dgGEVuGm9qODrbC2Kr9tCitfiVTWnnR
	 zdMIm4wNwK49rK7bXaORvRCdTaK7MsYjbVo8I06urRsPAP0wJJEV9ZjN003q9b+qk67OO
	 ZBcebdLt18scIaWvttVFOl41NqjBHVpGb7Kaa7fOD82avHRFP0xdmZovcxWe2HnZjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkoldYvO;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D439606A31A
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 23:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D439606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkoldYvO
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso411200c88.0
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 15:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894901; x=1798499701; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVmqHVApmfBikJkY1TBCoHuwMLDdPz8uNRTo0a7/BK0=;
        b=EkoldYvOchgdZJeJIvJ/+C7828YEv/MnMrAsKn/6k34X0MVT+0d3frJbfABRDiz+fb
         0EO/wBsKzAuBhK5mPeI4xND5tlAQzArld5VpXqfvLS5R80c5d0AnzRETtydV3/fqiTF3
         uBp6pmWu5iIgsK0lTbNLwdQM8pltkrNL4VswdQXbdg34qUBWpFNommCjpJGfsDdjU/zF
         0ATk8Rjt0nr1GpYk+R2G2WHzkgdhWWPVIdb6TVsZDq9nKx7gCYi2aAj6x4CtyVjXEBh4
         2uOZHu0ND/vYTWpiUtDOy8GqMU6QSuaDL+oreKgY2JPT9hDXq5z7mslh5LTZE71+uQoj
         Rg/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894901; x=1798499701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVmqHVApmfBikJkY1TBCoHuwMLDdPz8uNRTo0a7/BK0=;
        b=iRkjfantk6vDLWK/jOI/Olhhyt3YpQ8gtSoAuE+NQVFiIyS0T5NYotDz9nbk8F6Mn2
         FfvDengAIa+HX5eM5k2ueBZbLHd6auZgjB+euSH7BVGjWaPPacr+ttNalA1h/ruVqMP2
         Tx44WadHvaS2sASUumKXDewDNYAuh/VawUYvh3xv+Zx1BhRB+Tre0TWguTVb4/lh8Ces
         KZF5ajNG7/fQ8Tuf4JZI+ScSIgpDYTDb4e3dXD9008tOWKwW/GGplDx+XkKbtUJI4dXJ
         X7e32ErN3vGgJrxbhh2pSuWp6WNIgOGwNvAPuMMhxmIXIijQvtjZ5sR8OwiIH0N0j1oy
         PDsg==
X-Forwarded-Encrypted: i=1; AL+hErEz9K0lZ0Gsd39jzkiBR52z+pRkR149CoTfmUTAtFmEl4bXxW6d59Rd2qz4Gmyh2//VMwQzTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFIfxZ3msjHYnlLox8idk/s2tMmCa8TUT0m0L6vrv+YzTdD7dtq
	FV1M8BrhREeCJnRrTGspBDV7Uu90o8DWIqWzV/ZarcFauaBG2Dwez0F1
X-Gm-Gg: AZFdTZddiegTHr8E57EVP7YSEHWQN4l0wt+aUzGnPEqadOllmapkEjSAJ68lS/4eiLK
	eeBs5EDZcdLz/KMBHPOnjLXf1RyRGv6jpneND4Wr+RIsahjePPHH33ZpVilnexHU1YZtBzvesEA
	xCRtZCjy98pgJsAy+VbTaAGlXJ6eKPWkL60ftTnnpyv74v2jiW031vS5j9tVjFxFBAhJvx28wLH
	zhkfAfZOeN8CEWcRhgp4pY+efx6lS766XUJucfQdNC0NS+HegOkqA1ouDZmW9IcX9DJZZLxS05y
	xAMGSPwOobuVpDLeCWlRPk3xjbGJj14BUZqYHgL1fxeE5E1CdU1vkCDxbY13ZUlhyW1WCpZng4e
	RFjc3WkVET6d65blESgwshtiLwf9jwZ0NTcNsaWczL4/s6/kRWR8+UswPSC6+xtXFl8SPJQK7YB
	ol6bQFbQ6/5hoSP2GOucenSjRAA2Bx8ntctrv6VF/1bNKrxfn98Lju+pmWkw8OjVupP0nlLLaRx
	zPeVQAS75e0sxHdSMoAiNELcdOVHMEZmLaEnp9OxBXlM0yG9s9xeje5pJZry29wYTQzNCqFzheP
	bPOk6PjfPMdNmgfWCIJXGyjtOWcGieEC2mvul8/aH+FbxA7t2oXt1fiJXUKVQc4x3e5jDceSmpQ
	uR6heoD9swu7b0dCQxQYstwImh+g=
X-Received: by 2002:a05:701a:cb91:20b0:1bb:388e:31be with SMTP id a92af1059eb24-1c9b669b4dcmr121851c88.7.1797894901146;
        Mon, 21 Dec 2026 15:15:01 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm26716024c88.12.2026.12.21.15.14.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:15:00 -0800 (PST)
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
Subject: [PATCH v2 2/2] iommufd/selftest: Test DMABUF dirty tracking
Date: Tue, 22 Dec 2026 07:14:43 +0800
Message-Id: <20261221231443.24389-3-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261221231443.24389-1-fanjingbo1@gmail.com>
References: <20261221231443.24389-1-fanjingbo1@gmail.com>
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

Add a selftest exercising IOMMU_HWPT_SET_DIRTY_TRACKING and
IOMMU_HWPT_GET_DIRTY_BITMAP with a DMABUF mapped between two RAM
areas. Verify that surrounding RAM areas still report dirty bits,
and that before and after revocation, bitmap queries covering or
overlapping the DMABUF area fail with EINVAL while re-enabling
dirty tracking succeeds and clears RAM dirty bits.

I used AI tools to draft and review this test and commit message, and
verified it with the IOMMUFD mock driver under QEMU/KVM.

Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Changes in v2:
- Update dmabuf_dirty_tracking to assert EINVAL on active and revoked
  DMABUF bitmap queries while keeping RAM tracking and re-enable checks.
- v1: https://lore.kernel.org/r/20261221163702.61407-3-fanjingbo1@gmail.com

 tools/testing/selftests/iommu/iommufd.c | 117 ++++++++++++++++++++++++
 1 file changed, 117 insertions(+)

diff --git a/tools/testing/selftests/iommu/iommufd.c b/tools/testing/selftests/iommu/iommufd.c
index 964df8f73..02c686388 100644
--- a/tools/testing/selftests/iommu/iommufd.c
+++ b/tools/testing/selftests/iommu/iommufd.c
@@ -1627,6 +1627,123 @@ TEST_F(iommufd_ioas, dmabuf_revoke)
 	close(dfd);
 }
 
+TEST_F(iommufd_ioas, dmabuf_dirty_tracking)
+{
+	size_t buf_size = PAGE_SIZE * 2;
+	__u64 ram0_iova = self->base_iova;
+	__u64 dmabuf_iova = ram0_iova + buf_size;
+	__u64 ram1_iova = dmabuf_iova + buf_size;
+	__u64 out_dirty = 0;
+	__u32 hwpt_id;
+	union {
+		__u64 u64;
+		unsigned long ul[sizeof(__u64) / sizeof(unsigned long)];
+	} bitmap;
+	/* Pass a full word-sized range for big-endian IOMMU_TEST_OP_DIRTY. */
+	size_t set_dirty_size = sizeof(bitmap.ul) * BITS_PER_BYTE * PAGE_SIZE;
+	int dfd;
+
+	if (!variant->mock_domains)
+		SKIP(return, "Skipping test without mock domains");
+
+	test_cmd_get_dmabuf(buf_size, &dfd);
+
+	/* Map [RAM, DMABUF, RAM] contiguously to test a mixed IOAS */
+	test_ioctl_ioas_map_fixed(buffer, buf_size, ram0_iova);
+	test_ioctl_ioas_map_fixed_file(dfd, 0, buf_size, dmabuf_iova);
+	test_ioctl_ioas_map_fixed(buffer + buf_size, buf_size, ram1_iova);
+
+	test_cmd_hwpt_alloc(self->device_id, self->ioas_id,
+			    IOMMU_HWPT_ALLOC_DIRTY_TRACKING, &hwpt_id);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	/* Surrounding RAM areas report and clear dirty bits normally */
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size,
+				       ram0_iova, PAGE_SIZE, &bitmap.u64,
+				       &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram0_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_TRUE(test_bit(0, bitmap.ul));
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram1_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_TRUE(test_bit(0, bitmap.ul));
+
+	/* Queries touching an active DMABUF area must fail with EINVAL */
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size,
+						dmabuf_iova, PAGE_SIZE,
+						&bitmap.u64, 0));
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size * 3,
+						ram0_iova, PAGE_SIZE,
+						&bitmap.u64,
+						IOMMU_HWPT_GET_DIRTY_BITMAP_NO_CLEAR));
+
+	/* Re-enabling dirty tracking clears RAM while skipping the DMABUF */
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size,
+				       ram0_iova, PAGE_SIZE, &bitmap.u64,
+				       &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	test_cmd_set_dirty_tracking(hwpt_id, false);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram0_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram1_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	/* Repeat after revoking the DMABUF */
+	test_cmd_revoke_dmabuf(dfd, true);
+
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size,
+				       ram0_iova, PAGE_SIZE, &bitmap.u64,
+				       &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	test_cmd_set_dirty_tracking(hwpt_id, false);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram0_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram1_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size,
+						dmabuf_iova, PAGE_SIZE,
+						&bitmap.u64, 0));
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id,
+						buf_size + PAGE_SIZE, ram0_iova,
+						PAGE_SIZE, &bitmap.u64,
+						IOMMU_HWPT_GET_DIRTY_BITMAP_NO_CLEAR));
+
+	test_ioctl_destroy(hwpt_id);
+	close(dfd);
+}
+
 FIXTURE(iommufd_mock_domain)
 {
 	int fd;
-- 
2.53.0

