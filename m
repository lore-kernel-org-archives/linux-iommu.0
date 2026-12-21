Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871047;
	b=xBs1vG4CpnZQQsVJdYGlAys/nbPsI66aSkVxOm/zSSk9pWzjKGRvnCipAAbxXNOyCsal
	 HDh3yNg4YghSrYRT5B7wA6qG0JJuWWVKiC3GSgehBPwadcq4t3HveBailj23gKn50XN+K
	 TKWcn5C3QONzCXZOYaxqQiYOVfxOP6MMlGYm9HXLnIWel5QmiXof2Skj2TiPsPOyNZDaG
	 ejNYCDCURSLiYm+ER+Z7hVXkRwQXB9zh+eHQOcm/+uldQgo1TqLsWrYoz1f0Z4ROC/SeS
	 zyxY+maUJmwhZuOKkSecXAyN8VBxiH24sD5yAKYgw5xT0zEu5DM4msxrUZRiIGIGFNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ql8dIxnr6pASaq9x4n/eWB9DywZJpkEscdEuW+75HZY=;
	b=fuUkjR4A+e0iLCMSD0EQeIexBED5PQsm8KifB+ylIPAd6YWW8LYgZkiATI0XGDxzTLKU
	 P3g/BD5Xh7R/v1TTPuOjgs8EdRxmsr58v8VtVdCTVBQTaQ0a0oSjRuq+IsjdFYuXXNTy0
	 SBOrOuFoOuw8PA7Z1uBQiVLfsA1Hh8jM1DXEKwgB78dpq6HLTH39IL2fJrxclk77Bkx5g
	 SDBPouC8x5Ji3holCpcDDmpisPt1gqbqLrxIpkrG4Xr9lHqsgum8UWDSRv6fli4H7wpen
	 ob0wBFTIifrAUsnuc01z9ApcXaeFPMRXM9Pu5p4l88dCFqOTsgJDxfbCJCSufyughZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPdcFzhY;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59C1606A333
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 16:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59C1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPdcFzhY
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c649bfee7so316627485a.0
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 08:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871046; x=1798475846; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ql8dIxnr6pASaq9x4n/eWB9DywZJpkEscdEuW+75HZY=;
        b=GPdcFzhYFRttUTlHaINYcA5zPk0yhmpZYGrpGOxAyLAsjdjhXdP3jsf46sCYQbjTqT
         Jh90+0QdybsY3vlcDfW1eFgp4PJ11Cp4pPoPLOo/B4ipCR2CGWCiFogyHLqeUvFWFfMA
         nvZAoI+3S4COF/n0X5uof4cFiFZxyfZl1/L42iigTodvU46VLvFiX1tj+610ZXIJsWMu
         YsjXn6NxFznf9JSH/QFheXvULRAM9svRun3HfKlwd1vyPdHBfn+MdrLoNRcQ8TFPh1gG
         NuDpz3tRRLXkj3Tb0s2rqfrNaB1dXM7mQPqtfXpPM/O9CzFCPDV8vFwlfFK/5JSHCmfY
         9dqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871046; x=1798475846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ql8dIxnr6pASaq9x4n/eWB9DywZJpkEscdEuW+75HZY=;
        b=I2sqiAHTZo4bSKPbxQ8QdwDgDCOKZoPakrnRm+mwwuwG1Htnn6i6wo5Tt3DY09O7KY
         oAYuwUEjoLtyyvr4H542PZ+Nr+2kebbLGgX1Q9Ms8y6FwdaN8bfUfRt2J+FCqmrsezZp
         /KRubgHq2llokGtYAKaJL4n4Nb+Mv2Xb7I0fTm+o6UQwAqykIlrPh66g/VNc8JdhoQvQ
         9rCGgIkuHadfLcj/DsYlGAw1lGEuTZX9A/PrsCg/uV4jLNykY1BjjXbLXlUOwztIPBHT
         dygeYinD2pMIn9HEXriMlMhbqqMOxyERwd41z/I00j7EE7O1DfFMPDz1/DKTF00XA5AU
         y0VA==
X-Forwarded-Encrypted: i=1; AL+hErErOPEgfkW8C6ugK0BQMpOhfpvi5uj6n0GhorP/VIaHwn3JVHmtMSNMQvwhHKaT/twfbUoxCQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGyshTMwTFxaUUbKBr9lSFa0qvuTltsd4l+crM4InxYA/I1JjJ1
	V6jqJbv0LQBfNfLorm9sNNcJ8vE29hSpTOOL5zWy0i/z0IBqFJ+HADfj
X-Gm-Gg: AZFdTZcxrR/auXa95+huNWLDoOSTwrWcMD9w1y0PnF9k7o9rmZXqyBWoPbYjgV5sUtJ
	3Wib/LStWpO/vqhsaivaXl0wcHwy8cR8W4qaLWZYTWH8Q/stzuw8HZ/sQ9E+zNk3f95i/HOs/AR
	GThaHF9glRptP+b04l5lTgUsMemQY5V0LFKyaRlbD1pDAk+QW89U+3A12HjYe5d6ibcSESKQjo8
	Gf34ReWtiBBHf3i/1FNCTR6iyKjRkRKlGQRsgKFPnsOIWyq8z/r9YJ3t6XToFJ6eK36otTD8Al6
	TC7/brl27mtXtVY0gFVOQUrhDebYiQjY1zAN3hg87+YI2X1b9J80Juk6JZkQfzWFm6CupMxq1s2
	M4xm1vbBuBD/mOChUdtyJ8UKYxyEe1QszKN39en87+eVf0pxWoq+5UpnaPyTgh535gTq8y7miXc
	XO11XGPfZTo+DemVzInJaJbBlZnP8UpH+Xv8PPkA/4xZuHT9CsyhZLMnlhK+hTTTpBZDE5vPe25
	JXb++hf2gYZYNydNXsX5pE0gbApXnsWe2jG681REtGY+1XkgPdZVd9YqD8BOhWKbxhh+AywK/+k
	FsCMydCfeq1lxQ72XOBRo8FYgpXCWbjE5lzToakUdtKlneXvPsmtJmB9cQSvvAVkxCGLrnUndLb
	OvBaiPzvt3julG9r/4bo7Wyhn6VJLY1hDYn4BN6ko/U7PNh0B
X-Received: by 2002:a05:620a:1a0a:b0:953:72f6:2be1 with SMTP id af79cd13be357-95372f62ecemr900706085a.42.1797871045364;
        Mon, 21 Dec 2026 08:37:25 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm166569185a.0.2026.12.21.08.37.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 08:37:24 -0800 (PST)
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
Subject: [PATCH 2/2] iommufd/selftest: Test dirty tracking for DMABUF areas
Date: Tue, 22 Dec 2026 00:37:02 +0800
Message-Id: <20261221163702.61407-3-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261221163702.61407-1-fanjingbo1@gmail.com>
References: <20261221163702.61407-1-fanjingbo1@gmail.com>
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
areas. Before and after revocation, verify that NO_CLEAR and clearing
reads report the dirty RAM pages and omit the DMABUF pages, reading
the DMABUF alone returns an empty bitmap, and re-enabling dirty
tracking clears RAM dirty bits.

After revocation, also verify that queries extending past the last
RAM area or into an unmapped hole immediately after the DMABUF still
fail with EINVAL.

I used AI tools including Codex to draft and review this test and
commit message, and verified it with the IOMMUFD mock driver under
QEMU/KVM.

Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 tools/testing/selftests/iommu/iommufd.c | 166 ++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/tools/testing/selftests/iommu/iommufd.c b/tools/testing/selftests/iommu/iommufd.c
index 964df8f73..a1d33c9e1 100644
--- a/tools/testing/selftests/iommu/iommufd.c
+++ b/tools/testing/selftests/iommu/iommufd.c
@@ -1627,6 +1627,172 @@ TEST_F(iommufd_ioas, dmabuf_revoke)
 	close(dfd);
 }
 
+TEST_F(iommufd_ioas, dmabuf_dirty_tracking)
+{
+	size_t buf_size = PAGE_SIZE * 2;
+	size_t total_size = buf_size * 3;
+	__u64 iova = self->base_iova;
+	__u64 out_dirty = 0;
+	__u32 hwpt_id;
+	union {
+		__u64 u64;
+		unsigned long ul[sizeof(__u64) / sizeof(unsigned long)];
+	} bitmap;
+	/*
+	 * IOMMU_TEST_OP_DIRTY copies DIV_ROUND_UP(length / page_size, 8) bytes
+	 * into a kernel unsigned long bitmap and skips zero bits. Pass a full
+	 * word-sized range so big-endian hosts copy the full bitmap.ul words.
+	 */
+	size_t set_dirty_size = sizeof(bitmap.ul) * BITS_PER_BYTE * PAGE_SIZE;
+	unsigned int i;
+	int dfd;
+
+	if (!variant->mock_domains)
+		SKIP(return, "Skipping test without mock domains");
+
+	test_cmd_get_dmabuf(buf_size, &dfd);
+
+	/* Map [RAM, DMABUF, RAM] contiguously to test mixed ranges */
+	test_ioctl_ioas_map_fixed(buffer, buf_size, iova);
+	test_ioctl_ioas_map_fixed_file(dfd, 0, buf_size, iova + buf_size);
+	test_ioctl_ioas_map_fixed(buffer + buf_size, buf_size,
+				  iova + buf_size * 2);
+
+	test_cmd_hwpt_alloc(self->device_id, self->ioas_id,
+			    IOMMU_HWPT_ALLOC_DIRTY_TRACKING, &hwpt_id);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	/* Mark every page dirty, including the active DMABUF area */
+	bitmap.u64 = 0;
+	for (i = 0; i < 6; i++)
+		set_bit(i, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size, iova,
+				       PAGE_SIZE, &bitmap.u64, &out_dirty);
+	ASSERT_EQ(6, out_dirty);
+
+	/* NO_CLEAR reports surrounding RAM and skips the active DMABUF */
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64,
+				  IOMMU_HWPT_GET_DIRTY_BITMAP_NO_CLEAR);
+	/* Beware ASSERT_EQ() is two statements -- braces are not redundant! */
+	for (i = 0; i < 6; i++) {
+		ASSERT_EQ(i < 2 || i >= 4,
+			  test_bit(i, bitmap.ul));
+	}
+
+	/* Clearing read still sees RAM dirty, skips DMABUF, then clears RAM */
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	for (i = 0; i < 6; i++) {
+		ASSERT_EQ(i < 2 || i >= 4,
+			  test_bit(i, bitmap.ul));
+	}
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	/* Querying the active DMABUF area alone succeeds with zero bitmap */
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, iova + buf_size,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	/* Re-enabling dirty tracking with active DMABUF clears RAM bits */
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size, iova,
+				       PAGE_SIZE, &bitmap.u64, &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64,
+				  IOMMU_HWPT_GET_DIRTY_BITMAP_NO_CLEAR);
+	ASSERT_TRUE(test_bit(0, bitmap.ul));
+	ASSERT_FALSE(test_bit(2, bitmap.ul));
+	ASSERT_FALSE(test_bit(3, bitmap.ul));
+	ASSERT_TRUE(test_bit(4, bitmap.ul));
+
+	test_cmd_set_dirty_tracking(hwpt_id, false);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	/* Revoking the DMABUF must not break dirty clear or bitmap queries */
+	test_cmd_revoke_dmabuf(dfd, true);
+
+	/* Querying the revoked DMABUF area alone also succeeds cleanly */
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, iova + buf_size,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size, iova,
+				       PAGE_SIZE, &bitmap.u64, &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	/* Positive control before re-enable clear with revoked DMABUF */
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64,
+				  IOMMU_HWPT_GET_DIRTY_BITMAP_NO_CLEAR);
+	ASSERT_TRUE(test_bit(0, bitmap.ul));
+	ASSERT_FALSE(test_bit(2, bitmap.ul));
+	ASSERT_FALSE(test_bit(3, bitmap.ul));
+	ASSERT_TRUE(test_bit(4, bitmap.ul));
+
+	/* Re-enabling dirty tracking clears RAM dirty bits and skips DMABUF */
+	test_cmd_set_dirty_tracking(hwpt_id, false);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	/* RAM dirty tracking across the revoked DMABUF still works */
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size, iova,
+				       PAGE_SIZE, &bitmap.u64, &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_TRUE(test_bit(0, bitmap.ul));
+	ASSERT_FALSE(test_bit(2, bitmap.ul));
+	ASSERT_FALSE(test_bit(3, bitmap.ul));
+	ASSERT_TRUE(test_bit(4, bitmap.ul));
+
+	/* Holes past mapped range or after a DMABUF must fail with EINVAL */
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id,
+						total_size + PAGE_SIZE, iova,
+						PAGE_SIZE, &bitmap.u64, 0));
+	test_ioctl_ioas_unmap(iova + buf_size * 2, buf_size);
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id,
+						buf_size + PAGE_SIZE,
+						iova + buf_size, PAGE_SIZE,
+						&bitmap.u64, 0));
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

