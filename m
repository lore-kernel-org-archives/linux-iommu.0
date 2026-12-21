Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894895;
	b=cgSUOtNwlkos9nLu46Kr8cPIvqmTUvgQBQtZynl0VWaT2wgbaMgObwKe9WeF5hFOfh+c
	 dd4p0bLX04VMspvXCZkIgLlYO9aSEI2BvpOan5++gaiBeEhuc0froWlSVDeo9Byybm3iO
	 INl583gkGcsHKs0eTkTk7v9NYZEKsnTuHgq5Ugh0GHaJLpwvsRg+DKQSGxsrwlWZz8u40
	 Ac4tca50MuZR3ZyzSva/hnKrEQTG0qLE3sXUiXN8cM/LdXSDop9N+9NMC7oMwgjuNSAjH
	 qdbYEhvqAJ4kUoN4uaPebXm2OFr/GiH6L3XqjwAxNtVTaemoXUfZCf9SG3nFpUE6aog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1ozZDTn0mp1nNZD6tiWsmoxqLO12rC7UdbcfB+C+zts=;
	b=Y5KLLnKGaHbCV+NWpJVz0BIno90r+qahFQ7JVDWCeQGuORYF4SLOfWq7p71gKKxGdLAt
	 pWmtmqgvSNIvGU3bdmPLBINF+sD8PpYp8yZmiWMShT3OtGrb0ZFaPy7Er3BMtcFBVG4fQ
	 OqIinGLSO7TDsdfKIOMtOBCdB0kQ9bOPwLO1p4nF+iBkxLLXTLNwak0EwkwHkQDwPr/bX
	 qknUKbfyDJTkFtWRsI9xe5weiuSA/x0knoRrxvO0azuKxWrQAPNhRPDz+R47XBm5e/pIG
	 fVw88F5pEP3CZ8261BT+myKoDTyC1YPndr6RBIgUwNxQmJ7ZnhTMbtDopcVtA63zAyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cjPIzi/y";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71903606A31A
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 23:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71903606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjPIzi/y
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so471379c88.1
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 15:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894895; x=1798499695; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ozZDTn0mp1nNZD6tiWsmoxqLO12rC7UdbcfB+C+zts=;
        b=cjPIzi/yYVzsLAmornUSyB9OUY0YFrjSiWB0wMRCIEPR6bRzaSvaXVCtO82zabfHVp
         ZqlCfH3sTMgWmXkICYlSjnkdKvgQZlc4khJKkFYPZchf3fDp5IrGIfwE0oZXgaRxGUzb
         byySCmdOjONyfXc9SHiLiQ+2eLrCsw7oT5nhIf7SOSc1ZvoOtSWQUO7AwDOxlXVRZbTc
         PTe+fMSbfEWmFSoZQ5MU/c/CPPpOtamqidiruDIo+il8gCG/v76AFopE7xYq2Y0lOEbh
         DCBomob8zizBluML2OCfsJOg+XU011YQtLQve6EZgwheKRIN0tFkj349hsK3biTb+b5S
         RC/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894895; x=1798499695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ozZDTn0mp1nNZD6tiWsmoxqLO12rC7UdbcfB+C+zts=;
        b=1HhLU9tLGJAYyOTeEbNpft7IcJDhIvjSAwzroUz0Idruu3yKB29S8hWp+cl/aAc5K7
         jIMWgWnGSWxXhGyYS4XV4O0pA16DM9YxZGywSawwI5UdSgwD+See5/iC9vlCoWVzF99Q
         mwggX6REzxuXPINDuiKbTHW1TTrie5UD3WNJt70FNmA85PFX9Z1NtlG9v3/biMiWTkUy
         SBbK3xQPp0MdXY8kZ5ihru3BWvyBp8izUsKj4ZBIe/iyj2clXUVSTVKOYqcF3GS351i5
         23SgLrKD+29dsNOyRz+kryh0wKJy1gqQysgmmH2H5aVNMdVwp2rYj7Vam525CDop6tQ3
         /oaw==
X-Forwarded-Encrypted: i=1; AL+hErHlU8U/kHf/Jv/E2m7wwkqNwI7g9UZCrb8QT4vplGW+k0xFZairv2mG/dP+PiHoWKRRJjjttw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG/WyPAfsFpb2PGjmx3Bb2xCNvp4IoZsiegt8PLxC4TYQybQdvi
	MHz9rTFY9nF2RpPZOZZ9ivqZ1+IZehOpqhcI/qXOCZdn+IJgCYPanKly
X-Gm-Gg: AZFdTZdOvpCwMKhe3BSI8fLl3Z0j1mbSh4Wl8vFQRvBvNwi+GcPIs06esq8YaYzIuW0
	V0FOGXMcm18X3denPcgRY6VtVlh1D8eQEJYbRwYJrPjMTYIWgE3wWNPYeIN8F3NB8kVnf5fDlBE
	+lwoMZhawvpDO+1lkkx2PxVbUf+bDYQfj6gdvMO4XLt+TnIxkqHc9Rnqwc0mk4OXFApBYWP7e03
	esCHP6dj9QP9Epv05GLtXIf3XtSpHtKEP66EeObWUOJvapg9OJ2dV2+wF4rJscRDXyIH0fSAtP+
	JWvESIgOLs+F7HVGt3/bui5P+dceRWWFc6t2ygxe2rCYNaGdDF+bYIXS/whk0HzMSuaQrH48nWT
	8FJx/Hf0gaE6dpasWtSDBDS1x5xFiYSeHMht8LwC/snKJUYT522gQJL8QH/hPVuClxWTYjZCs3w
	BRUlVF9HJpmPRu5zwU94vIP/bgfH5UqLHwv3FjmLWaACzpXM0sl3nd7SOoWmUU2uc8ZcXksx+bD
	maf1QuXx0ZD3EGmwIRo4LHcH4hILtvyRVsx0CxY1UAEXPhwtBwwhJ2cKjmgPae5BoS9A8xjoOpf
	cf3xFvVEc6VnF/aNw9dLb63mtVPd3eJGOnnM57iYTJCY7VtnjCACFOws2OWO3qls9SWoMF+ZG2d
	m+nHyEM1suOwNpDRZMZBoiLNUiNU=
X-Received: by 2002:a05:701b:270e:b0:1b7:7a35:50b1 with SMTP id a92af1059eb24-1c9b94ddfbdmr112277c88.29.1797894894457;
        Mon, 21 Dec 2026 15:14:54 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm26716024c88.12.2026.12.21.15.14.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:14:53 -0800 (PST)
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
Subject: [PATCH v2 0/2] iommufd: Do not dirty-track DMABUF areas
Date: Tue, 22 Dec 2026 07:14:41 +0800
Message-Id: <20261221231443.24389-1-fanjingbo1@gmail.com>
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
freed page-table page. Reject IOMMU_HWPT_GET_DIRTY_BITMAP queries
covering DMABUF areas with -EINVAL instead of walking them, and skip
DMABUF areas during IOMMU_HWPT_SET_DIRTY_TRACKING enable so mixed RAM
and DMABUF IOASes can still enable dirty tracking for their RAM
mappings.

Changes in v2:
- Per Jason Gunthorpe's review on v1, return -EINVAL from
  __iommu_read_and_clear_dirty() on DMABUF areas instead of silently
  continuing.
- Keep skipping DMABUF areas in iopt_clear_dirty_data() so dirty
  tracking can still be enabled on a mixed RAM/DMABUF IOAS.
- Update patch 2's selftest to expect EINVAL on DMABUF bitmap queries
  while keeping RAM tracking and re-enable checks.
- v1: https://lore.kernel.org/r/20261221163702.61407-1-fanjingbo1@gmail.com

Patch 1 targets for-rc; older stable backports prior to v7.3.5 also
need commit a6ec38d74c08 ("iommufd/iova_bitmap: Fail GET_DIRTY_BITMAP
when a bitmap page cannot be pinned") to propagate the return value
of iova_bitmap_for_each(). Patch 2 adds a sequential regression test
and can follow patch 1 in for-rc or wait for for-next.

On next-20261217 (4ec6bc80cce1) under QEMU/KVM, the new test failed
without patch 1 and passed with it in all three mock domain variants;
the no-domain variant skips as expected. With both patches, iommufd
had 244 passes, 6 skips, and 0 failures, and all 8 iommufd_fail_nth
tests passed. Physical VFIO PCI devices and Arm IOMMUs were not
tested.

I found this race during AI-assisted review of IOMMUFD dirty
tracking and used AI tools to draft and review the fix, the selftest,
and the patch descriptions.

The concurrent verification test and KASAN logs were sent privately
with v1.

Jingbo Fan (2):
  iommufd: Do not dirty-track DMABUF areas
  iommufd/selftest: Test DMABUF dirty tracking

 drivers/iommu/iommufd/io_pagetable.c    |   9 +-
 tools/testing/selftests/iommu/iommufd.c | 117 ++++++++++++++++++++++++
 2 files changed, 125 insertions(+), 1 deletion(-)


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.53.0

